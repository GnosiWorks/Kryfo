// SPDX-License-Identifier: GPL-3.0-or-later
// the updater's look at a new copy before it takes over: the program got
// this far, so it loaded, and every library in lib/ beside it loads too.
// nothing of the app runs, no data is opened. 0 when all loads
#ifndef KRYFO_UPDATE_PROBE_H_
#define KRYFO_UPDATE_PROBE_H_

#include <dirent.h>
#include <dlfcn.h>
#include <limits.h>
#include <stdio.h>
#include <string.h>

// the variable that asks for it (pc_update.dart sets it on the new copy)
#define KRYFO_UPDATE_PROBE_ENV "KRYFO_UPDATE_PROBE"

static inline int kryfo_update_probe(const char* exe) {
  char lib[PATH_MAX];
  const char* slash = strrchr(exe, '/');
  if (slash == nullptr) return 3;
  int n = snprintf(lib, sizeof(lib), "%.*s/lib", (int)(slash - exe), exe);
  if (n <= 0 || n >= (int)sizeof(lib)) return 3;
  DIR* dir = opendir(lib);
  if (dir == nullptr) return 3;
  int found = 0;
  int bad = 0;
  struct dirent* e;
  while ((e = readdir(dir)) != nullptr) {
    // libx.so and versioned ones (libsqlcipher.so.0)
    size_t len = strlen(e->d_name);
    bool so_end = len > 3 && strcmp(e->d_name + len - 3, ".so") == 0;
    if (!so_end && strstr(e->d_name, ".so.") == nullptr) continue;
    char so[PATH_MAX];
    n = snprintf(so, sizeof(so), "%s/%s", lib, e->d_name);
    if (n <= 0 || n >= (int)sizeof(so)) {
      bad = 1;
      continue;
    }
    found++;
    if (dlopen(so, RTLD_NOW | RTLD_LOCAL) == nullptr) {
      fprintf(stderr, "update probe: %s\n", dlerror());
      bad = 1;
    }
  }
  closedir(dir);
  return found == 0 || bad ? 3 : 0;
}

#endif  // KRYFO_UPDATE_PROBE_H_
