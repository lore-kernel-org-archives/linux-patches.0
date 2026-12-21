Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875224;
	b=FddnoNMvmX6efLb1UKQpew0hLHT/xM5vPBonkHJ+vAcV1cNsATZubgCKnhZ1/JF5r3de
	 KUM+t7qi5kqXYALfneXht7ecgneGuGOAIN3H78Cuo/W9V5S2YcqLfnGATt9BOBgmucUad
	 fPPDJNAy1t9jYO+o3Ag3q0PQXt2e/2/rvQcO38RRB71AfjVDyQzov8a/im6dImbKAMHCb
	 7QYC/DPGTPJ68s+sFZoi/LWBMEfVfwIv90381j1Q8XPnOReMOvvWVL127aCGWCVwzofd5
	 Yr1tTyiGF9iukhM85A35MP00xW5dTBx8aXLMWJec+dUEyvSQe/cIVOiYGBMmcK83qvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JhEyY6IT1rjfg9Gug2YwHCbi9/4PZeyfsh6z+hYTwL8=;
	b=IL89n1ydaG+V6ommWC1ZfT2Cyzyw2FO11/7lwaHPCRanAKw/cetESwuyS/WGcOO3nyoW
	 swWm11Y+pG7WSlRnx22EFuCg1oJACMn2gHf/iJOmEDTXJJ9t0Lfdh2JYGs8/jNmQLBqOS
	 WgXJjgioA3ZNV6FChqhy95dOrUnzdBZRIJsFkn0B2j90vzdomcSJRZDlm70WMIecH+FlG
	 xNXc9GiKrorJy7Rr8OYk8qbtWIS9iqZ8kO0ig5RmUw6c+S/f42cy8M0Qg+6UGX2Q+RMoR
	 7wi/m430ru4FIp6V7TtFEeJYzM3WExowWnVKAxD19MV+h4DjaBTrWiNWncl86gTJrWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTt4kTIZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87D160D1464;
	Mon, 21 Dec 2026 17:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTt4kTIZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D681F008B4;
	Mon, 21 Dec 2026 17:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875224;
	bh=JhEyY6IT1rjfg9Gug2YwHCbi9/4PZeyfsh6z+hYTwL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KTt4kTIZRax6vP06EN5u1zWRjf6hUwMV57Seh2V42H4wMT6Clly1sKrH0CXxv6L0M
	 0Bv42cC5H7GgkpdA+YtWMQQR164z/eGYhjf8/k9Y8w9aY7ZuiIeRk6dj871LQs+IDL
	 MvysqNVTkUvlrd4G3E5ZP5aEQpgXKhV5KCFtDcEeuAVcZEgOXiiC0viei6Zdy5CWMX
	 c0wVZBY9ZwIM7t0sKQtzVQ3vjeccBmDA0RcHTEJpyD9BxdIj866IQVO7sQAVL6Cwpi
	 fmtb2dbp4wJ4TQ7hs4nTS28l85uLlb7EkH8rm8sgpcOpEjIfweMpdeNuSBiHt4zXkc
	 jTdHQdtsKzsnQ==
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
Subject: [PATCH AUTOSEL 7.3-6.12] scsi: lpfc: Early return out of lpfc_els_abort() when HBA_SETUP flag is not set
Date: Mon, 21 Dec 2026 12:07:02 -0500
Message-ID: <20261221171316.1184659-1107-sashal@kernel.org>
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

[ Upstream commit 86866706d0a9bf0dc4261b6b05b7ec42459e5931 ]

It is possible that a dev_loss_tmo callback fires during an HBA reset.
The ELS pring structure is cleared by the HBA reset path and the
dev_loss_tmo callback executing lpfc_els_abort() could be using a stale
ELS pring pointer. To significantly reduce exposure, check if HBA_SETUP
flag is set before proceeding to use the ELS pring pointer in
lpfc_els_abort(). There is no point to issue aborts when the SLI port is
not setup anyways.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
Reveiwed-by: Ewan D. Milne <emilne@redhat.com>
Tested-by: Ewan D. Milne <emilne@redhat.com>
Link: https://patch.msgid.link/20261013001648.62289-3-nkirkland2304@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6 (YES). It adds a 5-line early
return that greatly reduces, but does not fully close, a real use-after-
free window in lpfc during HBA reset. It applies cleanly here and is low
risk.

## Phase 1: Commit message
- **1.1 Subject:** The subsystem is `scsi: lpfc`. The verb is "Early
  return", which is a guard against touching a stale `pring`, i.e. a
  hidden race/UAF fix.
- **1.2 Tags:**
  - Author: Nigel Kirkland (Broadcom lpfc team). Committed by Martin K.
    Petersen, the SCSI maintainer.
  - Tested-by: Ewan D. Milne (Red Hat). There is also a misspelled
    "Reveiwed-by" from the same person.
  - Link points to v6 patch 2/8 of the "Update lpfc to revision
    15.0.0.1" series.
  - No Reported-by, no syzbot.
- **1.3 Body:** A `dev_loss_tmo` callback can fire during an HBA reset.
  The reset path clears the ELS `pring`, so `lpfc_els_abort()` can end
  up using a stale `pring` pointer. The author says the change
  "significantly reduces exposure", so it narrows the race rather than
  closing it.
- **1.4 Hidden fix?** Yes. This is a UAF mitigation.

## Phase 2: Diff analysis
- **2.1 Scope:** One file, `drivers/scsi/lpfc/lpfc_nportdisc.c`, +5/-0,
  in `lpfc_els_abort()` only.
- **2.2 Behaviour:**
  - Before: the function went straight to `lpfc_phba_elsring()`. It only
    bailed if `pring` was NULL.
  - After: on SLI4, it returns immediately if `HBA_SETUP` is clear.
- **2.3 Mechanism:** This is a race/UAF fix. In this tree,
  `lpfc_sli_brdrestart_s4()` runs `clear_bit(HBA_SETUP)`, then
  `lpfc_sli4_queue_unset()`, which calls `lpfc_wq_destroy()`. That
  function frees the ring (`kfree(wq->pring)`, `lpfc_sli.c:17899`).
  After that, `lpfc_sli4_queue_destroy()` frees `els_wq`. A caller that
  reads `pring` and then takes `pring->ring_lock` could touch freed
  memory. Because `HBA_SETUP` is cleared *before* the teardown, checking
  it first closes most of that window.
- **2.4 Quality:** Trivially correct and self-contained. The same check
  (`sli_rev == LPFC_SLI_REV4 && !test_bit(HBA_SETUP, ...)`) is already
  used in `lpfc_dev_loss_tmo_callbk()` (`lpfc_hbadisc.c:186-187`) in
  this tree.
  - Regression risk is minimal. While `HBA_SETUP` is clear, the reset or
    teardown path flushes the rings itself, so skipping software aborts
    there loses nothing.
  - `HBA_SETUP` is set at the end of `lpfc_sli4_hba_setup()`
    (`lpfc_sli.c:9131`), after `init_link` is issued. Skipping ELS
    aborts in that tiny window is harmless.

## Phase 3: Git history
- **3.1 Blame:** The `pring` lookup and NULL check date from 2017
  (895427bd012ce5, 7c9fdfb7000715, 1234a6d54fed8a). The exposure is
  long-standing and present in this tree.
- **3.2 Fixes: tag:** None.
- **3.3 File history:** This is patch 2/8 of a series. The other patches
  touch different code. The patch applies standalone, and no lpfc
  changes landed between v7.3 and v7.3.6.
- **3.4 Author:** Broadcom lpfc developer who posted the v4–v6 series.
- **3.5 Dependencies:** None. `HBA_SETUP` and the bitmap `hba_flag` with
  `test_bit` both exist here.

## Phase 4: Mailing list
- **4.1 Thread:** `b4 dig -a` shows the series went v1 → v6. The applied
  version is v6.
  - On v6 patch 2/8, the Sashiko bot flagged that the lockless check
    still leaves a TOCTOU race.
  - The author replied that these findings are preexisting flaws, and
    that the set "contains important fixes that address real world
    crashes. In some cases the window is significantly narrowed… The
    changes have undergone many months of extensive testing."
  - No NAK. MKP applied it to 7.4/scsi-queue.
- **4.2 Reviewers:** The SCSI maintainer applied it, and Red Hat tested
  it.
- **4.3 Bug report:** No public report is linked. The real-world crash
  claim comes from the author's cover-letter reply.
- **4.4 Series:** The other patches are independent fixes. This one does
  not need them.
- **4.5 Stable discussion:** A lei search found nothing.

## Phase 5: Semantic analysis
- **Callers:** `lpfc_els_abort()` has about 16 callers. They include
  `lpfc_cleanup_node()` (reached from the node release and dev-loss
  paths), the discovery timeout handler, and many state-machine handlers
  in `lpfc_nportdisc.c`.
- **Reachability:** The race needs an HBA reset concurrent with node
  cleanup or `dev_loss_tmo`. That happens through firmware errors, link
  resets, or admin resets, on a fabric with remote ports going away.

## Phase 6: This tree (v7.3.6)
- **6.1** The code is present and identical to the patch's context.
- **6.2** `git apply --check` is clean.
- **6.3** No equivalent fix is already in this tree.

## Phase 7: Subsystem
The lpfc FC HBA driver (IMPORTANT tier). It is widely used in enterprise
SAN deployments, which are core stable users. The driver is actively
maintained.

## Phase 8: Impact and risk
- **Who:** Users of Emulex/Broadcom LPe SLI4 HBAs.
- **Trigger:** An HBA reset racing a dev-loss or node-cleanup abort. It
  is a timing race, but resets during fabric events are realistic.
- **Severity:** Use-after-free on a freed `pring`, specifically
  `spin_lock` on freed memory and a list walk. That means an oops or
  memory corruption, so HIGH.
- **Risk:** Very low. Five lines, an early return mirroring an existing
  guard, applies cleanly.

## Phase 9: Synthesis
**For:**
- Real UAF exposure, with real-world crashes per the author.
- Tested by Red Hat and accepted by the maintainer.
- Tiny and obviously safe, standalone, applies cleanly.
- The buggy code has been present since 2017.

**Against:**
- It narrows the race rather than closing it; the TOCTOU remains.
- No public crash report.

Narrowing a crash window with a near-zero-risk guard is still a net win.

**Stable rules:**
1. Obviously correct and tested: PASS
2. Real bug: PASS
3. Important (UAF/oops): PASS
4. Small (+5): PASS
5. No new features: PASS
6. Applies: PASS

**Exception category:** none applies.

## Verification
- [Phase 1] Read the commit at upstream 86866706d0a9b (`git describe
  --contains` gives next-20261014; it is in v7.4-rc via scsi-misc).
  Parsed tags: Tested-by Ewan Milne, misspelled Reviewed-by, Link to v6
  2/8.
- [Phase 2] Confirmed `lpfc_sli_brdrestart_s4()` clears `HBA_SETUP`
  before `lpfc_sli4_queue_unset()` and `lpfc_sli4_queue_destroy()`
  (`lpfc_sli.c:5263-5285`). `lpfc_wq_destroy()` frees `wq->pring`
  (`lpfc_sli.c:17899`). `lpfc_phba_elsring()` returns `els_wq->pring`
  (`lpfc.h:1645`).
- [Phase 2] Confirmed the same `HBA_SETUP` guard already exists in
  `lpfc_dev_loss_tmo_callbk()` (`lpfc_hbadisc.c:186`).
- [Phase 3] `git blame`: the `pring` lookup and NULL check date from
  2017. `git log v7.3..HEAD -- drivers/scsi/lpfc/` is empty. `git merge-
  base --is-ancestor` shows the commit is not in this tree.
- [Phase 4] `b4 dig -a` showed v1 through v6. `b4 mbox` of the v6 thread
  showed the Sashiko TOCTOU comment, the author's "real world crashes /
  months of testing" reply, and MKP's "Applied" mails. No NAK.
- [Phase 5] `git grep`: about 16 callers of `lpfc_els_abort()`,
  including `lpfc_cleanup_node()` and `lpfc_disc_timeout_handler`.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` of the
  upstream patch succeeds.
- UNVERIFIED: the specific real-world crash reports the author mentions;
  there is no public stack trace.

**YES**

 drivers/scsi/lpfc/lpfc_nportdisc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/scsi/lpfc/lpfc_nportdisc.c b/drivers/scsi/lpfc/lpfc_nportdisc.c
index 9c449055a55e6..2c8d995a45bf8 100644
--- a/drivers/scsi/lpfc/lpfc_nportdisc.c
+++ b/drivers/scsi/lpfc/lpfc_nportdisc.c
@@ -227,6 +227,11 @@ lpfc_els_abort(struct lpfc_hba *phba, struct lpfc_nodelist *ndlp)
 	struct lpfc_iocbq *iocb, *next_iocb;
 	int retval = 0;
 
+	/* Exit early to prevent race with queue teardown. */
+	if (unlikely(phba->sli_rev == LPFC_SLI_REV4 &&
+		     !test_bit(HBA_SETUP, &phba->hba_flag)))
+		return;
+
 	pring = lpfc_phba_elsring(phba);
 
 	/* In case of error recovery path, we might have a NULL pring here */
-- 
2.53.0

