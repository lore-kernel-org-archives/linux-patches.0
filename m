Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873474;
	b=Q19xcquBbY/Un5ZtYxrz+O4vy6lTw6+xuMiUiLKlV5f77Xf+lCMBZ1xRT0tdcUS/zxzY
	 mSepg9tMQsbEJh//MX6s67bKcs33P4GqMiSZM8zPNa3XntDVRoevFEctVY8k8/JbAo+UD
	 NbI5v/Xjl99AN3YrAJhj6Qam9ApKXZ2SD5HpZWHMzGCG7C+Hk0vfj1z/0npRZhvO19tdq
	 55kpObLXFykPjweB0ajc8O3C79qxWyx9zY66UWDr4tHS+prLRpiNHN3/Y1cEvmCrA29iW
	 Q08LWkYyX8Y4+TW/KcaDgNZiT9ECKQj/4BnB4bBj8LXLV5yHo9IYafgnX1IBxMLn+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=rpgowM+Ytu0Vmv01MMKwDFhahRVfxQieZ/IEUU8DNwM=;
	b=JZfhvaiNH8fduOl0j5W5/iRuYGGCAtGFIpSIrA4o63ssWMZxh8JJmzyvVkqkJrmig/wR
	 VtDYwLtv2NLw5znUp8jqDlen+khLfb5ruhW9zv4hIOxKZpAFGDN+BXblv8pO9UU8REmxn
	 c6+t/Ap/hE1VVsYo9l8kWiJcyxccKc2UjTfZz77gRnUykwW/TuhbmqMqtpvR5WeexX4gu
	 U0cxJkfcWJ0ETbyx7i3SGldyV9AIQig7LGw2ERr/i8ZP1cJYDnbDKU9eXAsd78yNpZy9+
	 0VZi/+9ujZYDTj3LaG7R1TLxgW8sYgprjuxX/BpctVu4XeLQrmCdfDIZa/jpKoULkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CR23m3RQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0402B6081B87;
	Mon, 21 Dec 2026 17:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CR23m3RQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69801F000D9;
	Mon, 21 Dec 2026 17:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873473;
	bh=rpgowM+Ytu0Vmv01MMKwDFhahRVfxQieZ/IEUU8DNwM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CR23m3RQQHdkbgHcVkFu1kQDf2YfgJNm7vX+FrByg8Lfml0EVBeTJo3BI0LpRRHxs
	 Gp3WUM3o0hYlqcUfAl2AukA2CechuXezt70xO+2JKxlAXqCjdFgy6mchOZFMCRIWem
	 aT7tMBIXVjNKJwDM92bFalPGSIe2JOegfYfdWnm3xyCBDCH5jfZGygyVDURnooKd+I
	 NLmqXXd9dxqbkYS1eMo05ydx940CMj2CKUm62VAdpBQmuuAiX0/PkTSW2tc/aiufNM
	 cA/d7s+Rq7C+eFXf5hdItk3ZmMdF42XkVXHoY1sPYGEJWw3V4+/5O6iWk+fTYo2eOI
	 l969cUBrJRilw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Pedro Fonseca <pedro@fonseca.com.pt>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	mathias.nyman@intel.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] usb: xhci: Unlock for command abort polling
Date: Mon, 21 Dec 2026 11:51:03 -0500
Message-ID: <20261221171316.1184659-148-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Michal Pecio <michal.pecio@gmail.com>

[ Upstream commit bbb013bc73bd32d95d2aa3f130db323336759c2a ]

xhci_abort_cmd_ring() requests abort, waits for the CRR bit to clear,
drops xhci->lock and waits for the Command Ring Stopped event.

The CRR wait timeout is 5 seconds as suggested by xHCI 4.6.1.2, which
means that if the xHC fails to complete the operation at all, we poll
with the lock held and IRQs disabled for several seconds. If any other
CPU tries to acquire the lock, it will spin likewise. IRQs get delays,
drivers log errors, tasks freeze, it's a mess.

So drop the lock earlier, before waiting for the CRR bit. It should be
safe - the sole caller sets cmd_ring_state to CMD_RING_STATE_ABORTED
before calling us, which will prevent others from ringing the command
doorbell and interfering with the abort. Queuing new commands during
this time poses no danger, and if the command we try to abort actually
completes concurrently, existing code already needs to deal with this.
And in my testing it does - it's trivial to trigger this on ASM1042,
where Address Device can't be aborted, but it completes as soon as the
offending device is unplugged, including during abort attempt.

Note that the lock still covers reinit_completion(), so it won't race
with complete() being called by the event handler. And works are not
reentrant, so another timeout can't expire while the lock is dropped.
We will configure timeout anew when restarting the ring.

One other difference is that now we also drop the lock if abort fails.
This too should be harmless. Commands queued during this time will be
released like any other pending commands. If the aborted command does
complete before we regain the lock, it's a waste, but not regression.

Reported-by: Pedro Fonseca <pedro@fonseca.com.pt>
Link: https://lore.kernel.org/linux-usb/16f65081-5a3c-4c30-9811-9017796a3373@fonseca.com.pt/
Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261009151624.618967-3-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# usb: xhci: Unlock for command abort polling (mainline bbb013bc73bd3),
checked against v7.3.6

**Verdict: backport to this tree.** It fixes a hard lockup that a user
hit twice, caused by a 5-second busy-wait with a spinlock held and IRQs
off. The change is 12 lines added and 10 removed in one function, it
applies cleanly, and every function involved is byte-identical to the
upstream pre-image.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem is `usb: xhci:`. Action verb is
  "Unlock". It claims to drop `xhci->lock` before the command-abort CRR
  polling, so the driver no longer spins for up to 5 s with IRQs
  disabled.
- **1.2 Tags.** Record:
  - Reported-by: Pedro Fonseca (a real user).
  - Link: to the lore bug report.
  - Signed-off-by: Michal Pecio (author), Mathias Nyman (xHCI
    maintainer), Greg Kroah-Hartman.
  - Link: to the patch.msgid of v2 02/11 in Mathias's usb-next series.
  - No Fixes:, no Cc: stable, no Tested-by: or Reviewed-by:.
- **1.3 Body.** Record:
  - Bug: if the xHC never clears CRR after an abort request,
    `xhci_handshake()` polls for 5 s while holding `xhci->lock` with
    IRQs disabled. Other CPUs spin on the lock, including from hard IRQ.
  - Symptom, in the author's words: "IRQs get delays, drivers log
    errors, tasks freeze, it's a mess".
  - The author argues the change is safe: `cmd_ring_state` is ABORTED,
    so nobody else can ring the doorbell; `reinit_completion()` stays
    under the lock; the delayed work cannot re-enter.
- **1.4 Hidden fix?** Record: this is plainly a fix. The reporter got
  NMI watchdog hard-LOCKUP splats.

## Phase 2: Diff analysis

- **2.1 Scope.** Record: one file (`drivers/usb/host/xhci-ring.c`), one
  function (`xhci_abort_cmd_ring()`), +12/-10. A surgical single-
  function fix.
- **2.2 Behaviour.** Record:
  - Before: write CMD_RING_ABORT, then `xhci_handshake()` up to 5 s with
    the lock held and IRQs off. On failure, halt and `hc_died` under the
    lock. On success, unlock, wait up to 2 s for completion, relock.
  - After: the unlock moves to just before `xhci_handshake()`. The
    completion wait runs only if the handshake succeeded. The lock is
    re-taken once, and then the failure path (halt + `hc_died`) or the
    success path (cleanup or restart the ring) runs under it.
- **2.3 Bug class.** Record: synchronization. The lock was held across a
  long atomic busy-wait, which produces hard lockups on other CPUs
  spinning in `xhci_irq`.
- **2.4 Quality.** Record:
  - The result is correct by inspection. `completed` is only read on the
    `ret >= 0` path, where it is always set.
  - The new unlocked window is the same kind of window that already
    existed for the 2 s `wait_for_completion_timeout()` since
    1c111b6c3844a (v4.10).
  - The doorbell is gated by `xhci_ring_cmd_db()` checking
    `CMD_RING_STATE_RUNNING`.
  - `xhci_hc_died()` returns early if DYING is already set, so a
    concurrent death is harmless.
  - Risk is low.

## Phase 3: Git history

- **3.1 Blame.** Record: the handshake-with-lock-held lines come from
  b92cc66c047ff7 (2012), d9f11ba9f107aa (2017) and 7aed15379db9c
  (v6.16-rc5, a revert that restored `xhci_handshake`). The lock drop
  around the completion wait comes from 1c111b6c3844a (v4.10-rc3). The
  bug has existed for many years and is present in 7.3.6.
- **3.2 Fixes: tag.** Record: none. Not applicable.
- **3.3 Related changes.** Record:
  - The commit is patch 02/11 of Mathias's "xhci features and fixes for
    usb-next" v2. Siblings include 24d2a690fb83c and 535faefca4029.
  - None of the siblings touches `xhci_abort_cmd_ring()`, so the patch
    stands alone.
  - `git apply --check` on v7.3.6 succeeds.
- **3.4 Author.** Record: Michal Pecio has 46 commits under
  `drivers/usb/host` in mainline and is a regular xHCI contributor. The
  maintainer, Mathias Nyman, applied the patch.
- **3.5 Dependencies.** Record: none. `xhci_abort_cmd_ring`,
  `xhci_handle_command_timeout`, `xhci_handle_stopped_cmd_ring`,
  `handle_cmd_completion`, `queue_command` and `xhci_handshake` are all
  byte-identical between HEAD and bbb013bc73bd3~1.

## Phase 4: Mailing list

- **4.1 Discussion.** Record:
  - `b4 dig` traced v1 (2026-08-24, standalone patch) to v2 02/11
    (2026-10-09, in Mathias's pull).
  - Michal pinged on 2026-10-02 ("worked for me… solves an annoying
    bug"). Mathias replied that he had added it to for-usb-next.
  - The sashiko-bot review raised one Medium point: the 5 s wait is
    still an atomic busy-wait (`readl_poll_timeout_atomic`). Michal
    answered that it is still an improvement and that converting it is
    out of scope. This is not a regression, because the same spin
    happened before with IRQs off.
  - No NAKs.
- **4.2 Reviewers.** Record: Mathias Nyman, Greg KH and linux-usb were
  on the thread.
- **4.3 Bug report.** Record:
  - Pedro Fonseca's report, "xhci: hard lockup on ASM2142 when Address
    Device command times out", on Fedora 7.1.8.
  - Two occurrences in three days. Both times the NMI watchdog reported
    "Watchdog detected hard LOCKUP".
  - One trace caught the lock holder (kworker in `xhci_handshake` ←
    `xhci_abort_cmd_ring` ← `xhci_handle_command_timeout`). The other
    caught a CPU spinning in `native_queued_spin_lock_slowpath` from
    `xhci_irq` in hard IRQ context.
  - USB input was lost and the machine was power-cycled.
  - Michal called it "a known bug when command abort fails", and said in
    the cover note it "has been annoying me and various others for
    years".
- **4.4 Series.** Record: the other patches in the series are unrelated
  and not required.
- **4.5 Stable discussion.** Record: none found. The commit is not in
  `~/stable-queue`. The `lei` search timed out after 90 s, but the
  partial results it returned had no stable-specific discussion of this
  patch.

## Phase 5: Semantic analysis

- **5.1 Functions.** Record: only `xhci_abort_cmd_ring()` changes.
- **5.2 Callers.** Record: the only caller is
  `xhci_handle_command_timeout()`, the `cmd_timer` delayed work. It sets
  `CMD_RING_STATE_ABORTED` before the call.
- **5.3 Callees.** Record: `xhci_handshake()`
  (`readl_poll_timeout_atomic`, 1 µs step, 5 s timeout),
  `wait_for_completion_timeout()`, `xhci_halt()`, `xhci_hc_died()`,
  `xhci_cleanup_command_queue()` and `xhci_handle_stopped_cmd_ring()`.
- **5.4 Reachability.** Record:
  - Any xHCI command timeout on a running ring triggers the path. The
    reported case is an Address Device during fast plug/unplug behind a
    hub.
  - A user with physical access can trigger it, and so can flaky devices
    or firmware.
  - Code that may run concurrently in the now-unlocked window is the
    event handler (`complete_all`, normal completion), `queue_command`
    (which only appends, because the doorbell is blocked) and `hc_died`
    (idempotent). All of these could already run during the existing 2 s
    window.
- **5.5 Similar patterns.** Record: other `xhci_handshake()` callers are
  still atomic. Michal noted this and it is out of scope.

## Phase 6: Local tree

- **6.1 Buggy code present?** Record: yes. Tree is v7.3.6, and lines
  516–548 hold the handshake with the lock held.
- **6.2 Applies?** Record: `git apply --check` passes cleanly.
- **6.3 Related fixes already here?** Record: none. There are no commits
  in v7.3..HEAD that touch this function.

## Phase 7: Subsystem

- **7.1 Criticality.** Record: USB host (xHCI) is IMPORTANT. Almost
  every x86 and arm64 machine uses it.
- **7.2 Activity.** Record: the subsystem is very active. This code has
  been mature since 2017.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: every xHCI user whose controller
  fails a command abort. ASMedia (ASM1042, ASM2142) is named, and the
  author says others hit it too.
- **8.2 Trigger.** Record: a command timeout followed by a failed abort.
  It is intermittent, but there is a concrete real-world trigger:
  plugging and unplugging a device behind a hub.
- **8.3 Severity.** Record: CRITICAL. Hard lockups with IRQs off for 5 s
  on several CPUs, which panics with `hardlockup_panic`. USB input is
  lost and the user may need to power-cycle.
- **8.4 Benefit vs risk.** Record:
  - Benefit is high: it removes multi-second IRQs-off spins and hard
    lockups.
  - Risk is low: about 20 lines in one function, and the concurrency
    window it widens already existed in the same function.
  - The commit has been in mainline since next-20261014 and 7.4-rc1, now
    at 7.4-rc5. No follow-up fix references it.

## Phase 9: Synthesis

- **9.1 Evidence.**
  - For: a real user report with two hard-LOCKUP traces; a long-standing
    bug present in 7.3.6; a small single-function fix; maintainer-
    applied; about 6 weeks in mainline with no fixups; clean apply with
    byte-identical context.
  - Against: it went through usb-next rather than usb-linus and carries
    no Cc: stable. It is also an incomplete improvement, since the 5 s
    busy-wait still burns a CPU, just with IRQs enabled and no lock
    held.
  - Unresolved: I did not compile-test locally.
- **9.2 Stable rules.**
  1. Obviously correct and tested: PASS. The author tested on ASM1042
     and it has been in mainline since rc1.
  2. Fixes a real bug: PASS. User-reported hard lockups.
  3. Important issue: PASS. Hard lockup or hang.
  4. Small and contained: PASS. +12/-10, one function.
  5. No new features or APIs: PASS.
  6. Applies to the local tree: PASS. Clean `git apply --check`.
- **9.3 Exception category.** Record: none applies. This is a regular
  bug fix.
- **9.4 Decision.** Record: YES.

## Verification

- [Phase 1] Read the full upstream message via `git show bbb013bc73bd3`.
  Tags: one Reported-by, two Link:, three SoBs; no Fixes: or Cc: stable.
- [Phase 2] Read the diff. `completed` is used only when `ret >= 0`. The
  lock is dropped before `xhci_handshake()` and re-taken before the
  halt, `hc_died` and restart paths.
- [Phase 3] `git describe HEAD` gives v7.3.6. `git blame` on lines
  518–548 shows the code dates from 2012/2017 and 2025 (7aed15379db9c,
  v6.16-rc5). `git describe --contains 1c111b6c3844a` gives v4.10-rc3.
- [Phase 3] The upstream commit is in origin/master (7.4-rc5). `git
  describe --contains` gives next-20261014.
- [Phase 3] `git log --grep=bbb013bc73bd` on origin/master under
  `drivers/usb` finds no follow-up fixes.
- [Phase 3] Series siblings were identified from the patch.msgid grep.
  None touches `xhci_abort_cmd_ring`.
- [Phase 3] `sha1sum` of `xhci_abort_cmd_ring`,
  `xhci_handle_command_timeout`, `xhci_handle_stopped_cmd_ring`,
  `handle_cmd_completion`, `queue_command` and `xhci_handshake` matches
  between HEAD and bbb013bc73bd3~1.
- [Phase 4] `b4 dig -a` shows v1 at 20260824095944.1c8335fa and v2 02/11
  at 20261009151624.618967-3.
- [Phase 4] Read the original thread: Michal's ping, and Mathias's
  "added … for-usb-next".
- [Phase 4] Read the bug report thread: two hard-LOCKUP traces, one on
  the holder side (`xhci_handshake` in kworker) and one on the waiter
  side (`xhci_irq` spinning in hard IRQ).
- [Phase 4] Read the sashiko-bot review and Michal's reply: the
  remaining atomic busy-wait is acknowledged and is not a regression.
- [Phase 4] `~/stable-queue` grep: the commit is not queued anywhere.
- [Phase 5] Checked `xhci_ring_cmd_db()`: it refuses unless
  `CMD_RING_STATE_RUNNING`.
- [Phase 5] Checked `queue_command()`: it only appends while `cmd_list`
  is non-empty.
- [Phase 5] Checked `xhci_hc_died()`: it returns early if DYING.
- [Phase 5] Checked `handle_cmd_completion()`: it calls `complete_all`
  on RING_STOPPED.
- [Phase 6] `git apply --check` of the upstream patch on v7.3.6
  succeeds.
- UNVERIFIED: no local compile test. The context is byte-identical to
  upstream, so the result should match mainline builds.
- UNVERIFIED: the `lei` lore search timed out, so stable-list coverage
  is incomplete. The partial results showed no prior stable request or
  rejection.

**YES**

 drivers/usb/host/xhci-ring.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 43afaf0eaef9c..8f390984b1f49 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -495,7 +495,7 @@ static int xhci_abort_cmd_ring(struct xhci_hcd *xhci, unsigned long flags)
 	struct xhci_segment *new_seg	= xhci->cmd_ring->deq_seg;
 	union xhci_trb *new_deq		= xhci->cmd_ring->dequeue;
 	u64 crcr;
-	int ret;
+	int ret, completed;
 
 	xhci_dbg(xhci, "Abort command ring\n");
 
@@ -522,25 +522,27 @@ static int xhci_abort_cmd_ring(struct xhci_hcd *xhci, unsigned long flags)
 	 * In the future we should distinguish between -ENODEV and -ETIMEDOUT
 	 * and try to recover a -ETIMEDOUT with a host controller reset.
 	 */
+	spin_unlock_irqrestore(&xhci->lock, flags);
 	ret = xhci_handshake(&xhci->op_regs->cmd_ring,
 			CMD_RING_RUNNING, 0, 5 * 1000 * 1000);
-	if (ret < 0) {
-		xhci_err(xhci, "Abort failed to stop command ring: %d\n", ret);
-		xhci_halt(xhci);
-		xhci_hc_died(xhci);
-		return ret;
-	}
 	/*
 	 * Writing the CMD_RING_ABORT bit should cause a cmd completion event,
 	 * however on some host hw the CMD_RING_RUNNING bit is correctly cleared
 	 * but the completion event in never sent. Wait 2 secs (arbitrary
 	 * number) to handle those cases after negation of CMD_RING_RUNNING.
 	 */
-	spin_unlock_irqrestore(&xhci->lock, flags);
-	ret = wait_for_completion_timeout(&xhci->cmd_ring_stop_completion,
+	if (ret >= 0)
+		completed = wait_for_completion_timeout(&xhci->cmd_ring_stop_completion,
 					  msecs_to_jiffies(2000));
 	spin_lock_irqsave(&xhci->lock, flags);
-	if (!ret) {
+
+	if (ret < 0) {
+		xhci_err(xhci, "Abort failed to stop command ring: %d\n", ret);
+		xhci_halt(xhci);
+		xhci_hc_died(xhci);
+		return ret;
+	}
+	if (!completed) {
 		xhci_dbg(xhci, "No stop event for abort, ring start fail?\n");
 		xhci_cleanup_command_queue(xhci);
 	} else {
-- 
2.53.0

