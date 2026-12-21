Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873484;
	b=wQ8HUFN6OD4mfS0rI3tjaxoY5WjwqDNUELjkUoPncVEEoNobEpH2Bqf7uph+TPtL/sWi
	 zOs1dsKdcqWf78PLB1ZaTGETh6rWYXiorAu3OK/z/Dt4vPMHBLXCF6qFz9VsXR8OOSg2y
	 pw1WUa+nl+hxaEGZ0bGWFp8IP/Yi+M2u7yURTBoz2wH5GC2c3AonN6i3+uJCxGPxCWVCZ
	 UUwyWehNtnYH4i2QZqeFvmV2eGlhrWFdSWOoVXYUExzgYBUpeu4L1tv2Mnye7DnuvzmVy
	 wBsfUVbbsdUscaJBaC5R0w4HG7s2gTP/Gm8sc/TcBM/3Qd10byMZJmJVd0YFe+U+9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=nubeu/TSS2C8uVXlit8Fc2dg6QEKCmtZaxVhYuP70mY=;
	b=ftt7yE+HcqWRWvRz9PfSLc+RhxRFuLOeQIgcjq1dwUjqqz/en4qWd61c1nQaEbG+JiM7
	 RtdMkvmVJcbz2mnwf6NJZlDt5Wr8UCgtW+K12QrPm2o6Qxsx9+0XiAICXwGY4Sh/T8LI6
	 lGeSLCxGhZ7JNEzPhxNwpzWHawJ1IcLBE5ZOOZ1okav+EZN13fhgKDHHGu1NuHt2WlKhZ
	 H3xeJhm/juNAkI+kZ88D9JkOpFeWirz9JhMImC1jNrnTKzVF0+yVdYWVcceGnR9u4IOoC
	 WL6K/WNeU1L2P7yep/kEQjXjwHLz1LydILhmsdm6NINSmkDyfMg3uII3PGRxYqNY5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVz4njVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B433560726F5;
	Mon, 21 Dec 2026 17:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVz4njVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E391F000D9;
	Mon, 21 Dec 2026 17:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873484;
	bh=nubeu/TSS2C8uVXlit8Fc2dg6QEKCmtZaxVhYuP70mY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bVz4njVg0TAY3sjuZLBDt8tqy/lqt6O+qWKeNSpKD7X9qBlDovGDdnJLMNkZI9CxY
	 LPewBR66ZOsD7mWZqk9V2eIkMSNYy3meJvGr6Dazuq17rhe2XH/bOya9zSFki3svCR
	 kBwMgGANNcniQs4KjMGy56REvAsCbUkOuMiAclKCZhgIcOTLUrDEYXMOazlRAOryQ2
	 O0zY8FGWxPEsJXGykN5PzUiLb0hCbtv2mgj856esFb7tWrTyj31TkG7hJDT5TKMTE/
	 3J6J3kh1XXOwsQUrFMguyNo58B7zSUxmtNuY7rxBwT5RzzrUoGqsWf9mEzjTeRlz1X
	 FCdHogApxA/gA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: ZhaoJinming <zhaojinming@uniontech.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	matthias.bgg@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] Bluetooth: btmtksdio: fix deadlock in close and reset paths
Date: Mon, 21 Dec 2026 11:51:09 -0500
Message-ID: <20261221171316.1184659-154-sashal@kernel.org>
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

From: ZhaoJinming <zhaojinming@uniontech.com>

[ Upstream commit 533d6d13d60509a260d86b7b1808bed19bec637b ]

btmtksdio_close() and btmtksdio_reset() call cancel_work_sync() on
bdev->txrx_work while holding the sdio host lock, which is also acquired
by btmtksdio_txrx_work().  If txrx_work is queued when close/reset runs,
a worker thread may start it after the host lock is taken and block in
sdio_claim_host(), while cancel_work_sync() waits for the work to
finish.  The host lock is only released after cancel_work_sync()
returns, so both sides wait forever, deadlocking close/reset.

Fix this by releasing the sdio host lock before calling
cancel_work_sync(), then re-acquiring it afterwards.

In btmtksdio_close() the interrupt is already disabled by
sdio_release_irq(), which also unregisters the IRQ handler, so no new
work can be scheduled and cancel_work_sync() fully quiesces txrx_work.

btmtksdio_reset() must additionally unregister the IRQ handler before
dropping the host lock: btmtksdio_txrx_work() unconditionally re-enables
the device interrupt (C_INT_EN_SET) when the handler is still registered,
so an in-flight worker would re-enable interrupts and be rescheduled
while the device is being reset, defeating the cancellation.  The IRQ is
re-claimed by btmtksdio_open() when the HCI device is re-opened after
the reset.

This mirrors the pattern already used by btmtksdio_flush(), which
cancels the work without holding the host lock.

Signed-off-by: ZhaoJinming <zhaojinming@uniontech.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Backport analysis: "Bluetooth: btmtksdio: fix deadlock in close and
reset paths"

The upstream commit is 533d6d13d6050 (in mainline, first seen in
next-20261015). The local tree is **v7.3.6**.

### Phase 1: Commit message forensics
- **1.1** Subsystem is `Bluetooth: btmtksdio:`. The verb is "fix". It
  claims to fix an ABBA-style deadlock between `cancel_work_sync()` and
  `sdio_claim_host()` in close and reset.
- **1.2** Tags:
  - Signed-off-by from ZhaoJinming (author) and Luiz Augusto von Dentz
    (Bluetooth maintainer, who applied it).
  - No Fixes:, Reported-by:, Tested-by: or Reviewed-by:. No Link:
    either, though lore has the thread.
- **1.3** The bug: close and reset take the SDIO host, then
  `cancel_work_sync(&txrx_work)`. `txrx_work` also calls
  `sdio_claim_host()`. If the worker has started and is waiting for the
  host, `cancel_work_sync()` waits for the worker, and the worker waits
  for a host that is only released after `cancel_work_sync()` returns.
  Both block forever. The reset variant also has to drop the IRQ
  handler, because the worker re-enables `C_INT_EN_SET` while the
  handler is registered.
- **1.4** This is an explicit deadlock fix, not a hidden one.

Record: Bluetooth / btmtksdio, "fix". The symptom is a permanent hang in
HCI close (hciconfig down, rfkill, suspend, rmmod) or in the command-
timeout reset path.

### Phase 2: Diff analysis
- **2.1** One file, `drivers/bluetooth/btmtksdio.c`, +22/−0. It touches
  `btmtksdio_close()` and `btmtksdio_reset()` and is a surgical single-
  file change.
- **2.2**
  - In close, `sdio_release_host()` is added before `cancel_work_sync()`
    and `sdio_claim_host()` after it. The IRQ has already been released
    at that point.
  - In reset, the patch adds `sdio_release_irq()` and then
    `sdio_release_host()` before `cancel_work_sync()`, and
    `sdio_claim_host()` after it.
- **2.3** Category: deadlock / lock ordering. The work item waits on the
  host lock while the lock holder waits on the work item.
- **2.4** The fix is obviously correct.
  - It copies `btmtksdio_flush()`, which already calls
    `cancel_work_sync()` without holding the host.
  - The extra `sdio_release_irq()` in reset is safe when close later
    runs it again. I checked `drivers/mmc/core/sdio_irq.c:342`: the
    handler teardown is guarded by `if (func->irq_handler)`, so the
    second call only rewrites the IENx register.
  - `sdio_card_irq_put()` has `WARN_ON(!host->claimed)`. The patch calls
    `sdio_release_irq()` while still holding the host, so that is
    satisfied.
  - After the reset, `hci_reset_dev()` injects a hardware error event.
    That runs `hci_error_reset()`, which calls `hci_dev_do_close()` and
    then `hci_dev_do_open()`, and `btmtksdio_open()` calls
    `sdio_claim_irq()` again. So the IRQ is restored.
  - Regression risk is low. Between the reset and the reopen there is a
    short window with no RX interrupt, but the device is being reset at
    that point anyway.

### Phase 3: Git history
- **3.1** Blame:
  - `cancel_work_sync()` in close comes from 26270bc189ea4 ("move
    interrupt service to work"), which landed in the 5.17 merge window.
  - `cancel_work_sync()` in reset comes from 8fafe702253d50 (2022),
    which landed in the 5.19 merge window.
  - Both are in this tree, so the bug has been there for years.
- **3.2** There is no Fixes: tag. By blame, the bug's origin is
  26270bc189ea4 for close and 8fafe702253d50 for reset, and both are
  present.
- **3.3** Recent file history in this tree already includes several
  neighbouring btmtksdio fixes:
  - a257407e2bbbb, infinite loop in `txrx_work`
  - b0c0b37940115
  - 155e3003d1e61
  - fa0ad2d277c7a
  - 8879e3e0a84a8
  - 7b60ee5f46f2e
  - 5ded5ed32847c and bdcbed92b7b37, the backports of 8c947cd1c27d6 and
    a2bb734c36876, which come after 533d6d13 in mainline

  The patch is standalone, not part of a series.
- **3.4** The author sends occasional fixes to many subsystems
  (hci_serdev UAF, virtio_bt, stmmac and others). They are not the
  maintainer, but the maintainer applied it.
- **3.5** No dependencies. It uses only existing SDIO APIs.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` found two versions:
  - v1, 2026-08-06. Luiz replied that "Sashiko found a problem". v1 only
    dropped the host lock in reset.
  - v2, 2026-08-10. It adds `sdio_release_irq()` in reset so an in-
    flight worker cannot re-enable interrupts. The applied commit is v2,
    and patchwork-bot confirmed it was applied to bluetooth-next
    (fca8fe614904).
- **4.2** Recipients were Marcel Holtmann, Luiz von Dentz, linux-
  bluetooth, the MediaTek maintainers, linux-mediatek, linux-arm-kernel
  and LKML.
- **4.3** There is no external bug report. The fix comes from code
  analysis.
- **4.4** Standalone single patch. The v2 CI run passed checkpatch, the
  32- and 64-bit builds, sparse and the incremental build.
- **4.5** The lore search for stable discussion timed out, so this is
  UNVERIFIED.

### Phase 5: Semantic analysis
- **5.1** Affected functions: `btmtksdio_close()` and
  `btmtksdio_reset()`.
- **5.2** Callers:
  - `close` is called from `hci_dev_close_sync()`
    (`net/bluetooth/hci_sync.c:5734`) and from `btmtksdio_remove()`.
  - `reset` is called from `hci_cmd_timeout()` (`hci_core.c:1441`, a
    delayed work on `hdev->workqueue`) and from the root-only sysfs
    `reset_store` (`hci_sysfs.c:114`).
- **5.3** `txrx_work` runs on system_wq via `schedule_work()`. It does
  `pm_runtime_get_sync()` and then `sdio_claim_host()`. `mmc_claim_host`
  is only re-entrant for the task that already holds it, so a worker
  thread blocks.
- **5.4** The race is reachable.
  - `hci_dev_close_sync()` calls `->flush` (which cancels the work) and
    only later calls `->close`. In between, the device IRQ is still
    registered and can schedule `txrx_work` again.
  - In reset, a command timeout is exactly when a late device interrupt
    tends to arrive and schedule the work.
  - A deadlock hangs the cmd_timeout worker and the system_wq worker.
    Any later close then hangs on
    `cancel_delayed_work_sync(&hdev->cmd_timer)`.
- **5.5** `btmtksdio_flush()` already uses the correct pattern.

### Phase 6: Local tree
- **6.1** The local code is identical to the patch's preimage (I read
  lines 767–792 and 1300–1351).
- **6.2** `git apply --check` of 533d6d13 succeeds. Hunk 2 applies at an
  offset of −3 lines.
- **6.3** No earlier or alternative fix for this is present.

### Phase 7: Subsystem
- **7.1** Bluetooth driver for MediaTek SDIO parts (MT7663, MT7668,
  MT7921, MT7902). These are used in Chromebooks and ARM boards.
  Criticality is PERIPHERAL to IMPORTANT.
- **7.2** The driver is actively maintained, with many recent fixes
  already taken into 7.3.y.

### Phase 8: Impact and risk
- **8.1** Driver-specific: users of MediaTek SDIO Bluetooth.
- **8.2** Triggers are close or power-off racing with RX/TX activity,
  and the command-timeout reset path on MT7921 with a reset GPIO. The
  race window is real. Unprivileged users cannot trigger it directly.
- **8.3** Failure mode is a permanent deadlock with hung tasks;
  Bluetooth becomes unusable, and suspend/shutdown/rmmod may hang.
  Severity HIGH to CRITICAL.
- **8.4** Benefit is medium-high and risk is low (22 lines, mirrors an
  existing pattern, reviewed through two versions, maintainer-applied).

### Phase 9: Synthesis
- **For:** real deadlock, verified by reading the code; the bug is years
  old and present in this tree; the fix is small and copies an existing
  pattern; the v1 issue was fixed in v2 and the maintainer applied it;
  applies cleanly here; sibling btmtksdio fixes are already in 7.3.y.
- **Against:** no reproducer or user report; driver-specific.
- **Unresolved:** whether there was any stable-list discussion, because
  the lore search timed out.

Stable rules checklist:
1. Obviously correct: PASS.
2. Fixes a real bug: PASS (deadlock).
3. Important issue: PASS (hang).
4. Small and contained: PASS (+22 lines, one file).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS (clean apply with a −3 line offset).

No exception category applies; it is a plain bug fix.

### Verification
- [Phase 1] Read the full message of 533d6d13d6050 with `git show`. Only
  SoB tags; maintainer Luiz von Dentz applied it.
- [Phase 2] Diff is +22/−0 in `btmtksdio_close()` and
  `btmtksdio_reset()`. `drivers/mmc/core/sdio_irq.c:342-373` confirms a
  second `sdio_release_irq()` is safe and that `sdio_card_irq_put()`
  requires the host to be claimed.
- [Phase 3] `git blame`: close's `cancel_work_sync()` comes from
  26270bc189ea4 (5.17 merge window), reset's from 8fafe702253d50 (5.19
  merge window); both are in v7.3.6.
- [Phase 3] `git log 533d6d13..origin/master --grep=533d6d13` found no
  follow-up fixes.
- [Phase 3] The local file history shows the later mainline commits
  8c947cd1c27d6 and a2bb734c36876 already backported, as 5ded5ed32847c
  and bdcbed92b7b37.
- [Phase 4] `b4 dig -a` found v1 (2026-08-06) and v2 (2026-08-10).
- [Phase 4] The thread mbox shows Luiz pointing to a Sashiko finding on
  v1, a CI pass on v2, and patchwork-bot confirming v2 was applied to
  bluetooth-next.
- [Phase 5] Confirmed `hdev->reset` is called from `hci_cmd_timeout`
  (`hci_core.c:1441`) and sysfs (`hci_sysfs.c:114`), and that `->flush`
  runs before `->close` in `hci_sync.c`.
- [Phase 5] Confirmed `__hci_reset_dev` injects a hardware error event,
  which queues `error_reset` and leads to close followed by open, so the
  IRQ is claimed again.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds,
  with hunk 2 at offset −3.
- UNVERIFIED: whether stable@ discussed this fix (the lei query timed
  out).
- UNVERIFIED: whether anyone has actually hit the deadlock. The fix is
  based on code analysis and no reporter is listed.

The commit fixes a real deadlock in this tree's close and reset paths
with a small change that follows an existing pattern, was reviewed
through two versions, and applies cleanly here.

**YES**

 drivers/bluetooth/btmtksdio.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index ba907845d8257..4d996d18652c0 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -779,8 +779,16 @@ static int btmtksdio_close(struct hci_dev *hdev)
 
 	sdio_release_irq(bdev->func);
 
+	/* No new work can be scheduled after sdio_release_irq(), so cancel the
+	 * work outside the sdio host lock. btmtksdio_txrx_work() also claims
+	 * the host, so canceling it while holding the lock would deadlock.
+	 */
+	sdio_release_host(bdev->func);
+
 	cancel_work_sync(&bdev->txrx_work);
 
+	sdio_claim_host(bdev->func);
+
 	btmtksdio_fw_pmctrl(bdev);
 
 	clear_bit(BTMTKSDIO_FUNC_ENABLED, &bdev->tx_state);
@@ -1321,8 +1329,22 @@ static void btmtksdio_reset(struct hci_dev *hdev)
 
 	sdio_writel(bdev->func, C_INT_EN_CLR, MTK_REG_CHLPCR, NULL);
 	skb_queue_purge(&bdev->txq);
+
+	/* Unregister the IRQ before releasing the host lock so that a
+	 * concurrently running btmtksdio_txrx_work() cannot re-enable the
+	 * device interrupt (C_INT_EN_SET) and be rescheduled while the device
+	 * is being reset. btmtksdio_txrx_work() also claims the host, so the
+	 * work must be cancelled outside the sdio host lock to avoid a
+	 * deadlock. The IRQ is re-claimed by btmtksdio_open() when the HCI
+	 * device is re-opened after the reset.
+	 */
+	sdio_release_irq(bdev->func);
+	sdio_release_host(bdev->func);
+
 	cancel_work_sync(&bdev->txrx_work);
 
+	sdio_claim_host(bdev->func);
+
 	gpiod_set_value_cansleep(bdev->reset, 1);
 	msleep(100);
 	gpiod_set_value_cansleep(bdev->reset, 0);
-- 
2.53.0

