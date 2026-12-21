Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874220;
	b=UzMJyrccrEvArpHt22BMWtq+gxXAHybSRSGpWXT5vG85rg4WwLcJoKBsW7jbIEw6AJ2h
	 OBZy1a2fNSrDOKMtzRhcXD8IVeN8VUP2yEgZijBKH2xTtyZC7Ay+kZCw/9giDIh9PlTrr
	 r2G111N9PDJZyCF3Er0hbzn9rPfRSlsv8mu99yyJh83ORPLpY6fAi0Qbjvhkh8O+q4YKu
	 i57PSWdSJMscu9TdB2BqKfzPClFDhnTakV8Ay6IRArkhN0r0dcYcy6HJN3y8MwW49uw1i
	 TxxBLJXUaT22Bk3q762Ws/shYNIE05CX1KbU2lq7pQB0qhBza6tG5QmYUMKXpQqDWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wvOzbzuxXS6lkghhaYQDEasZY8RHuESVepk2zRV6s9o=;
	b=5FPnathALDqfKUbGLBRFpBSCz1I5CmRQYxaurKBoI1F/me5O2ajTtTTAVZRNIngFc4W/
	 U0E+Nz1xN74XTdAMInumn5lPEGiYiKtwUSIwkVAp3DQnKdd6odh1q5djMGXoL4eVHcZmU
	 Jk5uSnORBkVW5nqxc37sut8nwFQL2vBzIKPHZn4l1M7UCbYUOZcIkKh3nwiJNXLFdk3uI
	 S3l/IXL84SySamxMlc7+8aCVuk/s2Tgghg1+bokAbR17JqCQwHUcbMzpeMI7VoMYSsNqQ
	 pT2sq95MYCIw3piSmz+RUQrc/JuMzNDsRrWtCCEUzQmsZc25WfqKHobeDdXG8Mf+B1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsNxl1lh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2F06096F5E;
	Mon, 21 Dec 2026 17:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsNxl1lh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115571F000D9;
	Mon, 21 Dec 2026 17:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874220;
	bh=wvOzbzuxXS6lkghhaYQDEasZY8RHuESVepk2zRV6s9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PsNxl1lhyd58CCPoLy8Z6MfMXJ2TFR4QD5fW2hGVXcXtRuDGIBfKWRf42Kc2mur9X
	 Ay0BpZVpLsq4bWD7PTjReNkNAusL3sln58/QME5qNA0KVIOaFdoBOjBhwy1Oz7ZVKE
	 0+B6pLonLB02zwd2UXcdanBT8cm9puOBgErDbyPbQ5LzvwPw9lBW/B8v3lRtkt6WTC
	 wRTah+fh1Y1JP/W4ODQfv+OvfGC/oLlC3uRloz7fIRkC6RLoUGWfr7rbnqGKTQTXTw
	 SgUDK0nc+ISW4dtZA5a2kCAdv27vDLREfGQB2NPviOfTaj8/p9yWqum/gJgcJba0i+
	 11kUI5tQ6sJRw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nigel Kirkland <nkirkland2304@gmail.com>,
	"Ewan D. Milne" <emilne@redhat.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	james.smart@broadcom.com,
	dick.kennedy@broadcom.com,
	jejb@linux.ibm.com,
	martin.petersen@oracle.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] scsi: lpfc: Rework I/O flush ordering when unloading driver
Date: Mon, 21 Dec 2026 11:57:41 -0500
Message-ID: <20261221171316.1184659-546-sashal@kernel.org>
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

From: Nigel Kirkland <nkirkland2304@gmail.com>

[ Upstream commit 5750b941ac75ad03570923d0f17331b6d832c69e ]

The lpfc_els_abort() routine has a code path that cancels outstanding
I/Os on the ELS ring when attempted aborts fail.  The failed aborts are
queued to a drv_cmpl_list and then cancelled after the ELS
pring->txcmplq is fully traversed.  However if the abort failure returns
IOCB_ABORTING, then the driver should not have cancelled it.  Doing so
starts two threads working on the same iocb and ndlp, leading to
unintended race conditions.

Fix by capturing the IOCB_ABORTING return value in lpfc_els_abort() and
not adding it to the list of IOCBs for cancelling.  We should allow the
IOCB scheduled for abort to complete naturally.  This avoids
simultaneous threads acting on the same IOCB and ndlp objects.

The lpfc_free_iocb_list() is moved to execute after
lpfc_sli4_hba_unset() allowing the routine to flush I/O before freeing
it.  And, in lpfc_pci_remove_one_s4() a call to flush the phba->wq is
added.  This makes the unload logic consistent with offline handling
logic.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
Tested-by: Ewan D. Milne <emilne@redhat.com>
Link: https://patch.msgid.link/20261013001648.62289-6-nkirkland2304@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# scsi: lpfc: Rework I/O flush ordering when unloading driver: backport
review for the local 7.3.6 tree

The local tree is **v7.3.6**. Upstream this is 5750b941ac75a, which
landed in the 7.4 cycle as patch 5/8 of the "lpfc: Update lpfc to
revision 15.0.0.1" v6 series. None of the eight patches in that series
are in this tree yet.

## Phase 1: Commit message forensics

**Step 1.1.**
Record: subsystem `scsi: lpfc:`. The verb is "Rework", which is not fix
language. The intent is to stop the unload path from cancelling ELS I/Os
that already have an abort in flight, and to reorder the I/O-pool
teardown.

**Step 1.2.**
Record:
- Signed-off-by: Nigel Kirkland (author).
- Tested-by: Ewan D. Milne (Red Hat).
- Link: https://patch.msgid.link/20261013001648.62289-6-
  nkirkland2304@gmail.com
- Signed-off-by: Martin K. Petersen (SCSI maintainer).
- No Fixes:, no Reported-by:, no Cc: stable.

**Step 1.3.**
Record: During unload (`FC_UNLOADING`), `lpfc_els_abort()` cancels every
ELS iocb whose abort attempt failed. That includes iocbs where the
failure is `IOCB_ABORTING`, meaning an abort for them is already in
flight. Cancelling those means two threads act on the same iocb and
ndlp. The commit also does two more things:
- It moves `lpfc_free_iocb_list()` to after `lpfc_sli4_hba_unset()`,
  because unset issues aborts that need iocbs from that pool.
- It adds a `flush_workqueue(phba->wq)`, matching what the offline path
  already does.

The commit gives no stack trace. The cover letter says the series
"address[es] real world crashes".

**Step 1.4.**
Record: This is a hidden bug fix. It closes a double-handling race on
iocb/ndlp and fixes a broken teardown order.

## Phase 2: Diff analysis

**Step 2.1.**
Record: `lpfc_init.c` +14/-2 and `lpfc_nportdisc.c` +9/-2. Functions
touched: `lpfc_sli4_hba_unset`, `lpfc_pci_remove_one_s4`,
`lpfc_els_abort`. Two files in one driver, all on the unload path.
Surgical.

**Step 2.2.**
Record:
- **`lpfc_els_abort`:** Before, any nonzero `retval` during unload moved
  the iocb from `txcmplq` to `drv_cmpl_list` and cancelled it. After,
  the same happens except when `retval == IOCB_ABORTING`, in which case
  the iocb is left to complete naturally.
- **`lpfc_pci_remove_one_s4`:** Before, the order was `lpfc_io_free` →
  `lpfc_free_iocb_list` → `lpfc_sli4_hba_unset`. After, it is
  `lpfc_io_free` → `flush_workqueue(phba->wq)` → `lpfc_sli4_hba_unset`,
  and the latter now ends with `lpfc_free_iocb_list`.

**Step 2.3.**
Record: This is a race fix plus a teardown-order fix.

1. `lpfc_sli_issue_abort_iotag()` returns `IOCB_ABORTING` when `cmd_flag
   & LPFC_DRIVER_ABORTED` is set, or when the iocb is itself an
   ABORT/CLOSE_XRI WQE (lpfc_sli.c:12464-12468). In that case the
   hardware still owns the exchange.
   - Cancelling it runs `cmd_cmpl` and releases the iocbq. Release
     memsets the fields after `wqe`, but the iotag is preserved
     (lpfc_sli.c:1429).
   - When the real completion for that iotag arrives later,
     `lpfc_sli_iocbq_lookup()` (lpfc_sli.c:3650-3657) can match a reused
     iocbq and complete the wrong command.
   - The result is a double or wrong completion, with ndlp reference
     imbalance.
2. In this tree, `lpfc_free_iocb_list()` runs before
   `lpfc_sli4_hba_unset()`. That frees the whole iocb pool. Then
   `lpfc_sli_hba_iocb_abort()` → `lpfc_sli_abort_iocb_ring()` →
   `lpfc_sli_issue_abort_iotag()` → `__lpfc_sli_get_iocbq()` finds the
   pool empty and returns `IOCB_NORESOURCE`. So the unload-time aborts
   cannot be issued, and iocbs released after the free are leaked.

**Step 2.4.**
Record: The fix is small and readable.
- The `IOCB_ABORTING` exclusion restores the pre-6.10 behaviour for that
  subset: before bf81e9cd1767cb nothing was cancelled at all.
- `flush_workqueue(phba->wq)` is the same pattern used in
  `lpfc_offline_prep` (lpfc_init.c:3881) and `lpfc_stop_port`
  (lpfc_init.c:5105).
- `eq_delay_work` is already cancelled by `lpfc_stop_hba_timers`
  (lpfc_init.c:3318), so the flush has no self-requeue problem.
- `lpfc_sli4_hba_unset()` has exactly one caller,
  `lpfc_pci_remove_one_s4` (grep confirmed), so moving the free inside
  it cannot affect suspend or error paths.

The regression risk is low.

## Phase 3: Git history

**Step 3.1.**
Record: The unload-cancel path comes from bf81e9cd1767cb ("Clear
deferred RSCN processing flag when driver is unloading", v6.10).
`lpfc_free_iocb_list` before unset dates from 01649561a8b4b7 (v4.11) and
5e5b511d8bfaf7 (2019). Both are present in 7.3.6.

**Step 3.2.**
Record: There is no Fixes: tag. The implicit origin, bf81e9cd1767cb, is
in this tree.

**Step 3.3.**
Record: The other series patches are 1/8 aef36d2e16f49, 2/8
86866706d0a9b, 3/8 e7e065ec672af, 4/8 57b0a51937ef4, 6/8 75ae9d50b8430,
7/8 8dbdaf88f4b99 and 8/8 3aeac6a2c2efb (the version bump). This patch
is functionally standalone.

**Step 3.4.**
Record: Nigel Kirkland has 8 lpfc commits upstream. Series versions
v1–v3 were posted by Justin Tee, the lpfc maintainer, and Nigel
continued from v4.

**Step 3.5.**
Record: No prerequisites. `git apply --check` succeeds on 7.3.6. The
nportdisc hunks apply at a -5 line offset only because 2/8 is absent.

## Phase 4: Mailing list

**Step 4.1.**
Record: `b4 dig -a` shows v1 (2026-06-04) through v6 (2026-10-12). The
applied version is v6. Sashiko-bot raised three "High" items on v6 5/8:
- Lockless `list_del_init` on `txcmplq`.
- A `destroy_workqueue` use-after-free on freed `lpfc_queue`.
- `IOCB_ABORTING` iocbs stranded on `txcmplq` and leaked.

The author replied that these are pre-existing flaws and noted months of
testing. I checked each claim:
- The lockless `list_del_init` already exists in 7.3.6 at
  lpfc_nportdisc.c:269-271. The patch makes it happen less often.
- The `destroy_workqueue` ordering after `lpfc_sli4_queue_destroy`
  exists independently of this patch.
- The leak concern assumes the hardware never completes an abort that
  was already issued. When the PCI channel is offline,
  `lpfc_sli_abort_iocb_ring` cancels the whole `txcmplq`
  (lpfc_sli.c:4588-4593).
- The NVMe drain loop sashiko mentions walks the NVMe I/O rings, not the
  ELS ring.

Martin applied the series to 7.4/scsi-queue. Nobody NAKed it.

**Step 4.2.**
Record: The thread went to linux-scsi and Martin applied it. Ewan Milne
(Red Hat) tested it.

**Step 4.3.**
Record: No external bug report is linked.

**Step 4.4.**
Record: The other series fixes are separate candidates, not
dependencies.

**Step 4.5.**
Record: A lore subject search found no stable discussion. The other hits
were unrelated release mails.

## Phase 5: Semantic analysis

**Step 5.1.**
Record: The functions involved are `lpfc_els_abort`,
`lpfc_pci_remove_one_s4` and `lpfc_sli4_hba_unset`.

**Step 5.2.**
Record: `lpfc_pci_remove_one_s4` is called from `lpfc_pci_remove_one`
(lpfc_init.c:15366), which is the PCI `.remove` callback
(lpfc_init.c:15631). It runs on rmmod, unbind and hot-unplug.
`lpfc_els_abort` is reached from node cleanup through `lpfc_cleanup`,
and the cancel branch only runs while `FC_UNLOADING` is set.

**Step 5.3.**
Record: The relevant callees are `lpfc_sli_issue_abort_iotag`,
`lpfc_sli_cancel_iocbs`, `lpfc_sli_hba_iocb_abort` and
`__lpfc_sli_get_iocbq`.

**Step 5.4.**
Record: The path is root-triggered (driver unload or device removal) and
needs outstanding ELS traffic at that moment.

**Step 5.5.**
Record: The other `flush_workqueue(phba->wq)` sites confirm the offline
path already does this flush.

## Phase 6: Local tree

**Step 6.1.**
Record: All the buggy code is present in 7.3.6, matching the pre-image
exactly.

**Step 6.2.**
Record: Clean apply, verified with `git apply --check`.

**Step 6.3.**
Record: No other fix for this problem is in the tree.

## Phase 7: Subsystem

**Step 7.1.**
Record: lpfc is the Emulex/Broadcom FC HBA driver. It is an IMPORTANT
driver for enterprise and SAN users.

**Step 7.2.**
Record: The driver is actively developed by the vendor.

## Phase 8: Impact and risk

**Step 8.1.**
Record: Affects users of lpfc SLI4 HBAs.

**Step 8.2.**
Record: Triggered by driver unload or PCI remove while ELS I/O is
outstanding (for example during discovery, hot-remove or a firmware-
update reload). It is timing dependent and needs root.

**Step 8.3.**
Record: The failure mode is a double or wrong completion of an iocb,
which can cause ndlp refcount imbalance or use-after-free on the unload
path, plus unload-time aborts that can never be issued and leaked iocbs.
Severity is HIGH, though the exact crash is not shown in the commit.

**Step 8.4.**
Record: Benefit is moderate to high. Risk is low: 23 lines, unload path
only, and an ordering already used on the offline path.

## Phase 9: Synthesis

**Evidence for backporting**
- The race mechanism is real: cancelling iocbs that already have an
  abort in flight.
- The teardown order is demonstrably broken in this tree: the iocb pool
  is freed before the unset path tries to allocate abort iocbs from it.
- The patch is small and self-contained, and applies cleanly.
- It was tested by Red Hat, and the author reports months of soak
  testing.
- The bug has been present since v6.10, and the order problem since much
  earlier.

**Evidence against**
- No crash trace or Reported-by.
- It only matters at unload time.
- Sashiko's concerns remain open, but I verified they are pre-existing
  and not introduced by this patch.

**Unresolved:** I could not reproduce the crash itself.

**Step 9.2: stable rules checklist**

| Rule | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Tested-by: Ewan Milne; ordering
matches the offline path |
| Fixes a real bug | PASS | Verified both the `IOCB_ABORTING` cancel and
the free-before-unset problem in code |
| Important issue | PASS | Iocb/ndlp double-handling, which can lead to
use-after-free on unload |
| Small and contained | PASS | +23/-4, one driver |
| No new features or APIs | PASS | |
| Applies to the local tree | PASS | Clean `git apply --check` |

**Step 9.3.** No exception category applies.

## Verification
- [Phase 1] Read the full commit message of 5750b941ac75a. Tags: Tested-
  by Ewan Milne, Link, no Reported-by.
- [Phase 2] Read `lpfc_sli_issue_abort_iotag` (lpfc_sli.c:12447-12560).
  `IOCB_ABORTING` means an abort is already issued; `IOCB_NORESOURCE` is
  returned when the pool is empty.
- [Phase 2] Read `lpfc_sli_iocbq_lookup` (lpfc_sli.c:3638-3666) and the
  iocbq release, which memsets the fields from `wqe` onward and keeps
  the iotag (lpfc_sli.c:1429). This confirms the late-completion
  mismatch path.
- [Phase 2] Read `lpfc_free_iocb_list` (lpfc_init.c:8625). It frees only
  the free list, which confirms that later releases leak.
- [Phase 2] grep: `lpfc_sli4_hba_unset` has a single caller
  (lpfc_init.c:14954).
- [Phase 2] `eq_delay_work` is cancelled in `lpfc_stop_hba_timers`
  (lpfc_init.c:3318). Existing flushes are at lpfc_init.c:3881 and
  :5105.
- [Phase 3] git blame: the cancel path is from bf81e9cd1767cb (v6.10).
  The free/unset order is from 01649561a8b4b7 and 5e5b511d8bfaf7.
- [Phase 3] None of the 8 series commits are in HEAD (subject grep).
  There are no follow-up Fixes: to 5750b941ac75 in origin/master.
- [Phase 4] `b4 dig -a`: v1 through v6, and the applied version is v6. I
  read the thread with lei: sashiko's three concerns, the author's "pre-
  existing" reply, and Martin's apply notice.
- [Phase 4] lore subject search: no stable discussion.
- [Phase 5] `.remove = lpfc_pci_remove_one` → `lpfc_pci_remove_one_s4`
  (lpfc_init.c:15366, 15631).
- [Phase 6] `git describe`: v7.3.6. `git apply --check` is clean
  (nportdisc offset -5).
- UNVERIFIED: the actual crash frequency in the field; the commit
  contains no trace.

The fix is small, limited to the unload path, tested, applies cleanly,
and fixes a real race and a real teardown-order bug that both exist in
this tree.

**YES**

 drivers/scsi/lpfc/lpfc_init.c      | 16 ++++++++++++++--
 drivers/scsi/lpfc/lpfc_nportdisc.c | 11 +++++++++--
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
index 23355f12fbffa..8682f5a445d29 100644
--- a/drivers/scsi/lpfc/lpfc_init.c
+++ b/drivers/scsi/lpfc/lpfc_init.c
@@ -13514,6 +13514,9 @@ lpfc_sli4_hba_unset(struct lpfc_hba *phba)
 	/* Stop the SLI4 device port */
 	if (phba->pport)
 		phba->pport->work_port_events = 0;
+
+	/* All IO completed and queues released. Free the IOCBs. */
+	lpfc_free_iocb_list(phba);
 }
 
 /*
@@ -14948,11 +14951,20 @@ lpfc_pci_remove_one_s4(struct pci_dev *pdev)
 
 	/* Perform scsi free before driver resource_unset since scsi
 	 * buffers are released to their corresponding pools here.
+	 * lpfc_sli4_hba_unset() issues aborts via lpfc_sli_hba_iocb_abort(),
+	 * which allocates abort IOCBs from phba->lpfc_iocb_list; the pool
+	 * must still exist, so lpfc_free_iocb_list() runs only after unset.
 	 */
 	lpfc_io_free(phba);
-	lpfc_free_iocb_list(phba);
-	lpfc_sli4_hba_unset(phba);
 
+	/* Flush the PHBA WQ - there could be a race with ELS IOs while lpfc
+	 * is unloading.  This stops a race between completions, aborts and
+	 * resource recovery.
+	 */
+	if (phba->wq)
+		flush_workqueue(phba->wq);
+
+	lpfc_sli4_hba_unset(phba);
 	lpfc_unset_driver_resource_phase2(phba);
 	lpfc_sli4_driver_resource_unset(phba);
 
diff --git a/drivers/scsi/lpfc/lpfc_nportdisc.c b/drivers/scsi/lpfc/lpfc_nportdisc.c
index 3b8977356b98d..ffec352c8ab29 100644
--- a/drivers/scsi/lpfc/lpfc_nportdisc.c
+++ b/drivers/scsi/lpfc/lpfc_nportdisc.c
@@ -255,8 +255,9 @@ lpfc_els_abort(struct lpfc_hba *phba, struct lpfc_nodelist *ndlp)
 	spin_lock_irq(&phba->hbalock);
 	if (phba->sli_rev == LPFC_SLI_REV4)
 		spin_lock(&pring->ring_lock);
+
 	list_for_each_entry_safe(iocb, next_iocb, &pring->txcmplq, list) {
-	/* Add to abort_list on on NDLP match. */
+		/* Add to abort_list on NDLP match. */
 		if (lpfc_check_sli_ndlp(phba, pring, iocb, ndlp))
 			list_add_tail(&iocb->dlist, &abort_list);
 	}
@@ -271,7 +272,13 @@ lpfc_els_abort(struct lpfc_hba *phba, struct lpfc_nodelist *ndlp)
 		retval = lpfc_sli_issue_abort_iotag(phba, pring, iocb, NULL);
 		spin_unlock_irq(&phba->hbalock);
 
-		if (retval && test_bit(FC_UNLOADING, &phba->pport->load_flag)) {
+		/* An abort that fails here is just cancelled when the driver is
+		 * going offline.  However, if the abort failure is because the
+		 * IOCB is already getting aborted, don't cancel.  Just let it
+		 * complete.
+		 */
+		if (test_bit(FC_UNLOADING, &phba->pport->load_flag) &&
+		    retval && retval != IOCB_ABORTING) {
 			list_del_init(&iocb->list);
 			list_add_tail(&iocb->list, &drv_cmpl_list);
 		}
-- 
2.53.0

