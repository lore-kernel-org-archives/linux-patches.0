Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875216;
	b=rtT/7maMIZuF+AMERXPq1wUJMKiktrqAPWMZYFDp1plZizjgH8/jYS05uvSurcaYvpxI
	 d+ohtwGP1k/4GlzWSGy5DNH/VgE6qBVzX4TY0rZzWbdH1iGCFSEfOca7X7sAA/1uk0kkM
	 pZNfA4Supder8a9JMImkInSA0pzuQJvta6KqAXG95vp+BRxSZZ95F1ueTGKS3uXNJhAhs
	 WWfXwD4xSQZdLg9BxNcwAa4SrmExPBkLsXaHp0VOt2HAX5mBejTlsL2JEw4Dftjqe89pm
	 mvRpFASpu8rAt1a7Y7mLTkkIvPJzZpx0iC72UA6wUlHYr46ZFc30GydkBQl6oRgpkGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=oMCX/Yw+UJ4hYl/LCWPYata8LGLVCbWRnyC++Lpn67c=;
	b=kUtbk9zwKV9iLCgVYVqnS6sR+jdhxrO857FoscFrzTcyH+PSp88NtVUteY5xSpl2P3uf
	 okQI+EEoIooltbIB0o+md/jKK+koingxgdV6WFX+MUS2D52PzbFcKwwmFPcwqM1wETEFp
	 Gp4T8p7ytGqTx9IZ7tHDJoU9WYgQTPaJt4KHdsuH0QpPzZpx3qq6wn/WKBCgtUS6D13Nq
	 Fcub7r0CDBZnIpDWpxTVO4C6j+992rSGfC1Zhz15hzMwpLFA1u8YjO7tghFkNZdXJKg9g
	 FZJ/72gP3r14ujwrx8W3n6U0jr44TB/VlBxic5a8ZDXuxpzTAzpge7WIPNBM6YJb2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eguV3ua3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242CC6074BD4;
	Mon, 21 Dec 2026 17:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eguV3ua3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5E0E1F000DE;
	Mon, 21 Dec 2026 17:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875215;
	bh=oMCX/Yw+UJ4hYl/LCWPYata8LGLVCbWRnyC++Lpn67c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eguV3ua358J/GNvp0QQHpQuDtAUeB+HRbrJ1LfiCSUSdyHfWiJXB1bfiGQ7NyPz8P
	 5aJTCx9pxRCGrKQUxn+EgsJijH98CqwUj3KGL2nHnyHRtlX3AlTXQJMfm5nfUOKFUz
	 J5kHyRDwq6d/E9aAkkuKfH5ZN1s3C2e27J5t8H4VRzO/sUWySZoTjqi4u7GRpDLGQk
	 3UbFIG4dHYAlkE8qneRWObSv57HZrQswKRZcWPHK9ZHMe013zPEvOUtai/ozrnIMSp
	 DydRhntDrtZCGl/kSZDmhyB93Ztjhnoqa05k3K2NSfOtSPukpOp27X2vSp8fsVHL4K
	 o0/LN3Wt4APjQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>,
	trond.myklebust@hammerspace.com,
	anna@kernel.org,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] pNFS/flexfiles: don't report an interrupted DS connect as a DS error
Date: Mon, 21 Dec 2026 12:06:57 -0500
Message-ID: <20261221171316.1184659-1102-sashal@kernel.org>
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

From: Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>

[ Upstream commit 8c13019a785d6adb1efd797ac03903758abfd7a8 ]

If nfs4_pnfs_ds_connect() is interrupted by a signal,
nfs4_ff_layout_prepare_ds() records an NFS4ERR_NXIO error for the data
server, sends a LAYOUTERROR to the MDS and may mark the layout for
return. The data server is healthy in this case; only the calling task
was killed.

A bpftrace log of a killed task shows the connect failing with
-ERESTARTSYS, followed by a LAYOUTERROR for a data server that completed
the TCP handshake with the same client microseconds later (time in
microseconds, abridged):

  python3 rpc_create (ret)      1xx.yy.50.179:24009 err=-512
  kworker inet_sock_set_state   :735 -> 1xx.yy.50.179:24009 CLOSE -> SYN_SENT
  swapper inet_sock_set_state   :735 -> 1xx.yy.50.179:24009 SYN_SENT -> ESTABLISHED
  kworker inet_sock_set_state   :735 -> 1xx.yy.50.179:24009 ESTABLISHED -> FIN_WAIT1

  python3 nfs4_pnfs_ds_connect (ret) status=-512
  python3 nfs4_ff_layout_prepare_ds (ret) err=-512
  kworker rpc_request               nfs v4 LAYOUTERROR async task=3/6752
  kworker rpc_stats_latency         LAYOUTERROR backlog=66us rtt=315us exec=421us

Return the error to the caller without reporting a DS failure when the
connect ended with -ERESTARTSYS or -EINTR.

Signed-off-by: Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for 7.3.6. It's a five-line fix that only removes the
false error report. Patch 1/2 of the same series is already in this
tree, and this is the other half. It applies with fuzz 1 and lands in
the right place.

## Phase 1: Commit message forensics
- **1.1** Record: subsystem `pNFS/flexfiles`; verb "don't report"; it
  stops reporting a signal-interrupted data-server (DS) connect as a DS
  failure.
- **1.2** Record: author Tigran Mkrtchyan (DESY, regular pNFS
  contributor); SoB from Anna Schumaker (NFS client maintainer). No
  Fixes:, Reported-by:, Reviewed-by:, Tested-by:, Link: or Cc: stable.
- **1.3** Record: when `nfs4_pnfs_ds_connect()` fails with -ERESTARTSYS
  or -EINTR because the calling task was killed,
  `nfs4_ff_layout_prepare_ds()` still does three things:
  - records an NFS4ERR_NXIO DS error;
  - sends a LAYOUTERROR to the metadata server (MDS);
  - may mark the layout for return.

  A bpftrace capture shows the false LAYOUTERROR going out while the
same DS finishes its TCP handshake microseconds later. The cover letter
describes the real workload: one reader per CPU, killed when a time
budget expires. It says testing was done on 7.3-rc3 and on a RHEL 5.14
backport.
- **1.4** Record: this is a plain bug fix. The client sends false error
  reports to the server.

## Phase 2: Diff analysis
- **2.1** Record: one file, +5/-0, in `nfs4_ff_layout_prepare_ds()`
  only. Surgical.
- **2.2** Record: before, any non-zero connect status fell into
  `noconnect:` and triggered `ff_layout_track_ds_error()`,
  `ff_layout_send_layouterror()` and possibly
  `pnfs_error_mark_layout_for_return()`. After, -ERESTARTSYS and -EINTR
  return `ERR_PTR(status)` directly. The caller gets the same error
  value as before; only the side effects are skipped.
- **2.3** Record: logic/correctness fix in an error path. Signal
  interruption was misclassified as a DS failure.
- **2.4** Record: obviously correct. In 7.3, -EINTR comes from
  `wait_on_bit(..., TASK_KILLABLE)` (`pnfs_nfs.c:780`) and -ERESTARTSYS
  from a killed `rpc_create`. Neither means the DS is broken. A later
  task that isn't killed will still report a real failure, so no real
  errors are lost. Regression risk is negligible.

## Phase 3: Git history
- **3.1** Record: blame shows the unconditional `noconnect:` reporting
  block dates from 3dc147359e3dcd (2016) and 0a156dd58274b0 (2019).
  Since f06bedfa62d57 (v6.17-rc1) the error code is propagated to
  callers. The bug exists in this tree.
- **3.2** Record: no Fixes: tag to follow.
- **3.3** Record: this is patch 2/2 of "make DS connect application
  interrupt resistent". Patch 1/2, upstream fde27289503be ("make pg_init
  retry loops killable"), is already in 7.3.6 as c43eaf4df3bee. Its
  sibling flexfiles fixes (honor `FF_FLAGS_NO_IO_THRU_MDS`, don't read
  or reset to the MDS when the layout forbids it) are also in
  v7.3..HEAD. This patch completes the series here.
- **3.4** Record: the author also wrote f06bedfa62d57 and the sibling
  fixes, so they know this path well.
- **3.5** Record: no code dependencies. Upstream refactors not in 7.3
  (the `mirror_ds` local, the `opnum` argument, the `id_node` argument)
  touch only the surrounding context, not the inserted lines.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig` found the thread at
  `20261010221839.42172-3-tigran.mkrtchyan@desy.de`, v1 only. Read the
  thread via `lei` (4 messages): the cover letter plus the author asking
  for comments on 2026-10-15. No NAKs, no reviewer replies, no explicit
  stable request. Anna applied it as is.
- **4.2** Record: To Trond and Anna (NFS maintainers), Cc linux-nfs and
  Mike Snitzer.
- **4.3** Record: the bug report is the author's own testing at DESY,
  described in the cover letter, with the bpftrace evidence in the
  commit message.
- **4.4** Record: two-patch series; patch 1/2 is already in this tree.
- **4.5** Record: the `lei` search for the subject timed out with
  partial results. None of them mentioned this patch. Stable discussion
  is therefore not fully checked.

## Phase 5: Semantic analysis
- **5.1** Record: `nfs4_ff_layout_prepare_ds()`.
- **5.2** Record: called from `ff_layout_choose_ds_for_read`
  (`flexfilelayout.c:899`), `ff_layout_pg_init_write` (1169),
  `read_pagelist` (2258), `write_pagelist` (2349) and `commit` (2450).
  That covers every flexfiles read, write and commit.
- **5.3** Record: callees are `nfs4_pnfs_ds_connect`,
  `ff_layout_track_ds_error`, `ff_layout_send_layouterror` and
  `pnfs_error_mark_layout_for_return`.
- **5.4** Record: reachable from `read()`/`write()` syscalls on a pNFS
  flexfiles mount whenever a task is killed during DS connect. Callers
  only test `IS_ERR` or `nfs_error_is_fatal()`, and the latter already
  treats -ERESTARTSYS and -EINTR as fatal (`internal.h:972`). Caller
  behaviour is unchanged.
- **5.5** Record: no other instances needed.

## Phase 6: Local tree
- **6.1** Record: the tree is v7.3.6 and the buggy block is at
  `flexfilelayoutdev.c:410-418`.
- **6.2** Record: `git apply --check` fails, but `patch -p1` applies
  with fuzz 1 (offset -36). I checked the result: the hunk lands between
  `goto out; }` and `noconnect:`, exactly as upstream intends.
- **6.3** Record: no equivalent fix is in the tree, and I found no
  follow-up Fixes: against 8c13019a785d6 upstream.

## Phase 7: Subsystem
- **7.1** Record: `fs/nfs` pNFS flexfiles. IMPORTANT tier for HPC and
  storage users (dCache, Hammerspace, etc.).
- **7.2** Record: very active upstream, and stable is already taking
  this author's fixes.

## Phase 8: Impact and risk
- **8.1** Record: users of pNFS flexfiles mounts.
- **8.2** Record: triggered whenever a task is killed while a DS connect
  is in progress. The cover letter's workload does this routinely,
  killing one reader per CPU at once. Any unprivileged user can do it by
  killing their own process.
- **8.3** Record: the client tells the MDS that a healthy DS returned
  NXIO. With fail_return on the write path it also returns the layout.
  What the MDS does with that is server-specific; it may steer I/O away
  from or fence the DS, which can affect other clients. That last part
  is unverified. Severity is MEDIUM: wrong protocol behaviour, not a
  crash.
- **8.4** Record: benefit is moderate, risk is very low, so the ratio
  favours backporting.

## Phase 9: Synthesis
- **For:** real, reproduced misbehaviour backed by trace evidence; a
  tiny and obviously correct change; it completes a series whose patch
  1/2 is already in 7.3.6; maintainer-applied; caller-visible return
  values are unchanged.
- **Against:** not a crash or corruption; the server-side consequences
  depend on the implementation; it needs fuzz to apply.
- **Unresolved:** I couldn't confirm how specific MDS servers react to
  the false LAYOUTERROR, and the stable-list search was incomplete.
- **Stable rules checklist:**
  1. Obviously correct and tested: PASS (author-tested on 7.3-rc3).
  2. Fixes a real bug: PASS.
  3. Important issue: PASS, at medium severity (false DS failure reports
     and layout returns).
  4. Small and contained: PASS (5 lines).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS (fuzz 1, correct placement verified).
- **Exception category:** none.

## Verification
- [Phase 1] Read the full commit, cover letter and follow-up from lore
  via `lei`.
- [Phase 2] Read 7.3's `nfs4_ff_layout_prepare_ds` and
  `nfs4_pnfs_ds_connect`. Confirmed the -EINTR source (TASK_KILLABLE
  `wait_on_bit`) and that the fix only skips side effects.
- [Phase 3] `git blame`: noconnect reporting dates from 2016-2019 and
  the ERR_PTR propagation from f06bedfa62d57 (v6.17-rc1). Confirmed
  c43eaf4df3bee (patch 1/2) is in HEAD.
- [Phase 3] `git log HEAD..8c13019a785d6`: the upstream-only refactors
  touch context only.
- [Phase 4] `b4 dig -a`: single v1 series. Thread contains no review
  comments or NAKs.
- [Phase 5] `git grep` callers. `nfs_error_is_fatal` covers -ERESTARTSYS
  and -EINTR.
- [Phase 6] `patch --dry-run -o`: applies with fuzz 1 at the correct
  spot. `git apply --check` fails on context.
- UNVERIFIED: how specific MDS implementations react to a false NXIO
  LAYOUTERROR; whether stable discussion exists (lei search timed out).

**YES**

 fs/nfs/flexfilelayout/flexfilelayoutdev.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/nfs/flexfilelayout/flexfilelayoutdev.c b/fs/nfs/flexfilelayout/flexfilelayoutdev.c
index f24f5873e51c2..8c167f9d1aa7b 100644
--- a/fs/nfs/flexfilelayout/flexfilelayoutdev.c
+++ b/fs/nfs/flexfilelayout/flexfilelayoutdev.c
@@ -441,6 +441,11 @@ nfs4_ff_layout_prepare_ds(struct pnfs_layout_segment *lseg,
 			mirror_ds->ds_versions[0].wsize = max_payload;
 		goto out;
 	}
+	/* The connect was interrupted by a signal: this is not a DS error */
+	if (status == -ERESTARTSYS || status == -EINTR) {
+		ds = ERR_PTR(status);
+		goto out;
+	}
 noconnect:
 	ff_layout_track_ds_error(FF_LAYOUT_FROM_HDR(lseg->pls_layout),
 				 mirror, dss_id, lseg->pls_range.offset,
-- 
2.53.0

