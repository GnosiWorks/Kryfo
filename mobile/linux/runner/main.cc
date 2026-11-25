#include <stdlib.h>
#include <sys/prctl.h>
#include <unistd.h>

#include "my_application.h"
#include "update_probe.h"

int main(int argc, char** argv) {
  // the updater asks whether this copy runs here before it takes over
  if (getenv(KRYFO_UPDATE_PROBE_ENV) != nullptr) {
    char exe[PATH_MAX];
    ssize_t n = readlink("/proc/self/exe", exe, sizeof(exe) - 1);
    if (n <= 0) return 3;
    exe[n] = 0;
    return kryfo_update_probe(exe);
  }
  // no core dump of a process holding keys and messages, and no other
  // process of the same user may attach to read its memory
  prctl(PR_SET_DUMPABLE, 0, 0, 0, 0);
  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
