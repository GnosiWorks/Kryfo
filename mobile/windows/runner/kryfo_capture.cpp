#include "kryfo_capture.h"

#include <dwmapi.h>

#include <algorithm>

#include "resource.h"

// an older sdk's headers have no name for it
#ifndef WDA_EXCLUDEFROMCAPTURE
#define WDA_EXCLUDEFROMCAPTURE 0x00000011
#endif

namespace kryfo {
namespace {

// the app's ink in the dark and light themes (theme.dart)
constexpr COLORREF kInkDark = RGB(0x0D, 0x0B, 0x09);
constexpr COLORREF kInkLight = RGB(0xF2, 0xEC, 0xDF);

void SetDwmFlag(HWND window, DWORD attribute, bool on) {
  BOOL v = on ? TRUE : FALSE;
  ::DwmSetWindowAttribute(window, attribute, &v, sizeof(v));
}

// the app's icon at about |side| pixels: the exe's own, else the window's
HICON IconFor(HWND window, int side, bool* owned) {
  *owned = false;
  HICON icon = static_cast<HICON>(::LoadImageW(::GetModuleHandleW(nullptr),
                                               MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                               side, side, LR_DEFAULTCOLOR));
  if (icon) {
    *owned = true;
    return icon;
  }
  icon = reinterpret_cast<HICON>(::SendMessageW(window, WM_GETICON, ICON_BIG, 0));
  if (!icon) icon = reinterpret_cast<HICON>(::GetClassLongPtrW(window, GCLP_HICON));
  if (!icon) icon = ::LoadIconW(nullptr, IDI_APPLICATION);
  return icon;
}

// a plain card of |w| by |h| in the theme's ink with the icon in the middle,
// 32 bits top-down and opaque, as dwm takes it. null when gdi refuses
HBITMAP Card(HWND window, int w, int h, bool dark) {
  if (w <= 0 || h <= 0) return nullptr;
  BITMAPINFO info = {};
  info.bmiHeader.biSize = sizeof(info.bmiHeader);
  info.bmiHeader.biWidth = w;
  info.bmiHeader.biHeight = -h;
  info.bmiHeader.biPlanes = 1;
  info.bmiHeader.biBitCount = 32;
  info.bmiHeader.biCompression = BI_RGB;
  void* bits = nullptr;
  HDC screen = ::GetDC(nullptr);
  HBITMAP bmp = ::CreateDIBSection(screen, &info, DIB_RGB_COLORS, &bits, nullptr, 0);
  ::ReleaseDC(nullptr, screen);
  if (!bmp || !bits) return nullptr;

  const COLORREF ink = dark ? kInkDark : kInkLight;
  const DWORD fill = 0xFF000000u | (static_cast<DWORD>(GetRValue(ink)) << 16) |
                     (static_cast<DWORD>(GetGValue(ink)) << 8) | GetBValue(ink);
  DWORD* px = static_cast<DWORD*>(bits);
  std::fill(px, px + static_cast<size_t>(w) * h, fill);

  const int side = std::clamp(std::min(w, h) / 3, 16, 256);
  if (std::min(w, h) >= side) {
    bool owned = false;
    HICON icon = IconFor(window, side, &owned);
    HDC dc = ::CreateCompatibleDC(nullptr);
    if (dc && icon) {
      HGDIOBJ old = ::SelectObject(dc, bmp);
      ::DrawIconEx(dc, (w - side) / 2, (h - side) / 2, icon, side, side, 0, nullptr, DI_NORMAL);
      ::GdiFlush();
      ::SelectObject(dc, old);
    }
    if (dc) ::DeleteDC(dc);
    if (owned && icon) ::DestroyIcon(icon);
    // gdi leaves the alpha as it likes: the card is opaque everywhere
    for (size_t i = 0, n = static_cast<size_t>(w) * h; i < n; ++i) px[i] |= 0xFF000000u;
  }
  return bmp;
}

}  // namespace

bool CaptureShield::Set(HWND window, bool on) {
  if (!window) return false;
  BOOL done = FALSE;
  if (on) {
    // before windows 10 2004 the first is refused: there the window shows
    // black in captures instead
    done = ::SetWindowDisplayAffinity(window, WDA_EXCLUDEFROMCAPTURE);
    if (done) {
      affinity_ = WDA_EXCLUDEFROMCAPTURE;
    } else {
      done = ::SetWindowDisplayAffinity(window, WDA_MONITOR);
      if (done) affinity_ = WDA_MONITOR;
    }
  } else {
    done = ::SetWindowDisplayAffinity(window, WDA_NONE);
    if (done) affinity_ = WDA_NONE;
  }
  // the previews: a card from here instead of the live window. set even
  // when the affinity was refused, so they never show what captures cannot
  on_ = on;
  SetDwmFlag(window, DWMWA_FORCE_ICONIC_REPRESENTATION, on);
  SetDwmFlag(window, DWMWA_HAS_ICONIC_BITMAP, on);
  SetDwmFlag(window, DWMWA_DISALLOW_PEEK, on);
  if (on) ::DwmInvalidateIconicBitmaps(window);
  return done != FALSE;
}

void CaptureShield::SetDark(HWND window, bool dark) {
  if (dark == dark_) return;
  dark_ = dark;
  if (on_ && window) ::DwmInvalidateIconicBitmaps(window);
}

void CaptureShield::Resized(HWND window) {
  if (on_ && window) ::DwmInvalidateIconicBitmaps(window);
}

bool CaptureShield::Handle(HWND window, UINT message, WPARAM, LPARAM lparam) {
  if (!on_) return false;
  if (message == WM_DWMSENDICONICTHUMBNAIL) {
    // the most dwm takes, the window's shape kept inside it
    const int most_w = HIWORD(lparam);
    const int most_h = LOWORD(lparam);
    RECT r = {};
    ::GetWindowRect(window, &r);
    const int ww = std::max(1L, r.right - r.left);
    const int wh = std::max(1L, r.bottom - r.top);
    int w = most_w;
    int h = static_cast<int>(static_cast<long long>(most_w) * wh / ww);
    if (h > most_h) {
      h = most_h;
      w = static_cast<int>(static_cast<long long>(most_h) * ww / wh);
    }
    HBITMAP bmp = Card(window, std::max(1, w), std::max(1, h), dark_);
    if (bmp) {
      ::DwmSetIconicThumbnail(window, bmp, 0);
      ::DeleteObject(bmp);
    }
    return true;
  }
  if (message == WM_DWMSENDICONICLIVEPREVIEWBITMAP) {
    RECT r = {};
    ::GetWindowRect(window, &r);
    HBITMAP bmp = Card(window, r.right - r.left, r.bottom - r.top, dark_);
    if (bmp) {
      ::DwmSetIconicLivePreviewBitmap(window, bmp, nullptr, 0);
      ::DeleteObject(bmp);
    }
    return true;
  }
  return false;
}

DWORD WindowsBuild() {
  using RtlGetVersionFn = LONG(WINAPI*)(OSVERSIONINFOW*);
  HMODULE ntdll = ::GetModuleHandleW(L"ntdll.dll");
  if (!ntdll) return 0;
  auto get = reinterpret_cast<RtlGetVersionFn>(
      reinterpret_cast<void*>(::GetProcAddress(ntdll, "RtlGetVersion")));
  if (!get) return 0;
  OSVERSIONINFOW v = {};
  v.dwOSVersionInfoSize = sizeof(v);
  if (get(&v) != 0) return 0;
  return v.dwMajorVersion >= 10 ? v.dwBuildNumber : 0;
}

}  // namespace kryfo
