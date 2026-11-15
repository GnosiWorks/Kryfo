#!/bin/sh
# writes engine/loadtest_prod_test.go into the engine tree $1: the release's
# values for what TestMain turns off for the unit tests (the start's turns,
# the dial pace, and on engines that have them the tor brake and the route
# ask's wait). generated, as an older engine lacks the newer knobs
e="$1/engine"
{
  echo '//go:build loadtest'
  echo
  echo 'package main'
  echo
  echo 'import ("testing"; "time")'
  echo
  echo 'func ltProd(t *testing.T) {'
  echo '	oldSpread, oldGap := subSpread, paceGap.Load()'
  echo '	subSpread = time.Minute'
  echo '	paceGap.Store(int64(260 * time.Millisecond))'
  echo '	t.Cleanup(func() { subSpread = oldSpread; paceGap.Store(oldGap) })'
  if grep -q 'torBrakeGap' "$e"/dialpace.go 2>/dev/null; then
    echo '	oldBrake := torBrakeGap.Load()'
    echo '	torBrakeGap.Store(int64(250 * time.Millisecond))'
    echo '	t.Cleanup(func() { torBrakeGap.Store(oldBrake) })'
  fi
  if grep -q 'routeAskWait' "$e"/route.go 2>/dev/null; then
    echo '	oldAsk := routeAskWait'
    echo '	routeAskWait = 15 * time.Second'
    echo '	t.Cleanup(func() { routeAskWait = oldAsk })'
  fi
  echo '}'
} > "$e/loadtest_prod_test.go"
gofmt -w "$e/loadtest_prod_test.go" 2>/dev/null || true
