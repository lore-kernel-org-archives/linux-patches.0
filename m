Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873973;
	b=Nlalki1HbGCTLEzzlC6v127DXcXX5QiwTUuaoPCmIrAeS4Imn2Ggh9ink2bHiQxroN2c
	 Myro6iVQ83J4Hb58jZUgu4gr4PFLCKunzah+Ga9jkkNmfo9FELw5ZCuX0XJPzOTiJkQFa
	 MqeWL1zhq3eOzCGnpkq4wGO8Wx7v2Ffsqk9VXK/Ul2m8Q1r7TYO0dmOsA0yQxByT+iE59
	 sEVOMx/fAzqNZN99q4FCi3EvVLRrzz9hdpB5IgWDbg773AdP/GxWnacRS9GgvFB0Jar58
	 5zn/2WzVSEx7W0eDD/J2pCQLeMHjIKZS8UMpHi8paouJG9Hnkj47/y7lt6U8777g13w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uhNtiuD/SFGeZcr6Mhln1msISzbBMZBpdiCyKClNrP8=;
	b=npdEiBx+TTKWJdCgDVK/hqW4eCYs+I48dkN7RuGqM4ny5VJjBerGtWrhPMilTBsxmzmk
	 v1HJaaCbvtGzTyBPngaalksfLNqgQsaWo6wMWYr++6ujzDWqi0UXZA2wjGnOz9T8qVr2u
	 dbZkdtH4kkwd4fYDUzXEnjxC2Cfw2i17xurrFKBQycs2cpIus/ft8gfxLvSMo/QK2jIFA
	 iBd7m40mxpMHyPs1UzM3gfAYc8h/p0Z5kq9HdQ7scLXvH+bZPbT0Dod7xnYrqwCzrG2HR
	 HaTZbTNP8fD4kDJicBJZUlWqLnXPGlMRqiclz4NTcwdjXEcvFS0Zqkucnn47m/Npreg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGnSB3Kp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7D06074DB2;
	Mon, 21 Dec 2026 17:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGnSB3Kp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6502C1F000DC;
	Mon, 21 Dec 2026 17:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873973;
	bh=uhNtiuD/SFGeZcr6Mhln1msISzbBMZBpdiCyKClNrP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGnSB3KpCtMiBSev8/Ihxqk5IS+UV9CRJ5NWoeNYQ2dBe0wnKDWlPeaz4XfCM6JtA
	 nVdiwxoSJnkb74+qie6xNOHItGdDFF0ElC9QsbiXb/UZxOWNjFaSP6I9LNUfFopxmS
	 pGFVhFV+tOxwu9dnUnHWe1o1AyR2B91EYmO3J30z6I7uBCRDA8TNOlKOoYvPlFqsHR
	 QETUVANA3H1SYhmtpub+e6/oe8ABfPKzRw8G3AEBM0KrznlH1y/oT8OgpJGWou4kCB
	 ovgclj9s1C5uVOgHD98n9bL16PQj+cl7MPRaPusayQXUEtCE13kGHoqz7sr4Lvukyl
	 9CxH4UjjVgp6g==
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
Subject: [PATCH AUTOSEL 7.3-6.1] scsi: lpfc: Fix kernel oops when unmapping SCSI DMA buffers for an aborted cmd
Date: Mon, 21 Dec 2026 11:55:29 -0500
Message-ID: <20261221171316.1184659-414-sashal@kernel.org>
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

[ Upstream commit e7e065ec672af054c50eb270b5a6b178fd46b291 ]

A kernel oops at dma_unmap_sg_attrs() may occur due to a race between an
aborted SCSI I/O completion and a SCSI error handler issued TUR using
the same repurposed scsi_cmnd structure.

The LPFC_DRIVER_ABORTED cmd_flag is set when inflight I/Os are aborted
via lpfc_sli_abort_taskmgmt(), and this flag is not cleared until after
scsi_done() is called.  The inflight I/O test is changed to check SCSI
I/O for either LFPC_IO_ON_TXCMPLQ or LPFC_DRIVER_ABORTED.  If either
cmd_flag is set, then the I/O should still be counted.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
Tested-by: Ewan D. Milne <emilne@redhat.com>
Link: https://patch.msgid.link/20261013001648.62289-4-nkirkland2304@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The fix should go to 7.3.6. It's a small, one-function change that
applies cleanly and closes a race that causes a kernel oops during SCSI
error recovery on Emulex lpfc Fibre Channel adapters.

## Phase 1: Commit message forensics
- **1.1** Subsystem `scsi: lpfc`; the verb is "Fix"; the stated intent
  is to prevent an oops in `dma_unmap_sg_attrs()` when an aborted
  command completes while the error handler is reusing its `scsi_cmnd`.
- **1.2 Tags:**
  - Signed-off-by: Nigel Kirkland (Broadcom lpfc team).
  - Tested-by: Ewan D. Milne (Red Hat).
  - Link: patch.msgid.link/20261013001648.62289-4-…
  - Signed-off-by: Martin K. Petersen (SCSI maintainer).
  - There is no Fixes:, Reported-by: or Cc: stable.
- **1.3** The bug is a race between an aborted I/O's completion and the
  error handler's TUR, which reuses the same `scsi_cmnd`.
  - The I/O flush check only counted I/Os that still had
    `LPFC_IO_ON_TXCMPLQ` set.
  - That flag is cleared before the completion handler unmaps DMA and
    calls `scsi_done()`.
  - The fix also counts I/Os that have `LPFC_DRIVER_ABORTED` set, a flag
    that stays set until after `scsi_done()`.
  - The symptom is a kernel oops.
- **1.4** This is an explicit bug fix, not a hidden one.

## Phase 2: Diff analysis
- **2.1** One file, `drivers/scsi/lpfc/lpfc_sli.c`, +6/-2 lines, in a
  single function, `lpfc_sli_sum_iocb()`. It's a surgical change.
- **2.2** Before, an iocb was skipped unless it had both `LPFC_IO_FCP`
  and `LPFC_IO_ON_TXCMPLQ`. After, it still needs `LPFC_IO_FCP` and must
  have either `LPFC_IO_ON_TXCMPLQ` or `LPFC_DRIVER_ABORTED`.
- **2.3** This is a race / use-after-repurpose fix. Here is the window
  in the 7.3.6 code:
  - `lpfc_sli_iocbq_lookup_by_tag()` (lpfc_sli.c:3652) clears
    `ON_TXCMPLQ`.
  - Then `lpfc_fcp_io_cmd_wqe_cmpl()` calls `lpfc_scsi_unprep_dma_buf()`
    (lpfc_scsi.c:4290).
  - Next it sets `pCmd = NULL` and calls `scsi_done()`.
  - Only after that does it clear `LPFC_DRIVER_ABORTED`
    (lpfc_scsi.c:4324). The SLI3 path at lines 4570-4592 has the same
    order.

  Meanwhile `lpfc_reset_flush_io_context()` polls `lpfc_sli_sum_iocb()`,
sees 0 and returns SUCCESS. The SCSI error handler then reuses the
`scsi_cmnd` for the TUR while the unmap is still running against it.
- **2.4** The fix is obviously correct.
  - `lpfc_sli_validate_fcp_iocb()` already skips buffers where `pCmd ==
    NULL`, so idle or released buffers are not counted.
  - `cmd_flag` is reset to `LPFC_IO_FCP` when a buffer is allocated
    (lpfc_scsi.c:635/723), so a stale flag can't carry over to a reused
    buffer.
  - The only new waiting happens in the `wait_xb_clr` path, where the
    driver really does still hold the command.
  - The fix takes no new locks.

## Phase 3: Git history
- **3.1** `git blame`: the TXCMPLQ-only test came from cd8a36a90babf
  ("Fix FCP I/O flush functionality for TMF routines", v5.16). The flag
  was later renamed by a680a9298e7b4 (2022). The bug has been in this
  tree since v5.16.
- **3.2** There is no Fixes: tag. The logical origin is cd8a36a90babf,
  which is in this tree.
- **3.3** Upstream this is e7e065ec672af, patch 3/8 of "Update lpfc to
  revision 15.0.0.1". The other patches touch different code (ELS,
  FDISC, unload ordering, RSCN). This one is self-contained and has no
  prerequisite.
- **3.4** The author is on the lpfc team and wrote the whole series.
- **3.5** It needs no dependencies; `git apply --check` succeeds on
  v7.3.6.

## Phase 4: Mailing list
- **4.1** `b4 dig -a`: the series went through six revisions (v1 2026-06
  to v6 2026-10-12), and the applied version is v6.
  - In the v6 thread, sashiko-bot raised two issues: a remaining window
    when a completion arrives before `lpfc_abort_handler()` runs, and a
    possible non-atomic `cmd_flag` race.
  - The author replied that both are pre-existing flaws to be fixed in a
    later series. They said the series "address[es] real world crashes…
    window is significantly narrowed" and has had "many months of
    extensive testing".
  - Nobody objected or NAKed. Martin K. Petersen applied it to 7.4/scsi-
    queue.
- **4.2** The SCSI maintainer applied it, and Red Hat (Ewan Milne)
  tested it.
- **4.3** There is no public bug report. The author describes the
  crashes as real-world.
- **4.4** The other patches in the series are independent of this one.
- **4.5** I found no discussion on the stable list.

## Phase 5: Semantic analysis
- `lpfc_sli_sum_iocb()` has one caller, `lpfc_reset_flush_io_context()`.
  That is called three times (lpfc_scsi.c:6033/6092/6161), from the
  `eh_device_reset_handler` and `eh_target_reset_handler` paths.
- The path is reached through SCSI error handling after command
  timeouts: abort, then LUN or target reset, then the TUR.
- Sibling filter: `lpfc_sli_abort_taskmgmt()` already treats an iocb
  with `DRIVER_ABORTED` set as "being aborted" (lpfc_sli.c:12932), so
  the new counting matches it.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6, and the code is identical to what the
  patch expects.
- **6.2** The patch applies cleanly.
- **6.3** No related fix is already in the tree. `origin/master` and
  `linux-next` have no follow-up that references e7e065ec672a.

## Phase 7: Subsystem
- lpfc is a widely deployed enterprise FC HBA driver (IMPORTANT tier)
  and is actively maintained.

## Phase 8: Impact and risk
- **8.1** It affects lpfc users, mainly enterprise SAN deployments.
- **8.2** It triggers when I/O times out and error handling escalates to
  a LUN or target reset, for example on a flaky fabric or a stuck
  target. That happens in real production setups.
- **8.3** When it triggers, the kernel oopses in `dma_unmap_sg_attrs()`.
  Severity is CRITICAL.
- **8.4** Benefit is high and risk is very low (8 lines, filter logic
  only). The worst plausible side effect is that the error handler waits
  longer for a command the driver genuinely still holds.

## Phase 9: Synthesis
- **9.1**
  - **For:** it fixes a real crash; it's tested by Red Hat and applied
    by the maintainer; the bug has existed since v5.16; it's tiny and
    applies cleanly.
  - **Against:** it narrows the race rather than closing every window
    (per the sashiko review). The remaining windows are pre-existing,
    not new regressions.
  - **Unresolved:** I couldn't check the production crash reports
    independently.
- **9.2** Stable rules:
  - 1 Obviously correct and tested: PASS (Tested-by: Ewan Milne).
  - 2 Real bug: PASS.
  - 3 Important (kernel oops): PASS.
  - 4 Small (8 lines): PASS.
  - 5 No new features: PASS.
  - 6 Applies to this tree: PASS.
- **9.3** It isn't in an exception category, and doesn't need one.
- **9.4** Backport it.

## Verification
- [Phase 1] Read the commit e7e065ec672af with `git show`: tags as
  listed above.
- [Phase 2] Read `lpfc_sli_sum_iocb`, `lpfc_sli_validate_fcp_iocb`,
  `lpfc_fcp_io_cmd_wqe_cmpl` and `lpfc_scsi_cmd_iocb_cmpl` in 7.3.6. The
  flag ordering in the completion handlers is as described above.
- [Phase 2] Buffer reuse resets `cmd_flag` (lpfc_scsi.c:635/723); `pCmd
  == NULL` filtering is in `lpfc_sli_validate_fcp_iocb`.
- [Phase 3] `git blame`: the TXCMPLQ test comes from cd8a36a90babf
  (v5.16 cycle).
- [Phase 3] The series range 9621cbd332862^..^2 is 8 commits, and this
  patch is independent of the others.
- [Phase 4] `b4 dig -a`: six revisions, v6 applied. `b4 mbox`: read the
  sashiko review, the author's reply and Martin Petersen's "Applied"
  mail.
- [Phase 5] Callers checked with grep: only
  `lpfc_reset_flush_io_context`, used by the device and target reset
  handlers.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: APPLIES.
- [Phase 6] `git log --grep` on `origin/master` and `linux-next/master`:
  no follow-up fix. `git merge-base --is-ancestor`: the commit is in
  mainline.
- UNVERIFIED: how often the crash occurs in the field (the author says
  real-world crashes; there's no public report).

**YES**

 drivers/scsi/lpfc/lpfc_sli.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
index cfa4371169f13..27836a8dc279a 100644
--- a/drivers/scsi/lpfc/lpfc_sli.c
+++ b/drivers/scsi/lpfc/lpfc_sli.c
@@ -12730,8 +12730,12 @@ lpfc_sli_sum_iocb(struct lpfc_vport *vport, uint16_t tgt_id, uint64_t lun_id,
 
 		if (!iocbq || iocbq->vport != vport)
 			continue;
-		if (!(iocbq->cmd_flag & LPFC_IO_FCP) ||
-		    !(iocbq->cmd_flag & LPFC_IO_ON_TXCMPLQ))
+		/* Only count FCP i/o */
+		if (!(iocbq->cmd_flag & LPFC_IO_FCP))
+			continue;
+		/* Count i/o whilst LLDD retains an interest in the scsi_cmnd */
+		if (!(iocbq->cmd_flag &
+				(LPFC_IO_ON_TXCMPLQ | LPFC_DRIVER_ABORTED)))
 			continue;
 
 		/* Include counting outstanding aborts */
-- 
2.53.0

