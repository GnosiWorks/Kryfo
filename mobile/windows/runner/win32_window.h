#ifndef RUNNER_WIN32_WINDOW_H_
#define RUNNER_WIN32_WINDOW_H_

#include <windows.h>

#include <functional>
#include <memory>
#include <string>

// A class abstraction for a high DPI-aware Win32 Window. Intended to be
// inherited from by classes that wish to specialize with custom
// rendering and input handling
class Win32Window {
 public:
  struct Point {
    unsigned int x;
    unsigned int y;
    Point(unsigned int x, unsigned int y) : x(x), y(y) {}
  };

  struct Size {
    unsigned int width;
    unsigned int height;
    Size(unsigned int width, unsigned int height)
        : width(width), height(height) {}
  };

  Win32Window();
  virtual ~Win32Window();

  // Creates a win32 window with |title| that is positioned and sized using
  // |origin| and |size|. New windows are created on the default monitor. Window
  // sizes are specified to the OS in physical pixels, hence to ensure a
  // consistent size this function will scale the inputted width and height as
  // as appropriate for the default monitor. The window is invisible until
  // |Show| is called. Returns true if the window was created successfully.
  bool Create(const std::wstring& title, const Point& origin, const Size& size);

  // Show the current window. Returns true if the window was successfully shown.
  bool Show();

  // Release OS resources associated with window.
  void Destroy();

  // Inserts |content| into the window tree.
  void SetChildContent(HWND content);

  // Returns the backing Window handle to enable clients to set icon and other
  // window properties. Returns nullptr if the window has been destroyed.
  HWND GetHandle();

  // If true, closing this window will quit the application.
  void SetQuitOnClose(bool quit_on_close);

  // Return a RECT representing the bounds of the current client area.
  RECT GetClientArea();

  // the title bar follows the app's theme, not the system's, once the app
  // has said which it is
  void SetDarkTitle(bool dark);

  // the app draws the title bar and the window keeps no caption. false
  // with a contrast theme on: the system draws its own bar then
  bool custom_frame() const { return custom_frame_; }
  bool active() const { return active_; }

  // what dart's bar laid out, in client pixels: its height, the maximize
  // button, and where the run of the three buttons starts and ends. a
  // height of 0: no bar drawn, the top strip still drags the window
  void SetBar(int height, const RECT& max_button, int buttons_left,
              int buttons_right);

  // the bar's own buttons
  void Minimize();
  void ToggleMaximize();

 protected:
  // maximized, restored, active or not, or the caption handed back
  virtual void OnFrameChanged() {}

  // the pointer on the maximize button, which the view never sees:
  // 0 away, 1 over it, 2 held down
  virtual void OnMaxButton(int state) {}

  // Processes and route salient window messages for mouse handling,
  // size change and DPI. Delegates handling of these to member overloads that
  // inheriting classes can handle.
  virtual LRESULT MessageHandler(HWND window,
                                 UINT const message,
                                 WPARAM const wparam,
                                 LPARAM const lparam) noexcept;

  // Called when CreateAndShow is called, allowing subclass window-related
  // setup. Subclasses should return false if setup fails.
  virtual bool OnCreate();

  // Called when Destroy is called.
  virtual void OnDestroy();

 private:
  friend class WindowClassRegistrar;

  // OS callback called by message pump. Handles the WM_NCCREATE message which
  // is passed when the non-client area is being created and enables automatic
  // non-client DPI scaling so that the non-client area automatically
  // responds to changes in DPI. All other messages are handled by
  // MessageHandler.
  static LRESULT CALLBACK WndProc(HWND const window,
                                  UINT const message,
                                  WPARAM const wparam,
                                  LPARAM const lparam) noexcept;

  // Retrieves a class instance pointer for |window|
  static Win32Window* GetThisFromHandle(HWND const window) noexcept;

  // Update the window frame's theme to match the app's, else the system's.
  void UpdateTheme(HWND const window);

  // the bar's part under a point of the client area, as a hit test code.
  // HTNOWHERE below the bar
  int BarHit(POINT client);

  // the view's own window lets the bar's drag area, its top edge and the
  // maximize button through to this one
  static LRESULT CALLBACK ChildProc(HWND window, UINT message, WPARAM wparam,
                                    LPARAM lparam) noexcept;
  WNDPROC child_proc_ = nullptr;

  // the caption given up or taken back as the contrast theme says
  void CheckContrast();
  void SetMaxState(int state);

  bool custom_frame_ = true;
  bool active_ = true;
  int bar_height_ = 0;
  RECT max_rect_ = {0, 0, 0, 0};
  int buttons_left_ = 0;
  int buttons_right_ = 0;
  int max_state_ = 0;
  bool max_tracked_ = false;

  // -1 until the app says, then 0 light or 1 dark
  int app_dark_ = -1;

  bool quit_on_close_ = false;

  // window handle for top level window.
  HWND window_handle_ = nullptr;

  // window handle for hosted content.
  HWND child_content_ = nullptr;
};

#endif  // RUNNER_WIN32_WINDOW_H_
