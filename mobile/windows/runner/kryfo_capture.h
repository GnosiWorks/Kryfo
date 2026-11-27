#ifndef RUNNER_KRYFO_CAPTURE_H_
#define RUNNER_KRYFO_CAPTURE_H_

#include <windows.h>

namespace kryfo {

// the app-wide block on windows: the window stays out of screenshots,
// recording, screen sharing and Recall, and the taskbar, alt-tab and peek
// previews show a plain card with the app's icon instead of its content.
// no flutter in here, so a bare test window can use the same code
class CaptureShield {
 public:
  // true when windows took the capture block (or, off, dropped it)
  bool Set(HWND window, bool on);

  // the card's colours follow the app's theme
  void SetDark(HWND window, bool dark);

  // the window's size changed: the previews are drawn again
  void Resized(HWND window);

  // the preview asks; true when answered here
  bool Handle(HWND window, UINT message, WPARAM wparam, LPARAM lparam);

  bool on() const { return on_; }
  // WDA_EXCLUDEFROMCAPTURE, WDA_MONITOR (before windows 10 2004) or WDA_NONE
  DWORD affinity() const { return affinity_; }

 private:
  bool on_ = false;
  bool dark_ = true;
  DWORD affinity_ = 0;
};

// the windows build number as the kernel has it (not the manifest's), 0
// when it will not say
DWORD WindowsBuild();

// windows 11's first build, where Recall can exist
constexpr DWORD kRecallBuild = 22000;

}  // namespace kryfo

#endif  // RUNNER_KRYFO_CAPTURE_H_
