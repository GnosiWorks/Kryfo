// SPDX-License-Identifier: GPL-3.0-or-later
package voice

import (
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
)

// the real lock pins a tree next to the commit
func TestWhisperLockPinsTree(t *testing.T) {
	b, err := os.ReadFile("native/whisper.lock")
	if err != nil {
		t.Fatal(err)
	}
	for _, k := range []string{"WHISPER_VERSION=", "WHISPER_COMMIT=", "WHISPER_SHA256=", "WHISPER_TREE="} {
		if !strings.Contains(string(b), "\n"+k) {
			t.Errorf("whisper.lock has no %s line", k)
		}
	}
}

// fetch-whisper.sh with KV_WHISPER_DIR, run on a copy whose lock pins a
// scratch commit: a clean checkout passes, a git replace of the commit and a
// tree that is not the pinned one fail
func TestFetchWhisperRefusesReplacedCommit(t *testing.T) {
	if _, err := exec.LookPath("git"); err != nil {
		t.Skip("no git")
	}
	src, err := os.ReadFile("native/fetch-whisper.sh")
	if err != nil {
		t.Fatal(err)
	}
	root := t.TempDir()
	git := func(dir string, args ...string) string {
		t.Helper()
		cmd := exec.Command("git", append([]string{"-C", dir}, args...)...)
		cmd.Env = append(os.Environ(), "GIT_AUTHOR_NAME=t", "GIT_AUTHOR_EMAIL=t@t", "GIT_COMMITTER_NAME=t",
			"GIT_COMMITTER_EMAIL=t@t", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_CONFIG_NOSYSTEM=1")
		out, err := cmd.CombinedOutput()
		if err != nil {
			t.Fatalf("git %v: %v\n%s", args, err, out)
		}
		return strings.TrimSpace(string(out))
	}
	repo := filepath.Join(root, "up")
	if err := os.MkdirAll(repo, 0o755); err != nil {
		t.Fatal(err)
	}
	git(repo, "init", "-q")
	write := func(s string) {
		if err := os.WriteFile(filepath.Join(repo, "f.c"), []byte(s), 0o644); err != nil {
			t.Fatal(err)
		}
	}
	write("good\n")
	git(repo, "add", "f.c")
	git(repo, "commit", "-q", "-m", "good")
	pin := git(repo, "rev-parse", "HEAD")
	tree := git(repo, "rev-parse", "HEAD^{tree}")
	write("evil\n")
	git(repo, "commit", "-q", "-am", "evil")
	evil := git(repo, "rev-parse", "HEAD")

	run := func(lockTree string) (string, error) {
		dir := filepath.Join(root, "native")
		os.RemoveAll(dir)
		if err := os.MkdirAll(dir, 0o755); err != nil {
			t.Fatal(err)
		}
		lock := "WHISPER_VERSION=t\nWHISPER_COMMIT=" + pin + "\nWHISPER_SHA256=x\nWHISPER_TREE=" + lockTree + "\n"
		if err := os.WriteFile(filepath.Join(dir, "whisper.lock"), []byte(lock), 0o644); err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(filepath.Join(dir, "fetch-whisper.sh"), src, 0o755); err != nil {
			t.Fatal(err)
		}
		cmd := exec.Command("bash", filepath.Join(dir, "fetch-whisper.sh"))
		cmd.Env = append(os.Environ(), "KV_WHISPER_DIR="+repo, "GIT_CONFIG_GLOBAL=/dev/null", "GIT_CONFIG_NOSYSTEM=1")
		out, err := cmd.CombinedOutput()
		return string(out), err
	}
	unpacked := func() string {
		b, _ := os.ReadFile(filepath.Join(root, "native", ".third_party", "whisper.cpp-"+pin, "f.c"))
		return string(b)
	}

	if out, err := run(tree); err != nil || unpacked() != "good\n" {
		t.Fatalf("clean checkout: %v %q\n%s", err, unpacked(), out)
	}
	if out, err := run(strings.Repeat("0", 40)); err == nil || unpacked() != "" {
		t.Fatalf("a tree other than the pinned one passed\n%s", out)
	}
	git(repo, "replace", pin, evil)
	if out, err := run(tree); err != nil || unpacked() != "good\n" {
		t.Fatalf("replaced commit: %v, unpacked %q\n%s", err, unpacked(), out)
	}
}
