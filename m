Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875179;
	b=XCbNcUl5flLBmjmiE5cfu/xvfysJAIVHzWqVG1cA4TzzWLk/GB4rOTlROJXZWBNjhZov
	 uWMfqv+0xNaJkRqrNFs2TzxbZi7CTujwsauepHag7wkHTumtLDIUUKxw2Yift4vq3Vjt5
	 pAnrsbXRJ2wr60Mw4yMEcRz6meZiKycB1iDgEYGiDtcoWR0HkyjoE094oqMKqjCG8iWvU
	 gzNbDDzadLDalR0Nonn586V3JOSuLMy79UmicxCafLMTP8RTz1JYtKaTUIdoAVdyZPTr+
	 J5ENR93XcXyYv7I6Mrct55SXJqfJOG0LvVVcy2QvkJg3xOVPXA7BGQekdf09NER/LWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=aMM2rujUDtWazByD+caU3IqVGE3ZACymGu/4NcjgRBY=;
	b=B9o9Aen4s0ETFA+9DUf8+1c8lyvOy9WK72rzYnSl+0PML7YUyYAFpst+A4ASYc3n52yp
	 3THm4hXlaY8f007Z29uuNFzWa+T+ftE1zRp1Hrf/Z2VQdSHk3RZifRZyNtxK7RWkl+q7+
	 T3uq6MPiyS/ZeQ1tetut7aN36Ngc5XEKckogjA5KCXRjjKg5w7xUCFQRwSGElnRlRC/mp
	 7sN5sWmSbQjqINCDzsqW6Zdbfs84Wdw1NLaXT8rDdfCn1GPAGUwqLU33L7+5kOwPXgL0k
	 bYIRTM74FouTpFPue8VraZEYD2TcBN1VjEQhqyuG3N57tyCx0Sotbb+6nJu0oKi4i7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su+b7EYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89057606AB1B;
	Mon, 21 Dec 2026 17:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su+b7EYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682B31F000DA;
	Mon, 21 Dec 2026 17:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875179;
	bh=aMM2rujUDtWazByD+caU3IqVGE3ZACymGu/4NcjgRBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Su+b7EYMqBHITpN37+TjsUAMU1CNONjGpntVN45wHn/F71YlysTMp3AYHMSGjusQ9
	 +T+VTUGo4/hxobVKPtfy6uw92FoU1DQlGWlFgVMMs1M/bhYa4Zp2SBSeQPx8Ee6kVQ
	 ccWXQo2/QP7uVGRlcc0AJ7zULWpI8RoG1faDMuD0zDs/YSCd0Fpos5zeB5VueNkV5d
	 tUf8jUuJz2R/33jqB9cDPCxPODA8YyFlfTXlOiPv5hxxS6WnpMSESMLAdVRhvYlg7g
	 JTiz+k3cm+1pvoUOWomEc/iv0/03fSER+xSSrttVhWt7BYDK1IzeO1mfB53mPw97fd
	 v1c3DtXwQc0zQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: ublk: stop a batch thread when PREP_IO_CMDS fails
Date: Mon, 21 Dec 2026 12:06:40 -0500
Message-ID: <20261221171316.1184659-1085-sashal@kernel.org>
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

From: Ming Lei <tom.leiming@gmail.com>

[ Upstream commit 9703575564aa7c74d6746e4ed2d3f8a99af7590c ]

Since STOP_DEV turns the server away until it closes /dev/ublkcN,
UBLK_U_IO_PREP_IO_CMDS can complete with UBLK_IO_RES_ABORT when it
races STOP_DEV. kublk asserts that PREP succeeds, so the daemon aborts
before it reports to `kublk add`, which then waits for the start event
forever.

Stop the thread like a failed FETCH_IO_CMDS does. The daemon's
START_DEV then fails, and `kublk add` gets the error.

Reported-by: Josef Bacik <josef@toxicpanda.com>
Closes: https://lore.kernel.org/linux-block/63d8149c093169706e7478e779116b61.josef@toxicpanda.com/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261011063555.1142277-11-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The commit should go to 7.3.y. It keeps the `kublk` batch server in the
selftests working with a kernel change that 7.3.6 already has, and the
patch applies cleanly here.

The kernel change is upstream c8b349f9daf6d ("ublk: let STOP_DEV cancel
the server's commands before its release"), carried in this tree as
301e34ccf9a63. With it, a `UBLK_U_IO_PREP_IO_CMDS` that races STOP_DEV
completes with `UBLK_IO_RES_ABORT`. The batch server in this tree still
asserts that PREP succeeds, so the daemon aborts and `kublk add -b`
waits forever.

## Phase 1: Commit message

**Step 1.1.** Subsystem: `selftests: ublk:`. Verb: "stop". It makes a
batch I/O thread stop cleanly when PREP_IO_CMDS fails, instead of
asserting.
Record: [selftests/ublk] [stop] [handle a PREP_IO_CMDS abort without
killing the daemon]

**Step 1.2.** Tags:
- Reported-by: Josef Bacik
- Closes: lore link to Josef's test report on v1 of the series
- Signed-off-by: Ming Lei (author, listed as a ublk maintainer at
  `MAINTAINERS:27950`) and Jens Axboe (block maintainer)
- Link: patch.msgid.link/20261011063555.1142277-11, which is patch 10/12
  of v3
- No Fixes:, no Cc: stable, no Tested-by on this patch

Record: one real reporter; maintainer author; merged through the block
tree.

**Step 1.3.** STOP_DEV now turns the server away until it closes
`/dev/ublkcN`. A PREP that races it gets ABORT. kublk asserts PREP
success, so the daemon dies before signalling `kublk add`, which then
blocks forever. The fix stops the thread the way a failed FETCH_IO_CMDS
already does. START_DEV then fails and `kublk add` reports the error.
Record: [the test server can't handle new kernel behaviour] [the `kublk
add` parent hangs forever] [no versions named] [cause: an assert on
`cqe->res == 0`]

**Step 1.4.** Not a hidden fix. The message says plainly what it fixes.
Record: an explicit fix for a hang in the test tool.

## Phase 2: Diff analysis

**Step 2.1.** One file, `tools/testing/selftests/ublk/batch.c`, +10/−3,
one function: `ublk_batch_compl_commit_cmd()`.
Record: a small fix in one file, selftests only.

**Step 2.2.**
- Before: a PREP CQE ran `ublk_assert(cqe->res == 0)`. Any negative
  result called `assert()`, which aborts the daemon.
- After: a negative result logs a debug line and sets
  `UBLKS_T_STOPPING`. Otherwise the same assert runs.
- The COMMIT branch and the `else` branch are unchanged.
  `ublk_free_commit_buf()` still runs on every path.

Record: an assert-abort becomes a graceful thread stop on the error
path.

**Step 2.3.** Category (g), logic/error handling: the test server didn't
handle an error result that the kernel can now return.

**Step 2.4.** The fix is obviously correct. It copies the existing FETCH
failure handling (`t->state |= UBLKS_T_STOPPING` in
`ublk_batch_compl_cmd()`). `ublk_thread_is_done()` (`kublk.c:889`) then
ends the loop once nothing is in flight. It changes no kernel code, so
stable kernel users carry no regression risk.

## Phase 3: Git history

**Step 3.1.** Blame: the assert came with d468930a019df ("selftests:
ublk: handle UBLK_U_IO_PREP_IO_CMDS"), merged for v7.0, so it is in this
tree. The assert was harmless until the kernel started returning ABORT
for PREP.

**Step 3.2.** No Fixes: tag. The real trigger is c8b349f9daf6d (patch
7/12, Cc: stable). It is in this tree as 301e34ccf9a63 and adds
`UB_STATE_STOPPING`:
- `__ublk_fetch()` returns `UBLK_IO_RES_ABORT` while it is set
  (`ublk_drv.c:3356`).
- Batch PREP goes through `__ublk_fetch()` via `ublk_batch_prep_io()`
  (`ublk_drv.c:3813`).
- START_DEV returns -EBUSY while it is set (`ublk_drv.c:4657`).

**Step 3.3.** Of the 12-patch series, 7.3.y already has patches 1–7 and
12. Patches 8 (refuse to go live), 9 (move control helpers to ctrl.c),
10 (this one) and 11 (the new race test) are missing. Patch 10 does not
depend on patch 9: `git apply --check` succeeds on this tree.

**Step 3.4.** Ming Lei maintains ublk and wrote both this fix and the
kernel change.

**Step 3.5.** It needs no other commit. Everything it uses exists here:
`UBLKS_T_STOPPING` (`kublk.h:250`), `ublk_dbg`, `UBLK_DBG_IO_CMD`
(`utils.h:87`). It can be applied on its own.

## Phase 4: Mailing list

**Step 4.1.**
- `b4 dig` found v1 (Josef's 4-patch set), v2 (11 patches) and v3 (12
  patches). The applied version is v3 10/12.
- Jens applied all 12 on 2026-10-15.
- Changelog for v2: "kublk: stop a batch thread when PREP_IO_CMDS is
  aborted, instead of asserting and leaving `kublk add` waiting forever
  (Josef)".
- No NAKs. No stable nomination for this patch specifically.

**Step 4.2.** Posted to linux-block and handled by Jens. Reviewed in
practice by Josef.

**Step 4.3.** Josef's report (2026-10-05, the Closes: link) ran the
series with KASAN and lockdep. His point 1: with the STOPPING check, a
batch PREP racing STOP_DEV completes with -ENODEV. kublk asserts, the
daemon aborts before writing the start eventfd, and the parent of `kublk
add` hangs in `eventfd_read()` forever. His ADD vs STOP_DEV/DEL_DEV race
script "hangs on the first or second iteration with -b". He gave his
Tested-by "with kublk fixed for 1". So the reporter made the kublk fix a
condition of testing the kernel change.

**Step 4.4.** This is one patch of the series. The parts of the series
it depends on (patch 7) are already in this tree.

**Step 4.5.** A lore search found only v2, v3 and the 7.4 pull. Nothing
on the stable list.

## Phase 5: Code semantics

**Steps 5.1–5.3.**
- Call chain: `ublk_batch_compl_commit_cmd()` ← `ublk_batch_compl_cmd()`
  ← CQE reaping in each kublk I/O thread, during batch-mode setup and
  I/O.
- The thread posts `ready` before PREP (`kublk.c:1081`). The main thread
  then calls START_DEV.
- With the fix, START_DEV gets -EBUSY, the code goes to `fail_start`,
  and the parent receives the error.

**Step 5.4.** You reach it by running `kublk add -b` while a
STOP_DEV/`kublk del` is issued at the same moment. The test suite itself
is the only user.

**Step 5.5.** It matches the existing FETCH failure handling in the same
file.

## Phase 6: This tree (v7.3.6)

**Step 6.1.**
- `git describe` gives v7.3.6.
- The buggy assert is present.
- The kernel behaviour that triggers it is present via 301e34ccf9a63.
- So this tree has the mismatch.

**Step 6.2.** It applies cleanly (`git apply --check` passes).

**Step 6.3.** No other fix for this is in the tree.

## Phase 7: Subsystem

**Step 7.1.** Selftests for ublk (block). This is peripheral; it only
matters to people running the ublk selftests or kublk.

**Step 7.2.** Very active: 13 ublk commits in 7.3.y since v7.3.

## Phase 8: Impact and risk

**Step 8.1.** Affects people running the ublk selftests or kublk in
batch mode on 7.3.y.

**Step 8.2.** Trigger: STOP_DEV racing a batch-mode `kublk add`. It is
timing-dependent, but Josef hit it in one or two iterations. No test in
7.3.y does this race explicitly (patch 11, which adds that test mode,
isn't here). It needs privileges for ublk control.

**Step 8.3.**
- Failure: the test daemon aborts and the controlling `kublk add` hangs
  forever, which also leaves the test harness stuck.
- Severity: MEDIUM. It is a test-infrastructure hang, not a kernel
  crash.

**Step 8.4.** The benefit is small but real: it keeps the selftest tool
in this tree matching the kernel behaviour this tree ships. The risk is
essentially zero, because no kernel code changes and the patch is 10
lines in a selftest. The ratio is favourable.

## Phase 9: Decision

**Step 9.1.**
- For:
  - It fixes a hang in kublk that only exists because a Cc: stable
    kernel fix (c8b349f9daf6d) was backported to this tree.
  - The reporter required it alongside that kernel fix.
  - It is tiny, copies an existing pattern, applies cleanly and needs
    nothing else.
  - It touches no kernel code.
- Against:
  - Test-only.
  - Needs a deliberate STOP_DEV-vs-add race; no in-tree 7.3.y test does
    that race.
- Unresolved: I did not run the selftests on 7.3.6.

**Step 9.2.**
1. Obviously correct: PASS. It is the same pattern as the FETCH failure
   path.
2. Real bug: PASS. Josef reproduced the hang.
3. Important: PASS as a selftest fix. It is a permanent hang of the test
   tool after a stable kernel change; it is not a kernel crash.
4. Small: PASS (+10/−3, one file).
5. No new features: PASS.
6. Applies to this tree: PASS.

**Step 9.3.** It is in the selftest-fix category: it keeps the in-tree
selftests in step with kernel behaviour backported to this tree.

**Step 9.4.** YES.

## Verification
- [Phase 1] Read the full commit (9703575564aa7 in origin/master,
  v7.4-rc5) and its tags.
- [Phase 2] Diff touches only `ublk_batch_compl_commit_cmd()`. Confirmed
  `ublk_assert` calls `assert()` (`utils.h:125`), and FETCH failures
  already set `UBLKS_T_STOPPING`.
- [Phase 3] Blame on the assert gives d468930a019df (for-7.0 merge).
  `git log v7.3..HEAD` shows 301e34ccf9a63 = upstream c8b349f9daf6d is
  in 7.3.y. Commits 7bf71ecab1c22, cdf6e5de86a91 and bcab0b98566b8 are
  not in it.
- [Phase 3] Kernel side in this tree: `__ublk_fetch()` returns ABORT on
  STOPPING (`ublk_drv.c:3356`), batch PREP calls it (`ublk_drv.c:3813`),
  START_DEV returns -EBUSY on STOPPING (`ublk_drv.c:4657`).
- [Phase 4] `b4 dig -a`: v1/v2/v3 found. Saved and read the v3 thread:
  cover letter, patch 10, and Jens's "Applied" mail listing all 12 SHAs.
- [Phase 4] `lei q` fetched Josef's Closes: message, describing the
  assert, the abort and `kublk add` stuck in `eventfd_read()`. His
  Tested-by was conditional on the kublk fix.
- [Phase 4] `lei q` on the subject found only v2, v3 and the 7.4 pull.
  No stable-list discussion.
- [Phase 5] Read `__ublk_io_handler_fn()`, `ublk_thread_is_done()` and
  the START_DEV failure path in `kublk.c` to confirm the clean-stop
  flow.
- [Phase 6] `git apply --check` of the upstream diff on v7.3.6 succeeds.
- [Phase 6] grep of the 7.3.y test scripts: no test races STOP_DEV
  against `add -b`.
- UNVERIFIED: did not build or run the ublk selftests on this tree.

**YES**

 tools/testing/selftests/ublk/batch.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/ublk/batch.c b/tools/testing/selftests/ublk/batch.c
index 00957d55c4494..625a9c32a80b1 100644
--- a/tools/testing/selftests/ublk/batch.c
+++ b/tools/testing/selftests/ublk/batch.c
@@ -410,9 +410,16 @@ static void ublk_batch_compl_commit_cmd(struct ublk_thread *t,
 {
 	unsigned short buf_idx = user_data_to_tag(cqe->user_data);
 
-	if (op == _IOC_NR(UBLK_U_IO_PREP_IO_CMDS))
-		ublk_assert(cqe->res == 0);
-	else if (op == _IOC_NR(UBLK_U_IO_COMMIT_IO_CMDS)) {
+	if (op == _IOC_NR(UBLK_U_IO_PREP_IO_CMDS)) {
+		/* e.g. UBLK_IO_RES_ABORT after STOP_DEV: stop like a FETCH */
+		if (cqe->res < 0) {
+			ublk_dbg(UBLK_DBG_IO_CMD, "%s: prep failed %d\n",
+				 __func__, cqe->res);
+			t->state |= UBLKS_T_STOPPING;
+		} else {
+			ublk_assert(cqe->res == 0);
+		}
+	} else if (op == _IOC_NR(UBLK_U_IO_COMMIT_IO_CMDS)) {
 		int nr_elem = user_data_to_tgt_data(cqe->user_data);
 
 		ublk_assert(cqe->res == t->commit_buf_elem_size * nr_elem);
-- 
2.53.0

