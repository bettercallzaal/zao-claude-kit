# Self-paced loops: report on change, idle on silence

A loop that polls every minute costs tokens every minute and trains its reader
to ignore it. The pattern that held up:

1. The loop decides its own next wake-up from what it is actually waiting for -
   a CI run gets one check at its usual duration, an idle watch gets 20-30
   minutes, a human decision gets no polling at all (humans are not polled).
2. It reports only when something changed. "No change" is a counter, not a
   message. Two consecutive empty passes mean stop, not lengthen.
3. Every pass leaves a written artifact (a log line, a row in a status file),
   so the loop's history is readable without its transcript.
4. A count the loop reports must be able to reach zero. A metric that cannot
   reach zero is a metric nobody reads (`noisy-signal-guard.md`).
5. Idle is not rest. A loop with an empty queue audits its own ground -
   does every tool it depends on still exist, is its brief still true, is
   anything it learned still unwritten - then idles.
