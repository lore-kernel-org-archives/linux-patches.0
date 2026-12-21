Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873540;
	b=eBZ6MzyFc2hitAtefx7ggZ20OmeatwCEdHZmt1wCn3voYSji5TtkrmHSXZUmvUboiCFh
	 TIclUke/u069oe2Gm2v5jsGpG/XqE9dnDpIt3OleK8IZcz+EQAEawAfYk5D3D2++DATPP
	 +4E1nD6WGuaBW/YexgnEUreyPwUS4VZtZ+AFyhYTjOOCg/whRM5mENRdmwenLnsUZqSf6
	 B2XcTkNPsx3V12/YRXWc722z5wfOlMNjqoj4aufjkAPw6hKvakI1VPRQHd0ntQm1wnirP
	 F2yNLWY1Pemby2O9QAMwMXES1LZHOjirx/97zHyPTydnnQYKRhHc/zcwzY7gsyjufxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QT/nSwgUKIRM5su3HlCllDhbMnnp3n3hd7kqDquSXG0=;
	b=0ICg0G/6blJGWgG/+iC01q2qntV3Ii7NQA+OlSBT5CTHjSFH7esqL3i0KNnajxG9XzO8
	 fYSKMeEu487Y3VXuBkrJREXkpAHbKN8gDV8wMHymvWtH+WLbsy6SfwMWIbpMioWQ5JFZz
	 mZiWDXADImuEXIXkuQ/6JW5nUMmpsEOROypj7SQcngf0ySnkE34I85ZI8s83UP04YOhTs
	 iNpZACafjEmfhEMXA/rEvXKlhtlPcPJLvL7bOQfTdRsUH5JOmLVLIxOVdGL8fe3tYImpY
	 So9dS+m98dIHZFd2adUjzNqnEA9qrPMDucdbgZdzijSDVm9tnciWcY0Hr4tNcx2Ef5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YylEgWYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F2A607351A;
	Mon, 21 Dec 2026 17:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YylEgWYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8191F008B3;
	Mon, 21 Dec 2026 17:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873540;
	bh=QT/nSwgUKIRM5su3HlCllDhbMnnp3n3hd7kqDquSXG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YylEgWYVZUNZzVHXnauIVjH32ywB78Eroym7bmH+7ewJ/nDXunNY+c1+pkFRWhlxZ
	 0OZgkfLePLB+dObx2hPMtCI+q5i0XmHz4+pYlG0piNv30SMbH+FAp5fBWEx2tAwmbL
	 93uij9jNYay0btMQpwBNe3CPAJuG0iCTiyOhQlb4hccpMl3ekVwYbeNlvSuK3pTChH
	 nmUUJEOqvpy1UpwYgUSKfj3D6cy0TpKYo23c1OeZurgmIf4iGkDhnJ0vRKNjJ5CK/N
	 YqC9OqpYy69Q+JR8H/T9QUDyGdBX8x+h5EEakr+y/W75dLLJZ2G+e6VFGE973AmzuZ
	 rKij1m4L6qjcg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Khorenko <khorenko@virtuozzo.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeelb@google.com,
	lizefan.x@bytedance.com,
	shuah@kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests: cgroup: skip test_memcg_sock under cgroup.memory=nosocket
Date: Mon, 21 Dec 2026 11:51:40 -0500
Message-ID: <20261221171316.1184659-185-sashal@kernel.org>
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

From: Konstantin Khorenko <khorenko@virtuozzo.com>

[ Upstream commit 216a983640bce942e25c62e9d2f901dfba888cca ]

With cgroup.memory=nosocket the memory controller does not charge
socket memory, so the "sock " entry of memory.stat stays 0 and
memory.current moves only by the kernel objects accept() allocates.
tcp_client() then passes on 0 == 0 without having checked any
accounting, or fails if those objects took a fresh charge batch.

Look for nosocket among the cgroup.memory= options on the kernel command
line and skip the test there.

Assisted-by: LLM
Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: selftests: cgroup: skip test_memcg_sock under
cgroup.memory=nosocket (upstream 216a983640bce)

### Phase 1: Commit message
- **1.1** Subsystem is `selftests: cgroup` (memcg). Verb is "skip". The
  commit makes the memcg socket-accounting test skip itself when socket
  accounting is turned off at boot.
- **1.2** Tags: `Assisted-by: LLM`, SoB from the author (Konstantin
  Khorenko, Virtuozzo), SoB from Tejun Heo (cgroup maintainer, who
  applied it). There is no Reported-by, Tested-by, Link, Fixes or Cc:
  stable.
- **1.3** Booting with `cgroup.memory=nosocket` turns off socket
  charging, so the `sock` entry in memory.stat stays 0. `tcp_client()`
  then either passes on 0 == 0 without checking anything, or fails if
  accept()'s kernel objects take a fresh charge batch. So the test is
  either a false pass or a false failure.
- **1.4** This is a hidden bug fix, but only in the test: it removes a
  spurious failure in a configuration the test cannot handle. It does
  not fix a kernel bug.

### Phase 2: Diff
- **2.1** One file, +21 lines: a new helper `memcg_sockets_disabled()`
  and a 2-line early return in `test_memcg_sock()`.
- **2.2** The helper reads `/proc/cmdline` and checks every
  `cgroup.memory=` option for `nosocket` within that option's token. If
  it finds one, the test returns `KSFT_SKIP` before allocating anything.
- **2.3** Category: test logic correctness (false fail/pass caused by a
  kernel config the test doesn't account for).
- **2.4** The fix is obviously correct. The early return happens before
  `memcg` is allocated, so nothing leaks. `read_text()` NUL-terminates
  the buffer, and `strchrnul` is covered by `_GNU_SOURCE`, which the
  file already defines. Kernel runtime risk is zero.

### Phase 3: Git history
- **3.1** `test_memcg_sock` was added by 5f8f019380b86f (Mike Rapoport,
  v4.18), so the problem exists in every tree since then.
- **3.2** No Fixes: tag.
- **3.3** It is patch 1/2. Patch 2/2 (eb69e955de7bd) is a separate,
  larger rework of the flush timing, and patch 1 does not depend on it.
  The tree already has the sibling skip fix 2d028f3e4bbbf (EAFNOSUPPORT
  skip), plus c774ec8f0a5d0 and 0c893d170ff8e.
- **3.4** The author works at Virtuozzo and has other selftest fixes
  upstream. The patch went through the cgroup maintainer.
- **3.5** No prerequisites. `BUF_SIZE` (6e9f5c2eecd10) and `read_text()`
  are both in v7.3.6.

### Phase 4: Mailing list
- **4.1** `b4 dig` found one revision, v1 [PATCH 1/2], posted
  2026-10-12. The cover letter is "fix the flaky and vacuous
  test_memcg_sock". Tejun replied "Applied 1-2 to cgroup/for-7.4" the
  same day.
- **4.2** Recipients were Tejun, Michal Koutný, Shakeel Butt, Johannes
  Weiner, Hocko, Roman Gushchin, Muchun Song, Shuah Khan, and the
  cgroups, linux-mm and linux-kselftest lists.
- **4.3** No bug report is linked.
- **4.4** The series has two patches, and this one stands alone.
- **4.5** A lei search turned up no stable-specific discussion. The
  series went upstream in the v7.4 cgroup pull.

### Phase 5: Semantics
- **5.1–5.4** The only change is the new `memcg_sockets_disabled()`
  helper and its call from `test_memcg_sock()`. No kernel code is
  touched. On the kernel side, `mm/memcontrol.c:4281` and
  `mm/memcontrol.c:4413` only enable socket accounting when
  `!cgroup_memory_nosocket`, and `nosocket` is parsed at
  `mm/memcontrol.c:5736`. That confirms the premise: with `nosocket`,
  `sock` stays 0.
- **5.5** This follows the existing EAFNOSUPPORT skip pattern in the
  same test.

### Phase 6: Local tree (v7.3.6)
- **6.1** The test code and the `nosocket` option are both present.
- **6.2** `git apply --check` passes. The patched file also compiles
  (`-fsyntax-only` with `-O2 -D_FORTIFY_SOURCE=3`).
- **6.3** No equivalent fix is in the tree.

### Phase 7: Subsystem
- **7.1** This is kselftest for cgroup/memcg. It is peripheral to kernel
  runtime but matters to the CI systems that test stable kernels.
- **7.2** The test file sees active fixing in 7.3/7.4.

### Phase 8: Impact and risk
- **8.1–8.2** It affects anyone running the cgroup kselftests on a
  kernel booted with `cgroup.memory=nosocket`.
- **8.3** The failure is a false failure or vacuous pass in the test.
  Severity is LOW, but it produces CI noise on stable kernels.
- **8.4** Benefit is small: correct test results in that config. Risk is
  effectively zero, since the change is test-only, 21 lines, and returns
  early.

### Phase 9: Synthesis
- **For:**
  - It removes a real false failure / vacuous pass in a stable-tested
    selftest.
  - The patch is tiny and self-contained, applies cleanly and compiles.
  - The cgroup maintainer applied it.
  - There is direct precedent: the sibling skip fix for the same test
    (2d028f3e4bbbf) was backported to 6.18.y (2fdb6c1e743d2) and 6.12.y
    (a52f3a289fdee). Two other cgroup selftest fixes from the same
    period were backported too.
- **Against:** It is not a kernel bug fix. It only matters with an
  uncommon boot option. Tejun queued it for for-7.4 rather than
  for-7.3-fixes.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Fixes a real bug: PASS, in the test.
  3. Important issue: FAIL in the strict sense; it falls under the
     accepted selftest-fix category.
  4. Small and contained: PASS (+21 lines).
  5. No new features: PASS (test-only).
  6. Applies to the local tree: PASS (clean apply, compile verified).
- **Exception category:** test/selftest fix, which stable routinely
  takes.

Verification:
- [Phase 1] `git show 216a983640bce`: tags are Assisted-by plus the two
  SoBs (author, Tejun Heo); no Reported-by, Link or Fixes.
- [Phase 2] Diff: +21 lines in `test_memcontrol.c`, one new helper and
  an early `KSFT_SKIP` before any allocation.
- [Phase 2] `read_text()` in `lib/cgroup_util.c`: NUL-terminates and
  returns the length or -errno.
- [Phase 3] `git blame`: `test_memcg_sock` came from 5f8f019380b86f
  (v4.18).
- [Phase 3] `git merge-base --is-ancestor 6e9f5c2eecd10 HEAD`: the
  BUF_SIZE rename is in v7.3.6.
- [Phase 3] `git log origin/master`: patch 2/2 is eb69e955de7bd, a
  separate commit.
- [Phase 4] `b4 dig -a`: single v1. Thread mbox shows Tejun's "Applied
  1-2 to cgroup/for-7.4".
- [Phase 4] lei search: no stable-specific discussion; the v7.4 cgroup
  pull contains it.
- [Phase 5] `mm/memcontrol.c` lines 4281/4413/5736: `nosocket` turns off
  socket accounting.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check`: clean.
  Scratch compile with fortify: OK.
- [Phase 6] `git log stable/linux-6.18.y` / `stable/linux-6.12.y`: the
  sibling EAFNOSUPPORT skip and two other cgroup selftest fixes were
  backported (precedent).
- UNVERIFIED: I did not run the test on a `nosocket`-booted kernel to
  watch the false failure happen.

**Conclusion:** This is a small, zero-risk selftest fix that stops the
memcg socket test from producing a false or meaningless result under
`cgroup.memory=nosocket`. It is standalone, applies and builds on 7.3.6,
and matches selftest fixes stable has already taken for the same test.

**YES**

 .../selftests/cgroup/test_memcontrol.c        | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 047d487f6dd57..6a969b4366478 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1379,6 +1379,24 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	return ret;
 }
 
+static bool memcg_sockets_disabled(void)
+{
+	char buf[4 * BUF_SIZE], *opt;
+
+	if (read_text("/proc/cmdline", buf, sizeof(buf)) <= 0)
+		return false;
+
+	for (opt = strstr(buf, "cgroup.memory="); opt;
+	     opt = strstr(opt + 1, "cgroup.memory=")) {
+		char *end = strchrnul(opt, ' ');
+		char *ns = strstr(opt, "nosocket");
+
+		if (ns && ns < end)
+			return true;
+	}
+	return false;
+}
+
 /*
  * This test checks socket memory accounting.
  * The test forks a TCP server listens on a random port between 1000
@@ -1394,6 +1412,9 @@ static int test_memcg_sock(const char *root)
 	char *memcg;
 	long sock_post = -1;
 
+	if (memcg_sockets_disabled())
+		return KSFT_SKIP;
+
 	memcg = cg_name(root, "memcg_test");
 	if (!memcg)
 		goto cleanup;
-- 
2.53.0

