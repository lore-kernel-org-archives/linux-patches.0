Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874310;
	b=sNC3jDLKqhgqtFxWcIlFqyrGp2fvHtfT2g7wNsmZqIr/0C3PHVEZi5+dLM4DTFkSsi3f
	 AmNH7/g+rcTurNCCgXCHRyR1kxEMhRPN3d9pZOaCMoMaI4ICkAoYfj3LTJRvqZr8nKVRr
	 GursFC4aXuZVm+sTMhtLaZIGmPUZgg5J5NEf9z28p68Jfw2f9T0ZCwGpMawvOIL/eMNY1
	 kGodDIu3ZMs+z22XE23S+e8UgUWcasGgG/FmiDt57cKE5Gh7MzNcVGZIUv4ZoWzEh4XMA
	 rwRG3RrZ0ytqcVCHmZZ5rT6QRSAL28W1FLzne8hjwYMXHMfgwbLgVSsFtCorfQAYXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=XqZm1rurjw6V3l0wNJA48HvoLgsxCK7v44dTlZTY9pM=;
	b=CqpA03qPqwpf5UdS2vGndoLhsbuPCWXFEx/DLoxEY5YVwgYKHWi04nhT9UDh5HFp8Ifv
	 DopbBudHl7RJaq8QlSHkjx90Wj2ro7ZNit89gm+3v53HvndVvbTR+56Dy1DA+dLht87xT
	 Zjr643opLmNVBda+dexedOLZdjPNkW4xP0GPqSLFKMGcJyoisxgsTv+Lm819KdGxtjE7y
	 kj1LiSlv7baFb463CZPzB9xV1cpVSlAVzCY+VtjhNzewHk3pkFjJWmQUyikX3arRrj5G4
	 GrizOyO1Ojuy5ldUIIOE51jJcll7amwUbTItmfsQAeZU61dryUeK7VVdEFuRCpRUzRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbhFkaiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC8A606E116;
	Mon, 21 Dec 2026 17:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbhFkaiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADCC1F000D9;
	Mon, 21 Dec 2026 17:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874309;
	bh=XqZm1rurjw6V3l0wNJA48HvoLgsxCK7v44dTlZTY9pM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QbhFkaiWyuyCEtOCrIohQ6zXREez5tEW7XKfOCU9O9OeCVqMKSiuiFBRolTgNcwLg
	 MMifzpdX4r+1I/bwcQ7tSpZoVmbeGweJ6TD/Xo1ulRfbEvjbzWs+kzpt3mRwqUNv7q
	 7EBfH9AOcCQFZQichCfwiQi5iLCbPC8glffLGHSg56Z10hB1wZ3lwMYh2ncNI+bWqY
	 PonyvDgyqDuwDMOshCDksOxWLhWRiyJk7Q08QPmpjOVxTAKHz8BHOxV5xiEx5Jw0sW
	 qkcMHZZ0LgnSIyfn3+4LdRN02GW1uEaYghRXdoc4ZujX/MZ+F2WXxg8K0sm1WNAGQz
	 WutqlB+9ct+Fg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nigel Kirkland <nkirkland2304@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	james.smart@broadcom.com,
	dick.kennedy@broadcom.com,
	jejb@linux.ibm.com,
	martin.petersen@oracle.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] scsi: lpfc: Check fc4_xpt_flags before decrementing ndlp kref on FDISC error
Date: Mon, 21 Dec 2026 11:58:28 -0500
Message-ID: <20261221171316.1184659-593-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Nigel Kirkland <nkirkland2304@gmail.com>

[ Upstream commit 57b0a51937ef4a94cb6c86d42136d122be841694 ]

The current initial kref count drop logic for an ndlp that fails FDISC
assumes that the ndlp has never registered with transport layer and thus
the lpfc_dev_loss_tmo_callbk never called.  However, a failed FDISC can
occur after a successful transport layer registration too.  So,
lpfc_dev_loss_tmo_callbk can occur and there is a potential
use-after-free on the ndlp.

Check ndlp->fc4_xpt_flags if previously registered with an upper layer
transport and check ndlp->nlp_flags if there is a LPFC_EVT_DEV_LOSS work
pending.  If not previously registered nor LPFC_EVT_DEV_LOSS work pending,
then set the NLP_DROPPED flag as before and decrement the initial kref on
FDISC error.  However, if ndlp has been previously registered, then let the
pre-existing logic for each transport's respective dev_loss_tmo_callbk
perform the initial kref decrement.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
Link: https://patch.msgid.link/20261013001648.62289-5-nkirkland2304@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# scsi: lpfc: Check fc4_xpt_flags before decrementing ndlp kref on FDISC
error

The local tree is v7.3.6. Upstream commit: 57b0a51937ef4, patch 4/8 of
the "lpfc: Update lpfc to revision 15.0.0.1" v6 series, currently in
linux-next.

## Phase 1: Commit message forensics

**Step 1.1, subject**
- Record: Subsystem is `scsi: lpfc:`. The verb is "Check" (a missing
  check is being added). The claimed intent is to stop the FDISC failure
  path from dropping the ndlp's initial kref when the transport's
  dev_loss callback will drop it.

**Step 1.2, tags**
- Record: Signed-off-by Nigel Kirkland (author) and Martin K. Petersen
  (SCSI maintainer). There is a Link: to patch.msgid.link
  20261013001648.62289-5.
- Record: There is no Fixes:, no Reported-by:, no Tested-by: and no Cc:
  stable.

**Step 1.3, body**
- Record: The current code assumes an ndlp that fails FDISC was never
  registered with the FC transport. That is wrong: FDISC can fail after
  a successful registration earlier on.
- Record: In that case `lpfc_dev_loss_tmo_callbk` can still run after
  the initial ref has been dropped. The failure mode is a use-after-free
  of the ndlp.
- Record: No kernel versions are named.

**Step 1.4, hidden fix?**
- Record: Not hidden. The message names the use-after-free directly.

## Phase 2: Diff analysis

**Step 2.1, inventory**
- Record: One file, `drivers/scsi/lpfc/lpfc_els.c`, +21/-5, all in
  `lpfc_cmpl_els_fdisc()`. This is a surgical fix to a single function.

**Step 2.2, flow change**
- Record: Before the change, on final FDISC failure the code ran
  `test_and_set_bit(NLP_DROPPED)` and then `lpfc_nlp_put()`
  unconditionally.
- Record: After the change, it takes `ndlp->lock` and drops the ref only
  when all three hold:
  - neither `SCSI_XPT_REGD` nor `NVME_XPT_REGD` is set;
  - `NLP_IN_DEV_LOSS` is clear;
  - `NLP_DROPPED` was not already set.
- Record: Otherwise the drop is left to the dev_loss path. The 0126
  warning message also gains more fields; that part is log-only.

**Step 2.3, mechanism**
- Record: This is a refcount bug that leads to a use-after-free. I
  traced it in the local code:
  - `lpfc_register_remote_port()` stores `rdata->pnode =
    lpfc_nlp_get(ndlp)`. Fabric nodes pass `lpfc_valid_xpt_node()` via
    `NLP_FABRIC`, so they do register.
  - `lpfc_unregister_remote_port()` calls `fc_remote_port_delete()` and
    then `lpfc_nlp_put()` straight away. It leaves `SCSI_XPT_REGD` set
    and `rdata->pnode` pointing at the ndlp. The flag is only cleared
    later, in `lpfc_dev_loss_tmo_callbk()`.
  - If FDISC then fails, the current code drops the initial ref, and the
    ndlp can be freed once the ELS command ref is released.
  - When dev_loss_tmo fires, `lpfc_dev_loss_tmo_callbk()` dereferences
    `rdata->pnode`, which now points at freed memory.
- Record: With the fix, `SCSI_XPT_REGD` still being set (or
  `NLP_IN_DEV_LOSS` being set) defers the drop.
  `lpfc_dev_loss_tmo_handler()`'s Fabric branch then drops it under the
  same `NLP_DROPPED` guard.

**Step 2.4, quality**
- Record: The fix is small and leans on existing state flags and an
  existing lock. `ndlp->lock` is already taken around `fc4_xpt_flags` in
  the dev_loss callback, and the new code calls `lpfc_nlp_put()` after
  unlocking.
- Record: The worst case is a leak rather than a crash: if no dev_loss
  callback ever arrived, the ndlp would linger until vport teardown.
  That was the behaviour before b5bf6d681fce69.

## Phase 3: Git history

**Step 3.1, blame**
- Record: The unconditional drop came from b5bf6d681fce69, "scsi: lpfc:
  Decrement ndlp kref after FDISC retries exhausted" (Justin Tee, Sep
  2025, merged for v6.18). It is present in v7.3.6.

**Step 3.2, Fixes target**
- Record: There is no Fixes: tag. The effective culprit is
  b5bf6d681fce69, an ancestor of HEAD, so this is a regression fix for a
  regression that exists in this tree.

**Step 3.3, file history**
- Record: The commit is part of an 8-patch series. Patches 1 to 3
  (aef36d2e16f49, 86866706d0a9b, e7e065ec672af) touch `lpfc_ct.c`,
  `lpfc_nportdisc.c` and `lpfc_sli.c`. None of them touches this hunk.

**Step 3.4, author**
- Record: Nigel Kirkland posted the lpfc 15.0.0.1 update series, the
  vendor driver update that normally comes from the Broadcom lpfc team.
  Martin Petersen applied it.

**Step 3.5, dependencies**
- Record: None. `lpfc_els.c` is identical between upstream
  57b0a51937ef4~1 and v7.3.6, and `git apply --check` succeeds. It
  stands alone.

## Phase 4: Mailing list

**Step 4.1, the thread**
- Record: The series went through v5 (Sep 28) and then v6 (Oct 12); the
  committed version is v6.
- Record: On v5, the Sashiko bot flagged a lockless check-then-use race
  between this check and the dev_loss callback. v6 fixed it by adding
  `ndlp->lock`, and Sashiko raised nothing on patch 4 in v6.
- Record: In the cover-letter reply the author says the series "contains
  important fixes that address real world crashes" and has had "many
  months of extensive testing". No NAKs.

**Step 4.2, reviewers**
- Record: The SCSI maintainer (mkp) applied it to 7.4/scsi-queue.

**Step 4.3, bug report**
- Record: None is linked.

**Step 4.4, series**
- Record: The other patches are separate fixes. Patch 8 is only the
  version bump. No prerequisite.

**Step 4.5, stable list**
- Record: A lei search found no stable-specific discussion of this
  commit. The only hits were release announcements.

## Phase 5: Semantic analysis

**Step 5.1, functions**
- Record: Only `lpfc_cmpl_els_fdisc()` is modified.

**Step 5.2, callers**
- Record: It is the ELS completion handler for FDISC on NPIV vports and
  runs from the completion path.

**Step 5.3, callees**
- Record: `lpfc_nlp_put()` and the flag tests.

**Step 5.4, reachability**
- Record: The path runs when the FDISC for an NPIV vport fails after the
  vport's Fabric node has been registered with the FC transport and then
  unregistered. That happens on fabric or link disruption followed by
  FDISC rejection or retry exhaustion. It is driven by the fabric, not
  by unprivileged userspace.

**Step 5.5, similar patterns**
- Record: `lpfc_dev_loss_tmo_callbk()` already guards its initial-ref
  drop with `fc4_xpt_flags` (the NVME check) plus `NLP_DROPPED`. The fix
  brings the FDISC path in line with that.

## Phase 6: Local tree

**Step 6.1**
- Record: The buggy code is present at
  `drivers/scsi/lpfc/lpfc_els.c:11433-11435`.

**Step 6.2**
- Record: The patch applies cleanly; the file is byte-identical to the
  upstream parent.

**Step 6.3**
- Record: No alternative fix is present here. 07caedc6a3887 (FLOGI
  `NLP_DROPPED` reuse) is in the tree but deals with a different path.

## Phase 7: Subsystem

**Step 7.1**
- Record: The lpfc Emulex FC HBA driver. Its importance is high for
  enterprise and SAN users.

**Step 7.2**
- Record: The driver is actively maintained. Its kref handling has
  needed repeated fixes.

## Phase 8: Impact and risk

**Step 8.1, who is affected**
- Record: lpfc users running NPIV vports.

**Step 8.2, trigger**
- Record: FDISC failure after an earlier successful registration (fabric
  disruption, rejection). This is realistic in SAN operations. It is not
  triggerable from unprivileged userspace.

**Step 8.3, severity**
- Record: A use-after-free in the FC transport dev_loss callback, which
  means memory corruption or an oops. HIGH.

**Step 8.4, risk-benefit**
- Record: The benefit is high (it removes a UAF that b5bf6d681fce69
  introduced into this tree). The risk is low (one function, about 20
  lines, uses existing flags and lock). Favourable.

## Phase 9: Synthesis

**Step 9.1, evidence**
- For:
  - It fixes a UAF regression from b5bf6d681fce69, which is in v7.3.6.
  - The mechanism is confirmed in the local code.
  - The fix is small and local, and the v5 race finding was addressed in
    v6.
  - The vendor reports long soak testing.
  - The SCSI maintainer applied it, and it applies cleanly.
- Against:
  - No crash report or reproducer is cited.
  - The 0126 log message change is extra, though harmless.
- Unresolved:
  - I did not reproduce the exact sequence on hardware.
  - Whether every link-down path for a vport Fabric node runs
    `lpfc_nlp_unreg_node()` before FDISC was not traced exhaustively.

**Step 9.2, stable rules**
1. Obviously correct and tested: PASS. The logic is simple and the
   vendor reports soak testing.
2. Fixes a real bug: PASS. The UAF path is verified in the code.
3. Important issue: PASS. A UAF in a storage driver.
4. Small and contained: PASS. +21/-5 in one function.
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS. `git apply --check` succeeds.

**Step 9.3, exception category**
- Record: None applies.

**Step 9.4, decision**
- Record: Backport. This is a targeted fix for a use-after-free that a
  commit already in this tree introduced.

## Verification
- [Phase 1] `git describe HEAD` gives v7.3.6. The upstream commit was
  found as 57b0a51937ef4 in linux-next/master.
- [Phase 2] Read `lpfc_dev_loss_tmo_callbk()`,
  `lpfc_dev_loss_tmo_handler()` (Fabric branch),
  `lpfc_register_remote_port()`, `lpfc_unregister_remote_port()`,
  `lpfc_nlp_unreg_node()` and `lpfc_valid_xpt_node()` in
  `lpfc_hbadisc.c`. This confirms the transport-ref drop with
  `SCSI_XPT_REGD` left set and `rdata->pnode` still in place, and the
  deferred initial-ref drop in the dev_loss handler.
- [Phase 3] `git blame` puts lines 11433-11435 at b5bf6d681fce69. `git
  describe --contains` places it in the v6.18 merge window, and it is an
  ancestor of HEAD.
- [Phase 3] The sibling patches touch other files. `git diff
  57b0a51937ef4~1 HEAD -- lpfc/` shows no difference in `lpfc_els.c`.
- [Phase 4] `b4 dig -a` found v5 (2026-09-28) and v6 (2026-10-12). The
  v6 mbox has the cover letter, the author's replies to Sashiko and
  mkp's "Applied to 7.4/scsi-queue". The v5 mbox has the Sashiko lock-
  race comment on patch 04/10, which v6 fixed with `ndlp->lock`.
- [Phase 4] The lei stable search found no discussion of this commit.
- [Phase 6] `git apply --check` on the format-patch succeeded (rc=0).
- [Phase 6] Searched linux-next for follow-ups to 57b0a51937ef4: none.
- UNVERIFIED: the bug was not reproduced at runtime, and no real-world
  report of this specific UAF is cited.

**YES**

 drivers/scsi/lpfc/lpfc_els.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 176dccd4b6347..1285a8959d339 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -11412,6 +11412,7 @@ lpfc_cmpl_els_fdisc(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 	struct serv_parm *sp;
 	uint8_t fabric_param_changed;
 	u32 ulp_status, ulp_word4;
+	unsigned long flags;
 
 	ulp_status = get_job_ulpstatus(phba, rspiocb);
 	ulp_word4 = get_job_word4(phba, rspiocb);
@@ -11433,7 +11434,6 @@ lpfc_cmpl_els_fdisc(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 		ulp_status, ulp_word4, vport->fc_prevDID);
 
 	if (ulp_status) {
-
 		if (lpfc_fabric_login_reqd(phba, cmdiocb, rspiocb)) {
 			lpfc_retry_pport_discovery(phba);
 			goto out;
@@ -11444,12 +11444,28 @@ lpfc_cmpl_els_fdisc(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 			goto out;
 		/* Warn FDISC status */
 		lpfc_vlog_msg(vport, KERN_WARNING, LOG_ELS,
-			      "0126 FDISC cmpl status: x%x/x%x)\n",
-			      ulp_status, ulp_word4);
+			      "0126 FDISC cmpl status: (x%x/x%x) ndlp x%px "
+			      "Data: x%lx x%x x%x x%x x%x x%x x%x x%x x%x\n",
+			      ulp_status, ulp_word4, ndlp, ndlp->nlp_flag,
+			      ndlp->nlp_DID, ndlp->nlp_last_elscmd,
+			      ndlp->nlp_type, ndlp->nlp_rpi, ndlp->nlp_state,
+			      ndlp->nlp_prev_state, ndlp->fc4_xpt_flags,
+			      kref_read(&ndlp->kref));
 
-		/* drop initial reference */
-		if (!test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
+		/* If have not previously registered with transport layer and no
+		 * LPFC_EVT_DEV_LOSS work pending, then drop initial reference.
+		 * Otherwise, let the dev_loss_tmo_callbk drop the initial
+		 * reference.
+		 */
+		spin_lock_irqsave(&ndlp->lock, flags);
+		if (!(ndlp->fc4_xpt_flags & (SCSI_XPT_REGD | NVME_XPT_REGD)) &&
+		    !test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
+		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag)) {
+			spin_unlock_irqrestore(&ndlp->lock, flags);
 			lpfc_nlp_put(ndlp);
+		} else {
+			spin_unlock_irqrestore(&ndlp->lock, flags);
+		}
 
 		goto fdisc_failed;
 	}
-- 
2.53.0

