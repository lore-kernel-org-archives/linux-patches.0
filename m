Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873367;
	b=gOmWwRGIfm3ojT9NYWTwlc0pGXZu3bEvVrGJh772I3hRQ2Nu/60/uZWKDJckJHkR2KNy
	 OvNlHJKA9GEcmFbM4GKKpErE/rPy17iCfDC0RvQK2NJE9JQx7FQ4VUTF1cM2rg3QiLYb+
	 sWYeG71t+VS4dgzGKsY4iJdBPBaYaqgJjDAzRfN4rofJg20xsmKMDnh+lClQ7CyOJV9Ey
	 zZUh6QT2QIzpMC5KrenUnL7d4MOlU6gfpb1DZNKXEmWI8J0fzDIWu7ms8rguRTrPJhGw3
	 72L0Me4kOSwC5LGZTpvINjBCslHMtPjiSqCDhyXavKdJFSvSVSebR54KF8JY3VEV0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=xvhGRZMozdxXi4rZbwLQnmqHmpQLt9ZkobLmbdCXWRI=;
	b=1AJDXLPdKVyzn9av+INmTCorGQRTQVNl0rxIAiuuMF34vpD3wPomG5Z4PBT1gQTp7C3y
	 bOQfkUxzxZL9K0x8mQR7t3S7Y8/aaxr6ua7lepktzQUrW/Wdv4XfkdSWIHAN9oCpJMgBV
	 dupBgbvFkkAaUDWIc61Ug1LaDjI/M8ay1EhuuroFZ4a/pG0YHQfZrrIYQ8r8DJjKREW7I
	 BYRleHMIJ4hECv/e/o81WtXcWCEyILaLgO5gv5xWbm5EW1x9CkbEed1P3YD0hr03MCQzG
	 YaSAZkTEyC70XsnbU7KSrqgdtUA55MpanN0BRyoStvp1l2nzCYvTd0KDvUyioSCm+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iORdxlz4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29F360A2616;
	Mon, 21 Dec 2026 17:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iORdxlz4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE7F1F00AE9;
	Mon, 21 Dec 2026 17:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873367;
	bh=xvhGRZMozdxXi4rZbwLQnmqHmpQLt9ZkobLmbdCXWRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iORdxlz4ebfnk6DLzvxJlVlGBbQDN4HdG4SrULizciV4w+8VVh1hG/isFT/FdY/6M
	 K/yFkwhroTqiIt+1uWj/NduzChkWZp/3p//bUGXh1fHTLjR3ce0K0ArcGDL9u7pDWm
	 rEGxXc8s7vs804vc30CAfzDE141JZ6UQKHp7VTL5RgAfYTKgP2QIfg7/ert7EXsf50
	 73K4x3wbsBCcBHuLs+xTrF1suMTPQ/giQeXaleVQZS9IQ6pIN8yf/aFTKieZv6a1gG
	 8TsStAEimrOLI1wUXwo533boqRH2sl0XVsLcTVw3cWRVUbfLCkULXrknQ/JJp/k/e9
	 g60Bi8nAnerkQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Samuele Mariotti <smariotti@disroot.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/sched_ext: Fix build error in dequeue_remote selftest
Date: Mon, 21 Dec 2026 11:50:08 -0500
Message-ID: <20261221171316.1184659-93-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Samuele Mariotti <smariotti@disroot.org>

[ Upstream commit d1350c523f481769182604d758ecfcdf3597b402 ]

Building the dequeue_remote selftest with newer compilers (e.g., gcc 16)
triggers the following error:

dequeue_remote.c:39:32: error: variable ‘sum’ set but not used

The 'volatile' qualifier prevents the writes from being optimized away,
but does not silence the warning, since 'sum' is indeed only written and
never read.

Consume 'sum' via an empty asm() with a register input constraint, as
already done for the dequeue selftest in commit 3788e3251653
("selftests/sched_ext: Fix build error in dequeue selftest"). This forces
the compiler to keep the accumulated value (preserving the CPU stress loop)
and avoids the build error.

Signed-off-by: Samuele Mariotti <smariotti@disroot.org>
Reviewed-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: d1350c523f48 "selftests/sched_ext: Fix build error
in dequeue_remote selftest", for the v7.3.6 tree

**Verdict: backport it.** On gcc 16, the whole sched_ext selftest suite
in this tree fails to build without this one-line fix. I reproduced the
failure locally, and the patch applies cleanly here.

## Phase 1: Commit message

- **1.1 Subject:** The subsystem is `selftests/sched_ext`. The verb is
  "Fix". The commit fixes a build error in the dequeue_remote selftest.
- **1.2 Tags:**
  - Signed-off-by: Samuele Mariotti (author).
  - Reviewed-by: Kuba Piecuch.
  - Signed-off-by: Tejun Heo (sched_ext maintainer).
  - No Reported-by, Link, or Cc: stable tags.
  - The posted patch carried `Fixes: cc07fae1de5d`. Tejun dropped that
    tag when he applied it.
- **1.3 Body:** With gcc 16, `-Wunused-but-set-variable` fires on the
  `volatile unsigned long sum`, which is written but never read. The
  selftest Makefile treats that as an error. The fix consumes `sum` with
  an empty `asm volatile`, the same way commit 3788e3251653 fixed
  `dequeue.c`.
- **1.4 Hidden fix?** No. It openly says it is a build fix.

## Phase 2: The diff

- **2.1 Scope:** One file,
  `tools/testing/selftests/sched_ext/dequeue_remote.c`, one line added
  in `worker_fn()`. Test code only.
- **2.2 Behaviour:**
  - Before: the compiler flags `sum` as set but unused, and `-Werror`
    turns that into a build failure.
  - After: `asm volatile("" : : "r"(sum))` reads `sum`, so there is no
    warning and the busy loop is still kept.
- **2.3 Bug type:** A build failure on a newer compiler. This is in the
  build-fix exception category.
- **2.4 Quality and risk:** It is an exact copy of the pattern already
  in `dequeue.c`. It emits no instructions and only affects userspace
  selftest code, so the regression risk is essentially zero.

## Phase 3: Git history

- **3.1 Origin of the code:** `dequeue_remote.c` was added by
  cc07fae1de5d ("selftests/sched_ext: Add a test for ops.dequeue() on
  remote local DSQ moves"). `git describe --contains` places it at
  `v7.3-rc7~35^2~1`, so it is in this tree.
- **3.2 Fixes target:** There is no Fixes: tag in the final commit. The
  posted target, cc07fae1de5d, is in v7.3.
- **3.3 File history:** cc07fae1de5d is the only commit that touches
  this file in the tree. The sibling fix 3788e3251653 for `dequeue.c` is
  already here (v7.1-rc4), so `dequeue.c` builds but `dequeue_remote.c`
  does not.
- **3.4 Author:** Samuele Mariotti also has two sched_ext core fixes in
  master. The patch went in through the maintainer, Tejun.
- **3.5 Dependencies:** None. The commit is standalone.

## Phase 4: Mailing list

- **4.1 Thread:** `b4 dig` found a single revision (v1): https://patch.m
  sgid.link/20261012115928.1372317-1-smariotti@disroot.org
  - Kuba Piecuch replied "LGTM" with his Reviewed-by.
  - Tejun applied it to `sched_ext/for-7.4` "with the Fixes tag
    dropped". He gave no reason, and nobody raised an objection or a
    NAK.
- **4.2 Recipients:** Tejun, David Vernet, Andrea Righi, Changwoo Min,
  Shuah Khan, sched-ext, linux-kselftest and LKML were all on the
  thread.
- **4.3 Bug report:** None was filed. The author reported the gcc 16
  error directly in the commit message.
- **4.4 Series:** None. It is a single patch.
- **4.5 Stable list:** A `lei` search of the stable list for
  "dequeue_remote" found nothing.

## Phase 5: Code semantics

- **5.1 Function changed:** `worker_fn()` only.
- **5.2 Callers:** It runs in forked worker processes inside the
  selftest.
- **5.3 Callees:** `now_ms`, `usleep`, `sched_yield`.
- **5.4 Reach:** The Makefile links every test in `auto-test-targets`
  (dequeue_remote among them) into one `runner` binary. If
  `dequeue_remote.o` fails to compile, `runner` cannot be built, so the
  entire sched_ext selftest suite is lost, not just this one test.
- **5.5 Similar patterns:** `dequeue.c` uses the same pattern and was
  already fixed by 3788e3251653. No other `volatile` accumulator in the
  `.c` test files is set-but-unused.

## Phase 6: This tree (v7.3.6)

- **6.1 Code present?** Yes. The tree's blob for the file,
  `f2c1901030de0`, is exactly the "before" version in the upstream diff.
- **6.2 Applies cleanly?** Yes. `git apply --check` passes.
- **6.3 Already fixed here?** No. The upstream fix d1350c523f48 is not
  an ancestor of HEAD; it landed in v7.4-rc1.

## Phase 7: Subsystem

- **7.1 Criticality:** It is sched_ext selftests, which matters for CI
  and test infrastructure only. There is no runtime kernel impact.
- **7.2 Activity:** The selftest directory is actively maintained. It
  has had several recent fixes.

## Phase 8: Impact and risk

- **8.1 Who is affected:** Anyone building the sched_ext selftests for
  this tree with gcc 16, including distro CI, kselftest runs and stable
  test bots. Debian already ships gcc 16.2 (it is on this machine).
- **8.2 Trigger:** Every build of the sched_ext selftests with gcc 16.
  This is deterministic, not timing-dependent.
- **8.3 Severity:** The build fails, and the whole sched_ext selftest
  runner is lost. For test infrastructure that is medium severity.
- **8.4 Benefit vs risk:** The benefit is moderate: the stable tree's
  sched_ext selftests build again on current compilers. The risk is
  close to nil: one asm line in test code that emits no instructions.

## Phase 9: Synthesis

**For backporting:**
- It is a build fix, which is an explicit stable exception.
- I reproduced the gcc 16 failure, and the fix resolves it.
- The buggy file is in v7.3.
- The patch is one line and applies cleanly.
- It was reviewed and applied by the maintainer.
- It matches the sibling fix already in this tree.

**Against backporting:**
- Tejun dropped the Fixes: tag, so the maintainer did not nominate it
  for stable.
- It changes only test code.

**Unresolved:**
- I don't know why the Fixes: tag was dropped. Nobody objected to the
  patch itself, so this does not decide the verdict.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. Reviewed, and I reproduced both
   the failure and the fix with gcc 16.2.
2. Fixes a real bug: PASS. A real build failure.
3. Important issue: PASS, under the build-fix exception.
4. Small and contained: PASS. One line, one file.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Clean apply against an exact blob match.

**Exception category:** Build fix.

**Decision:** In v7.3.6, building the sched_ext selftests with gcc 16
fails, and because all tests share one `runner` binary, the whole suite
becomes unusable. The fix is a one-line copy of a pattern this tree
already uses in `dequeue.c`. It applies cleanly and cannot affect the
runtime kernel.

## Verification

- [Phase 1] Read the commit message: no Fixes, Cc: stable or Reported-by
  tags. Reviewed-by Kuba Piecuch, committed by Tejun Heo.
- [Phase 2] Read the diff: one `asm volatile` line added in
  `worker_fn()`.
- [Phase 3] `git describe --contains cc07fae1de5db` gives
  `v7.3-rc7~35^2~1`, so the file was added before v7.3 and is in this
  tree.
- [Phase 3] `git log -- dequeue_remote.c`: only cc07fae1de5db has
  touched the file.
- [Phase 3] `git show 3788e32516530`: same fix for `dequeue.c`, in
  v7.1-rc4, and `merge-base --is-ancestor` confirms it is in this tree.
- [Phase 3] The upstream commit is d1350c523f481, contained in
  `v7.4-rc1~145^2~14`. `merge-base --is-ancestor` confirms it is not in
  HEAD.
- [Phase 4] `b4 dig -a`: a single v1 at the patch.msgid.link URL above.
- [Phase 4] Saved the thread mbox: Kuba's "LGTM" and Reviewed-by; Tejun
  applied it to for-7.4 "with the Fixes tag dropped"; the original Fixes
  target was cc07fae1de5d; no NAKs.
- [Phase 4] `lei q` on the stable list for "dequeue_remote": no hits.
- [Phase 5] Makefile lines 56 and 164–219: `CFLAGS` includes `-Wall
  -Werror`, and all test objects link into the single
  `$(OUTPUT)/runner`.
- [Phase 5] Grepped the `.c` test files for `volatile`: only `dequeue.c`
  (already fixed) and `dequeue_remote.c` have this pattern.
- [Phase 6] `git describe HEAD` gives v7.3.6, and the Makefile says
  7.3.6.
- [Phase 6] `git rev-parse HEAD:.../dequeue_remote.c` gives
  f2c1901030de0…, which matches the upstream preimage. `git apply
  --check` succeeds.
- [Phase 8] Built a standalone copy of `worker_fn` with gcc 16.2.0 using
  `-O2 -Wall -Werror`. Without the fix it fails with "variable 'sum' set
  but not used [-Werror=unused-but-set-variable=]"; with the fix it
  builds (rc=0).
- I did not run the full sched_ext selftest build in-tree. The
  standalone reproduction plus the Makefile flags cover the claim.

**YES**

 tools/testing/selftests/sched_ext/dequeue_remote.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/sched_ext/dequeue_remote.c b/tools/testing/selftests/sched_ext/dequeue_remote.c
index f2c1901030de0..af344581d5f19 100644
--- a/tools/testing/selftests/sched_ext/dequeue_remote.c
+++ b/tools/testing/selftests/sched_ext/dequeue_remote.c
@@ -43,6 +43,7 @@ static void worker_fn(int id)
 
 		for (j = 0; j < 20000 + id * 1000; j++)
 			sum += j;
+		asm volatile("" : : "r"(sum));
 		if (id & 1)
 			usleep(100);
 		else
-- 
2.53.0

