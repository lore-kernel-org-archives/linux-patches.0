Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873461;
	b=jzbKxMOjZpPlO3baHgHV2QV5j8mmH1oCUyTpuUjPm+jC+UlvRVfDoVwF4ZbDoWxX4vjJ
	 DtN4U1q6lk9tsTQaDC3LYbg1z21rUobiBjnWMp7CNcoZL+z9NJ5nVRL8jNeWK+V7EmLUk
	 Z0v8IG+yNTd2wkKj5zfLekgVKrft0ETSRoTBq5ODON3C2aygh6dadOVRzoY00zdCvOMFf
	 nquc2BK0Svr9j9wXVcs2TDp71S3usM+ujbSIdD1GmbfDgLIEAQ/0uteMtjeO7AUIct2v4
	 UtI2FoqqrILrcWmWAACijQ8Dz/NS9/FMgE1NnYoGOaGIwk5I0/LRdUJdofgKqMG/giA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jroepwwjpm3uwEoZyIOzDno6mb3xETjfp7ZqYQk86jM=;
	b=YfuSy6jCwdGWbZ9WOimzs3igkM7d/dy4gbDVWgTlXApAMmY7JCE61kFqeuSo2TL2ZywF
	 4ry5YQb8SnpRKQols1p83q2n3Bin4TgPFefwWHS81CviZav8DvjDcwkP1XUEe6fYHEDTv
	 vT6IXDF81RGve2zT4dWy/mCEmhhP6LStFSIyhko0j0rhJm20dUfmIRLeUKhEMtiCOsXpF
	 YKBsYdyKJIWaGtuil/5rS+26+YDONWd0/GuH3Rp5HMC/tmEhj7RvPucNX0SOco3TpVa5i
	 EyyuQ5y9TbffSzB54nGKBwnL0abAUT5LWexvZc4Mm7WW5EVoQbkMPhDJ8iEIbJ5e21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eb0h/cz3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6A86081B98;
	Mon, 21 Dec 2026 17:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eb0h/cz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C34CF1F000DD;
	Mon, 21 Dec 2026 17:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873461;
	bh=jroepwwjpm3uwEoZyIOzDno6mb3xETjfp7ZqYQk86jM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eb0h/cz3RrxJknhhMJdN1D58kyKYJITlR6vFKca0luix8+0BghTnMlet0X+9/VQsD
	 XsM4LSd54RemLa41OLGAQEsX+8QoS2T8CmPSdgx6QFoVgWg1WXBqcsnFE4/En2gzha
	 rwCfmWOY16+HXCbvfv5T0ibPUpFAn3Xg41UsTV1uxytkU+/1QJSJ+nRZhBe613Rs0f
	 NXl2x67FP6gXlOC2uThmaG/k1gB9MR+Hn9hVE4AJB5PhSFk88pAgKnQF0PAQD/VpMb
	 bgU6QFhuEwsyOGj27pNHmVvylBx9KK9+Txu63MXt6v+iGvlp6w2DemXPQju9Cymjoh
	 QBoqbcTEo2Pbw==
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
Subject: [PATCH AUTOSEL 7.3-6.12] scsi: lpfc: Update correct ndlp refcnt when rejecting an unsolicited PLOGI
Date: Mon, 21 Dec 2026 11:50:56 -0500
Message-ID: <20261221171316.1184659-141-sashal@kernel.org>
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

[ Upstream commit 8dbdaf88f4b991cb5b0e178fa18deefcb1380207 ]

The domain controller FC_ID can change whenever a fabric switch with an
ISL link is replaced or the admin reconfigures the fabric switch with
active links. In such situations, reference count updates should be
applied to the correct nodelist structure.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
Link: https://patch.msgid.link/20261013001648.62289-8-nkirkland2304@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to v7.3.6 (verdict YES). It applies cleanly
and fixes a reference-count bug that has been in lpfc since v5.11. The
commit message is vague and has no crash trace, so this is a judgement
call, not a clear-cut case.

I couldn't delete my scratch files: a safety check blocked removing
`/tmp/lpfc-8dbdaf/` because it had become the session's working
directory. It holds `thread.mbox` and `stable.mbox`, and
`/tmp/lpfc-8dbdaf.patch` is also left. They are safe to delete.

## Phase 1: Commit message

- **1.1 Subject:** `scsi: lpfc:`, verb "Update correct", fixing which
  node the reference-count changes are applied to when an unsolicited
  PLOGI is rejected.
- **1.2 Tags:**
  - Author's Signed-off-by: Nigel Kirkland (Broadcom lpfc team).
  - Link: patch 7/8 of v6 of "lpfc: Update lpfc to revision 15.0.0.1".
  - Signed-off-by: Martin K. Petersen (SCSI maintainer).
  - No Reported-by, Tested-by, Reviewed-by, Fixes or Cc: stable.
- **1.3 Body:** a remote port's address (FC_ID) changes when a fabric
  switch with an inter-switch link is replaced or reconfigured, and the
  reference-count changes then land on the wrong node structure
  (`ndlp`). It names no symptom.
- **1.4 Hidden fix:** yes. A reference-count adjustment applied to the
  wrong object is a lifecycle bug.

## Phase 2: Diff

- **2.1 Size:** 3 files, +49/−9.
  - `lpfc_els.c`: the core fix in `lpfc_els_unsol_buffer()`, plus extra
    logging in `lpfc_els_rsp_reject()`.
  - `lpfc_hbadisc.c`: one log line in `lpfc_drop_node()`.
  - `lpfc_nportdisc.c`: a guard in `lpfc_device_rm_npr_node()`.
  - All in one driver.
- **2.2 Before and after:**
  - **Before:** when a PLOGI comes from an address with no node,
    `lpfc_els_unsol_buffer()` allocates a node and sets `newnode=1`.
    `lpfc_plogi_confirm_nport()` can then return a different, existing
    node that matches the sender's port name (WWPN), and that replaces
    `ndlp`. If the PLOGI is then rejected (discovery delayed, or
    `port_state < LPFC_DISC_AUTH`), the code sends a remove event
    (`NLP_EVT_DEVICE_RM`) to that existing, in-use node.
  - **After:** the original allocation is kept in `alloc_ndlp` and the
    remove event goes to it.
  - **Second hunk:** `lpfc_device_rm_npr_node()` now refuses to drop a
    node that is still registered with the SCSI or NVMe transport
    (`SCSI_XPT_REGD | NVME_XPT_REGD`). The device-loss callback releases
    it later instead.
- **2.3 Mechanism (verified in this tree):**
  `lpfc_plogi_confirm_nport()` copies the new node's state, which is
  NPR, onto the existing node. The misdirected remove event therefore
  runs the NPR handler, which calls `lpfc_drop_node()` on the existing
  node. That marks it UNUSED, unregisters its remote-port ID with the
  hardware (on SLI4 adapters) and drops its initial reference, while the
  node may still be registered with the transport. Meanwhile the freshly
  allocated node can leak.
- **2.4 Quality:**
  - Ordering is safe: the remove event on `alloc_ndlp` happens before
    `lpfc_nlp_put(elsiocb->ndlp)`, and that reference keeps `alloc_ndlp`
    alive. If `alloc_ndlp` was already dropped inside
    `lpfc_plogi_confirm_nport()`, the UNUSED-state handler does nothing.
  - The new guard copies a rule two callers in this tree already enforce
    themselves (`lpfc_init.c:3078` and `:3872`, both skip the remove
    when those flags are set).
  - The extra logging carries no risk.

## Phase 3: Git history

- **3.1 Blame:** the reject-path remove event comes from 9d76d4675159
  ("Unsolicited ELS leaves node in incorrect state while dropping it",
  v5.11). The `lpfc_plogi_confirm_nport()` call dates from 2007.
- **3.2 Fixes: tag:** none to follow.
- **3.3 Series:** this is 7/8. Patches 1–6 (`aef36d2e16f4`,
  `86866706d0a9`, `e7e065ec672a`, `57b0a51937ef`, `5750b941ac75`,
  `75ae9d50b843`) are independent fixes, and 8/8 is a version bump. None
  is in HEAD, and none is needed for this patch to apply.
- **3.4 Author:** Broadcom lpfc developer; the whole series is theirs.
- **3.5 Dependencies:** none. The flags, `nlp_flag` as `unsigned long`
  and `kref_read` all exist in this tree, and `git apply --check` passes
  with only line offsets.

## Phase 4: Mailing list

- **4.1 Revisions:** `b4 dig -a` shows the series went through v5 and
  v6. The applied commit matches v6 7/8.
- **Automated review (sashiko-bot) on 7/8:** three findings.
  - Two are described by the bot itself as existing before this patch: a
    locking mismatch in `lpfc_findnode_did`, and an `nrport` leak in the
    node swap.
  - One medium finding: `alloc_ndlp` can still leak when it inherits a
    non-NPR state.
- **Author's reply:** the findings are existing flaws to be handled in a
  future set. The series "address[es] real world crashes" and "undergone
  many months of extensive testing without issue".
- **4.2 Applied by:** Martin K. Petersen, to 7.4/scsi-queue.
- **4.3 Bug report:** none public.
- **4.4 Series content:** covered in 3.3.
- **4.5 Stable list:** no earlier stable discussion of this patch.

## Phase 5: Code semantics

- **5.1–5.2:** `lpfc_els_unsol_buffer()` runs for every unsolicited ELS
  frame from the fabric. `lpfc_device_rm_npr_node()` runs for every
  remove event on a node in NPR state.
- **5.3:** `lpfc_drop_node()` unregisters the remote-port ID and drops
  the initial reference.
- **5.4 Reachability:** the bug fires when another port sends us a PLOGI
  from a new address while discovery is delayed or still running. That
  happens after switch replacement or domain-ID changes. It needs a
  remote port on the fabric, not a local user.
- **5.5 Same pattern elsewhere:** sibling patch 4/8 applies the same
  "transport registered, let device-loss drop it" rule to the FDISC
  error path.

## Phase 6: Local tree (v7.3.6)

- **6.1:** the buggy code is present unchanged (`lpfc_els.c:10563` and
  `:10880`).
- **6.2:** applies cleanly.
- **6.3:** no other fix for this bug is in the tree.

## Phase 7: Subsystem

- **7.1:** SCSI, Emulex/Broadcom Fibre Channel HBA driver. Peripheral,
  but heavily used in enterprise storage networks.
- **7.2:** actively maintained.

## Phase 8: Impact and risk

- **8.1 Who:** lpfc users on switched fabrics.
- **8.2 Trigger:** fabric reconfiguration, plus a PLOGI rejected during
  discovery. Not triggerable by a local user.
- **8.3 Failure mode:** an in-use remote-port node is wrongly dropped
  and its hardware ID unregistered. That means I/O loss to the target
  and broken node lifecycle (reference imbalance, possible use-after-
  free; the use-after-free is not demonstrated). The freshly allocated
  node can leak. Severity: high.
- **8.4 Benefit vs risk:** medium-high benefit, low-medium risk. The
  guard is the only real behaviour change, and existing callers already
  follow the same rule.

## Phase 9: Synthesis

**For:**
- Real reference-count misdirection, checked line by line in this tree.
- Bug present since v5.11.
- The fix is small, comes from the vendor, was applied by the
  maintainer, is described as tested for months and as addressing real-
  world crashes.
- Applies cleanly; no prerequisites.

**Against:**
- Vague commit message, no crash trace.
- Includes logging noise.
- The bot noted the fix is incomplete for one case. In that case the new
  code does no harm: the remove event goes to `alloc_ndlp`, which now
  logs an "illegal transition" error, instead of dropping a live node.

**Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (vendor-tested; ordering
checked) |
| 2. Fixes a real bug | PASS |
| 3. Important issue | PASS (dropping an in-use node, reference
imbalance) |
| 4. Small and contained | PASS (~25 functional lines, one driver) |
| 5. No new features | PASS |
| 6. Applies to this tree | PASS |

No exception category applies.

## Verification
- [Phase 1] Located the commit as `8dbdaf88f4b99` on `origin/master`
  (dated 2026-11-29) and read its tags: no Fixes, Cc: stable or
  Reported-by.
- [Phase 2] Read `lpfc_plogi_confirm_nport()` (lines 1712–1935): it
  copies the allocated node's state onto the existing node and returns
  the existing node.
- [Phase 2] Read the DEVICE_RM handlers: NPR state drops the node,
  UNUSED state does nothing, MAPPED state is logged as illegal.
- [Phase 2] Confirmed `lpfc_init.c:3078` and `:3872` already skip
  DEVICE_RM when transport flags are set, and that the device-loss paths
  clear SCSI_XPT_REGD before sending DEVICE_RM.
- [Phase 3] Blame: 9d76d4675159 is in v5.11; none of the 8 series
  commits is in HEAD (`merge-base --is-ancestor`).
- [Phase 3] Searched for commits referencing `8dbdaf88f4b9`: no follow-
  up fixes.
- [Phase 4] `b4 dig -a`: v5 and v6 found. lei fetched the v6 thread (17
  messages): bot review of 7/8, author reply, and the maintainer's
  "Applied".
- [Phase 4] Searched the stable list: no match for this subject.
- [Phase 6] `git describe` = v7.3.6. `git apply --check` clean (line
  offsets only). The flags and fields used by the patch are defined in
  `lpfc_disc.h`, which `lpfc_nportdisc.c` includes.
- UNVERIFIED: that this exact bug causes a crash; the author only claims
  crashes for the series as a whole.
- UNVERIFIED: no compile test was run. Clean apply plus symbol checks
  only.

**YES**

 drivers/scsi/lpfc/lpfc_els.c       | 37 ++++++++++++++++++++++--------
 drivers/scsi/lpfc/lpfc_hbadisc.c   |  7 ++++++
 drivers/scsi/lpfc/lpfc_nportdisc.c | 14 +++++++++++
 3 files changed, 49 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 1285a8959d339..d503c8f646b3f 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -5969,11 +5969,12 @@ lpfc_els_rsp_reject(struct lpfc_vport *vport, uint32_t rejectError,
 	/* Xmit ELS RJT <err> response tag <ulpIoTag> */
 	lpfc_printf_vlog(vport, KERN_INFO, LOG_ELS,
 			 "0129 Xmit ELS RJT x%x response tag x%x "
-			 "xri x%x, did x%x, nlp_flag x%lx, nlp_state x%x, "
-			 "rpi x%x\n",
+			 "xri x%x, ndlp x%px, did x%x, nlp_flag x%lx, "
+			 "nlp_state x%x, rpi x%x ref_cnt %d\n",
 			 rejectError, elsiocb->iotag,
-			 get_job_ulpcontext(phba, elsiocb), ndlp->nlp_DID,
-			 ndlp->nlp_flag, ndlp->nlp_state, ndlp->nlp_rpi);
+			 get_job_ulpcontext(phba, elsiocb), ndlp,
+			 ndlp->nlp_DID, ndlp->nlp_flag, ndlp->nlp_state,
+			 ndlp->nlp_rpi, kref_read(&ndlp->kref));
 	lpfc_debugfs_disc_trc(vport, LPFC_DISC_TRC_ELS_RSP,
 		"Issue LS_RJT:    did:x%x flg:x%lx err:x%x",
 		ndlp->nlp_DID, ndlp->nlp_flag, rejectError);
@@ -10479,6 +10480,7 @@ lpfc_els_unsol_buffer(struct lpfc_hba *phba, struct lpfc_sli_ring *pring,
 		      struct lpfc_vport *vport, struct lpfc_iocbq *elsiocb)
 {
 	struct lpfc_nodelist *ndlp;
+	struct lpfc_nodelist *alloc_ndlp = NULL;
 	struct ls_rjt stat;
 	u32 *payload, payload_len;
 	u32 cmd = 0, did = 0, newnode, status = 0;
@@ -10577,7 +10579,9 @@ lpfc_els_unsol_buffer(struct lpfc_hba *phba, struct lpfc_sli_ring *pring,
 			did, vport->port_state, ndlp->nlp_flag);
 
 		phba->fc_stat.elsRcvPLOGI++;
+		alloc_ndlp = ndlp;
 		ndlp = lpfc_plogi_confirm_nport(phba, payload, ndlp);
+
 		if (phba->sli_rev == LPFC_SLI_REV4 &&
 		    test_bit(FC_PT2PT, &phba->pport->fc_flag)) {
 			vport->fc_prevDID = vport->fc_myDID;
@@ -10893,13 +10897,28 @@ lpfc_els_unsol_buffer(struct lpfc_hba *phba, struct lpfc_sli_ring *pring,
 		stat.un.b.lsRjtRsnCodeExp = rjt_exp;
 		lpfc_els_rsp_reject(vport, stat.un.lsRjtError, elsiocb, ndlp,
 				    NULL);
-		/* Remove the reference from above for new nodes. */
-		if (newnode)
-			lpfc_disc_state_machine(vport, ndlp, NULL,
-					NLP_EVT_DEVICE_RM);
+
+		/* Remove the safety reference from routine start. */
+		if (newnode) {
+			/* alloc_ndlp is assigned for an unsolicited PLOGI from
+			 * the ndlp allocated by this routine. The routine
+			 * lpfc_plogi_confirm_nport may have swapped the initial
+			 * ndlp to an existing ndlp. In that case, alloc_ndlp
+			 * is the pre-swap ndlp that needs a DEVICE_RM because
+			 * it is the newnode. For all other paths to lsrjt
+			 * (non-PLOGI ELS) that were rejected by the early
+			 * port_state check, alloc_ndlp is NULL and ndlp is
+			 * still the originally allocated node.
+			 */
+			lpfc_disc_state_machine(vport,
+						alloc_ndlp ? alloc_ndlp : ndlp,
+						NULL, NLP_EVT_DEVICE_RM);
+		}
 	}
 
-	/* Release the reference on this elsiocb, not the ndlp. */
+	/* This elsiocb is not the IOCB issued for a response. Remove
+	 * the safety reference allocated earlier.
+	 */
 	lpfc_nlp_put(elsiocb->ndlp);
 	elsiocb->ndlp = NULL;
 
diff --git a/drivers/scsi/lpfc/lpfc_hbadisc.c b/drivers/scsi/lpfc/lpfc_hbadisc.c
index d105b8eb53faa..e3dc22f6c57b1 100644
--- a/drivers/scsi/lpfc/lpfc_hbadisc.c
+++ b/drivers/scsi/lpfc/lpfc_hbadisc.c
@@ -4960,6 +4960,13 @@ lpfc_drop_node(struct lpfc_vport *vport, struct lpfc_nodelist *ndlp)
 	 */
 	if (ndlp->nlp_state == NLP_STE_UNUSED_NODE)
 		return;
+
+	lpfc_printf_vlog(vport, KERN_INFO, LOG_NODE | LOG_ELS | LOG_DISCOVERY,
+			"3421 Mark ndlp x%px Dropped. DID x%06x, nflags x%lx "
+			"xflags x%x ref_cnt %d\n",
+			 ndlp, ndlp->nlp_DID, ndlp->nlp_flag,
+			 ndlp->fc4_xpt_flags, kref_read(&ndlp->kref));
+
 	lpfc_nlp_set_state(vport, ndlp, NLP_STE_UNUSED_NODE);
 	if (vport->phba->sli_rev == LPFC_SLI_REV4) {
 		lpfc_cleanup_vports_rrqs(vport, ndlp);
diff --git a/drivers/scsi/lpfc/lpfc_nportdisc.c b/drivers/scsi/lpfc/lpfc_nportdisc.c
index 2c8d995a45bf8..3b8977356b98d 100644
--- a/drivers/scsi/lpfc/lpfc_nportdisc.c
+++ b/drivers/scsi/lpfc/lpfc_nportdisc.c
@@ -2871,6 +2871,20 @@ lpfc_device_rm_npr_node(struct lpfc_vport *vport, struct lpfc_nodelist *ndlp,
 		set_bit(NLP_NODEV_REMOVE, &ndlp->nlp_flag);
 		return ndlp->nlp_state;
 	}
+
+	/* It is an error to drop a node while either of its transport
+	 * registrations have not completed.
+	 */
+	if (ndlp->fc4_xpt_flags & (SCSI_XPT_REGD | NVME_XPT_REGD)) {
+		lpfc_printf_vlog(vport, KERN_WARNING,
+				 LOG_ELS | LOG_NODE | LOG_DISCOVERY,
+				 "3423 Not dropping ndlp x%px, DID x%x xflags x%x "
+				 "with dev_loss pending. ref_cnt %d\n",
+				 ndlp, ndlp->nlp_DID, ndlp->fc4_xpt_flags,
+				 kref_read(&ndlp->kref));
+		return ndlp->nlp_state;
+	}
+
 	lpfc_drop_node(vport, ndlp);
 	return NLP_STE_FREED_NODE;
 }
-- 
2.53.0

