#include "win32_window.h"

#include <dwmapi.h>
#include <flutter_windows.h>
#include <windowsx.h>

#include "resource.h"

namespace {

/// Window attribute that enables dark mode window decorations.
///
/// Redefined in case the developer's machine has a Windows SDK older than
/// version 10.0.22000.0.
/// See: https://docs.microsoft.com/windows/win32/api/dwmapi/ne-dwmapi-dwmwindowattribute
#ifndef DWMWA_USE_IMMERSIVE_DARK_MODE
#define DWMWA_USE_IMMERSIVE_DARK_MODE 20
#endif

constexpr const wchar_t kWindowClassName[] = L"FLUTTER_RUNNER_WIN32_WINDOW";

// the smallest client area, in logical pixels (the linux runner's too)
constexpr int kMinWidth = 380;
constexpr int kMinHeight = 560;

/// Registry key for app theme preference.
///
/// A value of 0 indicates apps should use dark mode. A non-zero or missing
/// value indicates apps should use light mode.
constexpr const wchar_t kGetPreferredBrightnessRegKey[] =
  L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize";
constexpr const wchar_t kGetPreferredBrightnessRegValue[] = L"AppsUseLightTheme";

// The number of Win32Window objects that currently exist.
static int g_active_window_count = 0;

// the window whose view is subclassed for the bar's hit tests: the one
static Win32Window* g_bar_window = nullptr;
// the view's own proc, kept even after that window goes
static WNDPROC g_child_proc = nullptr;

// the bar before dart has laid one out, and the strip at its top that
// resizes the window, in logical pixels
constexpr int kBarHeight = 32;
constexpr int kTopEdge = 4;

// kryfo draws the bar unless a contrast theme is on, whose colours matter
// more than ours, or KRYFO_SYSTEM_TITLE=1, which keeps windows' own
bool OwnBar() {
  wchar_t v[4] = {};
  if (GetEnvironmentVariableW(L"KRYFO_SYSTEM_TITLE", v, 4) == 1 &&
      v[0] == L'1') {
    return false;
  }
  HIGHCONTRASTW hc{};
  hc.cbSize = sizeof(hc);
  return !(SystemParametersInfoW(SPI_GETHIGHCONTRAST, sizeof(hc), &hc, 0) &&
           (hc.dwFlags & HCF_HIGHCONTRASTON) != 0);
}

using EnableNonClientDpiScaling = BOOL __stdcall(HWND hwnd);

// Scale helper to convert logical scaler values to physical using passed in
// scale factor
int Scale(int source, double scale_factor) {
  return static_cast<int>(source * scale_factor);
}

// Dynamically loads the |EnableNonClientDpiScaling| from the User32 module.
// This API is only needed for PerMonitor V1 awareness mode.
void EnableFullDpiSupportIfAvailable(HWND hwnd) {
  HMODULE user32_module = LoadLibraryA("User32.dll");
  if (!user32_module) {
    return;
  }
  auto enable_non_client_dpi_scaling =
      reinterpret_cast<EnableNonClientDpiScaling*>(
          GetProcAddress(user32_module, "EnableNonClientDpiScaling"));
  if (enable_non_client_dpi_scaling != nullptr) {
    enable_non_client_dpi_scaling(hwnd);
  }
  FreeLibrary(user32_module);
}

}  // namespace

// Manages the Win32Window's window class registration.
class WindowClassRegistrar {
 public:
  ~WindowClassRegistrar() = default;

  // Returns the singleton registrar instance.
  static WindowClassRegistrar* GetInstance() {
    if (!instance_) {
      instance_ = new WindowClassRegistrar();
    }
    return instance_;
  }

  // Returns the name of the window class, registering the class if it hasn't
  // previously been registered.
  const wchar_t* GetWindowClass();

  // Unregisters the window class. Should only be called if there are no
  // instances of the window.
  void UnregisterWindowClass();

 private:
  WindowClassRegistrar() = default;

  static WindowClassRegistrar* instance_;

  bool class_registered_ = false;
};

WindowClassRegistrar* WindowClassRegistrar::instance_ = nullptr;

const wchar_t* WindowClassRegistrar::GetWindowClass() {
  if (!class_registered_) {
    WNDCLASS window_class{};
    window_class.hCursor = LoadCursor(nullptr, IDC_ARROW);
    window_class.lpszClassName = kWindowClassName;
    window_class.style = CS_HREDRAW | CS_VREDRAW;
    window_class.cbClsExtra = 0;
    window_class.cbWndExtra = 0;
    window_class.hInstance = GetModuleHandle(nullptr);
    window_class.hIcon =
        LoadIcon(window_class.hInstance, MAKEINTRESOURCE(IDI_APP_ICON));
    window_class.hbrBackground = 0;
    window_class.lpszMenuName = nullptr;
    window_class.lpfnWndProc = Win32Window::WndProc;
    RegisterClass(&window_class);
    class_registered_ = true;
  }
  return kWindowClassName;
}

void WindowClassRegistrar::UnregisterWindowClass() {
  UnregisterClass(kWindowClassName, nullptr);
  class_registered_ = false;
}

Win32Window::Win32Window() {
  ++g_active_window_count;
}

Win32Window::~Win32Window() {
  if (g_bar_window == this) g_bar_window = nullptr;
  --g_active_window_count;
  Destroy();
}

bool Win32Window::Create(const std::wstring& title,
                         const Point& origin,
                         const Size& size) {
  Destroy();

  const wchar_t* window_class =
      WindowClassRegistrar::GetInstance()->GetWindowClass();

  const POINT target_point = {static_cast<LONG>(origin.x),
                              static_cast<LONG>(origin.y)};
  HMONITOR monitor = MonitorFromPoint(target_point, MONITOR_DEFAULTTONEAREST);
  UINT dpi = FlutterDesktopGetDpiForMonitor(monitor);
  double scale_factor = dpi / 96.0;

  custom_frame_ = OwnBar();

  HWND window = CreateWindow(
      window_class, title.c_str(), WS_OVERLAPPEDWINDOW,
      Scale(origin.x, scale_factor), Scale(origin.y, scale_factor),
      Scale(size.width, scale_factor), Scale(size.height, scale_factor),
      nullptr, nullptr, GetModuleHandle(nullptr), this);

  if (!window) {
    return false;
  }

  UpdateTheme(window);

  return OnCreate();
}

bool Win32Window::Show() {
  return ShowWindow(window_handle_, SW_SHOWNORMAL);
}

// static
LRESULT CALLBACK Win32Window::WndProc(HWND const window,
                                      UINT const message,
                                      WPARAM const wparam,
                                      LPARAM const lparam) noexcept {
  if (message == WM_NCCREATE) {
    auto window_struct = reinterpret_cast<CREATESTRUCT*>(lparam);
    SetWindowLongPtr(window, GWLP_USERDATA,
                     reinterpret_cast<LONG_PTR>(window_struct->lpCreateParams));

    auto that = static_cast<Win32Window*>(window_struct->lpCreateParams);
    EnableFullDpiSupportIfAvailable(window);
    that->window_handle_ = window;
  } else if (Win32Window* that = GetThisFromHandle(window)) {
    return that->MessageHandler(window, message, wparam, lparam);
  }

  return DefWindowProc(window, message, wparam, lparam);
}

LRESULT
Win32Window::MessageHandler(HWND hwnd,
                            UINT const message,
                            WPARAM const wparam,
                            LPARAM const lparam) noexcept {
  switch (message) {
    case WM_NCCALCSIZE: {
      if (!custom_frame_) break;
      // the frame windows would give, without its caption: the sides and
      // the bottom keep their resize borders, the top is the app's. the
      // window's rect comes first in lparam either way
      RECT* rect = reinterpret_cast<RECT*>(lparam);
      const LONG top = rect->top;
      LRESULT result = DefWindowProc(hwnd, message, wparam, lparam);
      if (result != 0) return result;
      rect->top = top;
      if (IsZoomed(hwnd)) {
        // a maximized window hangs over the screen by its frame
        UINT dpi = FlutterDesktopGetDpiForHWND(hwnd);
        rect->top += GetSystemMetricsForDpi(SM_CYSIZEFRAME, dpi) +
                     GetSystemMetricsForDpi(SM_CXPADDEDBORDER, dpi);
      }
      return 0;
    }

    case WM_NCHITTEST: {
      if (!custom_frame_) break;
      POINT p = {GET_X_LPARAM(lparam), GET_Y_LPARAM(lparam)};
      ScreenToClient(hwnd, &p);
      int hit = BarHit(p);
      if (hit != HTNOWHERE) return hit;
      break;
    }

    // over the maximize button the view gets no pointer: hover and press
    // are said to dart, the click is done here. windows 11 shows its snap
    // layouts there by itself
    case WM_NCMOUSEMOVE:
      if (!custom_frame_) break;
      if (wparam == static_cast<WPARAM>(HTMAXBUTTON)) {
        if (!max_tracked_) {
          TRACKMOUSEEVENT track{};
          track.cbSize = sizeof(track);
          track.dwFlags = TME_LEAVE | TME_NONCLIENT;
          track.hwndTrack = hwnd;
          max_tracked_ = TrackMouseEvent(&track) != FALSE;
        }
        SetMaxState(max_state_ == 2 ? 2 : 1);
        return 0;
      }
      SetMaxState(0);
      break;
    case WM_NCMOUSELEAVE:
      max_tracked_ = false;
      SetMaxState(0);
      break;
    case WM_NCLBUTTONDOWN:
    case WM_NCLBUTTONDBLCLK:
      if (custom_frame_ && wparam == static_cast<WPARAM>(HTMAXBUTTON)) {
        SetMaxState(2);
        return 0;
      }
      break;
    case WM_NCLBUTTONUP:
      if (custom_frame_ && wparam == static_cast<WPARAM>(HTMAXBUTTON)) {
        bool pressed = max_state_ == 2;
        SetMaxState(1);
        if (pressed) ToggleMaximize();
        return 0;
      }
      break;

    case WM_SETTINGCHANGE:
      CheckContrast();
      break;

    case WM_DESTROY:
      window_handle_ = nullptr;
      Destroy();
      if (quit_on_close_) {
        PostQuitMessage(0);
      }
      return 0;

    case WM_DPICHANGED: {
      auto newRectSize = reinterpret_cast<RECT*>(lparam);
      LONG newWidth = newRectSize->right - newRectSize->left;
      LONG newHeight = newRectSize->bottom - newRectSize->top;

      SetWindowPos(hwnd, nullptr, newRectSize->left, newRectSize->top, newWidth,
                   newHeight, SWP_NOZORDER | SWP_NOACTIVATE);

      return 0;
    }
    case WM_SIZE: {
      RECT rect = GetClientArea();
      if (child_content_ != nullptr) {
        // Size and position the child window.
        MoveWindow(child_content_, rect.left, rect.top, rect.right - rect.left,
                   rect.bottom - rect.top, TRUE);
      }
      OnFrameChanged();
      return 0;
    }

    case WM_GETMINMAXINFO: {
      // the narrowest window the phone layout still fits, at this dpi
      auto info = reinterpret_cast<MINMAXINFO*>(lparam);
      double scale = FlutterDesktopGetDpiForHWND(hwnd) / 96.0;
      RECT frame = {0, 0, Scale(kMinWidth, scale), Scale(kMinHeight, scale)};
      AdjustWindowRectEx(&frame, GetWindowLong(hwnd, GWL_STYLE), FALSE,
                         GetWindowLong(hwnd, GWL_EXSTYLE));
      info->ptMinTrackSize.x = frame.right - frame.left;
      info->ptMinTrackSize.y = frame.bottom - frame.top;
      return 0;
    }

    case WM_ACTIVATE:
      if (child_content_ != nullptr) {
        SetFocus(child_content_);
      }
      active_ = LOWORD(wparam) != WA_INACTIVE;
      OnFrameChanged();
      return 0;

    case WM_DWMCOLORIZATIONCOLORCHANGED:
      UpdateTheme(hwnd);
      return 0;
  }

  return DefWindowProc(window_handle_, message, wparam, lparam);
}

void Win32Window::Destroy() {
  OnDestroy();

  if (window_handle_) {
    DestroyWindow(window_handle_);
    window_handle_ = nullptr;
  }
  if (g_active_window_count == 0) {
    WindowClassRegistrar::GetInstance()->UnregisterWindowClass();
  }
}

Win32Window* Win32Window::GetThisFromHandle(HWND const window) noexcept {
  return reinterpret_cast<Win32Window*>(
      GetWindowLongPtr(window, GWLP_USERDATA));
}

int Win32Window::BarHit(POINT p) {
  RECT client;
  GetClientRect(window_handle_, &client);
  double scale = FlutterDesktopGetDpiForHWND(window_handle_) / 96.0;
  int height = bar_height_ > 0 ? bar_height_ : Scale(kBarHeight, scale);
  if (p.x < 0 || p.y < 0 || p.x >= client.right || p.y >= height) {
    return HTNOWHERE;
  }
  if (!IsZoomed(window_handle_)) {
    // no frame above the bar: its top edge resizes
    int edge = Scale(kTopEdge, scale);
    if (p.y < edge) {
      if (p.x < 2 * edge) return HTTOPLEFT;
      if (p.x >= client.right - 2 * edge) return HTTOPRIGHT;
      return HTTOP;
    }
  }
  if (bar_height_ > 0) {
    if (PtInRect(&max_rect_, p)) return HTMAXBUTTON;
    // minimize and close are the view's own clicks
    if (p.x >= buttons_left_ && p.x < buttons_right_) return HTCLIENT;
  }
  // the rest drags, maximizes on a double click and opens the system menu
  return HTCAPTION;
}

// static
LRESULT CALLBACK Win32Window::ChildProc(HWND window, UINT message,
                                        WPARAM wparam,
                                        LPARAM lparam) noexcept {
  Win32Window* that = g_bar_window;
  if (g_child_proc == nullptr) {
    return DefWindowProc(window, message, wparam, lparam);
  }
  if (message == WM_NCHITTEST && that != nullptr && that->custom_frame_ &&
      that->window_handle_ != nullptr) {
    POINT p = {GET_X_LPARAM(lparam), GET_Y_LPARAM(lparam)};
    ScreenToClient(that->window_handle_, &p);
    int hit = that->BarHit(p);
    // not the view's: the window under it is asked
    if (hit != HTNOWHERE && hit != HTCLIENT) return HTTRANSPARENT;
  }
  return CallWindowProc(g_child_proc, window, message, wparam, lparam);
}

void Win32Window::SetBar(int height, const RECT& max_button, int buttons_left,
                         int buttons_right) {
  bar_height_ = height > 0 ? height : 0;
  max_rect_ = max_button;
  buttons_left_ = buttons_left;
  buttons_right_ = buttons_right;
  if (bar_height_ == 0) SetMaxState(0);
}

void Win32Window::SetMaxState(int state) {
  if (state == max_state_) return;
  max_state_ = state;
  OnMaxButton(state);
}

void Win32Window::Minimize() {
  if (window_handle_) PostMessage(window_handle_, WM_SYSCOMMAND, SC_MINIMIZE, 0);
}

void Win32Window::ToggleMaximize() {
  if (!window_handle_) return;
  PostMessage(window_handle_, WM_SYSCOMMAND,
              IsZoomed(window_handle_) ? SC_RESTORE : SC_MAXIMIZE, 0);
}

void Win32Window::CheckContrast() {
  bool custom = OwnBar();
  if (custom == custom_frame_ || window_handle_ == nullptr) return;
  custom_frame_ = custom;
  SetMaxState(0);
  // the frame is worked out again, with or without its caption
  SetWindowPos(window_handle_, nullptr, 0, 0, 0, 0,
               SWP_NOMOVE | SWP_NOSIZE | SWP_NOZORDER | SWP_NOACTIVATE |
                   SWP_FRAMECHANGED);
  OnFrameChanged();
}

void Win32Window::SetChildContent(HWND content) {
  child_content_ = content;
  SetParent(content, window_handle_);
  if (g_bar_window == nullptr && child_proc_ == nullptr) {
    g_bar_window = this;
    child_proc_ = reinterpret_cast<WNDPROC>(SetWindowLongPtr(
        content, GWLP_WNDPROC, reinterpret_cast<LONG_PTR>(ChildProc)));
    g_child_proc = child_proc_;
  }
  RECT frame = GetClientArea();

  MoveWindow(content, frame.left, frame.top, frame.right - frame.left,
             frame.bottom - frame.top, true);

  SetFocus(child_content_);
}

RECT Win32Window::GetClientArea() {
  RECT frame;
  GetClientRect(window_handle_, &frame);
  return frame;
}

HWND Win32Window::GetHandle() {
  return window_handle_;
}

void Win32Window::SetQuitOnClose(bool quit_on_close) {
  quit_on_close_ = quit_on_close;
}

bool Win32Window::OnCreate() {
  // No-op; provided for subclasses.
  return true;
}

void Win32Window::OnDestroy() {
  // No-op; provided for subclasses.
}

void Win32Window::SetDarkTitle(bool dark) {
  app_dark_ = dark ? 1 : 0;
  if (window_handle_ == nullptr) return;
  UpdateTheme(window_handle_);
  // the caption is drawn again with the new colours
  SetWindowPos(window_handle_, nullptr, 0, 0, 0, 0,
               SWP_NOMOVE | SWP_NOSIZE | SWP_NOZORDER | SWP_NOACTIVATE |
                   SWP_FRAMECHANGED);
}

void Win32Window::UpdateTheme(HWND const window) {
  if (app_dark_ >= 0) {
    BOOL enable_dark_mode = app_dark_ == 1;
    DwmSetWindowAttribute(window, DWMWA_USE_IMMERSIVE_DARK_MODE,
                          &enable_dark_mode, sizeof(enable_dark_mode));
    return;
  }
  DWORD light_mode;
  DWORD light_mode_size = sizeof(light_mode);
  LSTATUS result = RegGetValue(HKEY_CURRENT_USER, kGetPreferredBrightnessRegKey,
                               kGetPreferredBrightnessRegValue,
                               RRF_RT_REG_DWORD, nullptr, &light_mode,
                               &light_mode_size);

  if (result == ERROR_SUCCESS) {
    BOOL enable_dark_mode = light_mode == 0;
    DwmSetWindowAttribute(window, DWMWA_USE_IMMERSIVE_DARK_MODE,
                          &enable_dark_mode, sizeof(enable_dark_mode));
  }
}
