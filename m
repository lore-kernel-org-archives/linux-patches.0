Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874205;
	b=n643/+8kXKjyZTY7LnLlQcx4AeozNaxUb+JWsTvObo/9i0aimr/JLQsbAtZElt3/bSHx
	 3H0pJIkHI3qEKym+lG97ld9MeHeDKWvwaTez34OJUSSjIvOR3t66torNxZ56hRmmZm5AI
	 QI/i6LgqeMdEpMfzzzBHjYGnyBlL0UXEhEtG1QD4Dm4SkqgcRGfSvFXf/1rjdYvQoCpNU
	 Q+ZV9ydr6ZBSNJKYv1mnC5xFosSmYp86Um8iTZvtR6LiDZ62g2GNx/JzvEr0SuVtFdmms
	 P5/p0x4X8VkMYTrXZNpJfu2RQjNRcoZjf69GCFsmFeH4StzgOtpAusbjEXXMmYfOomg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XO3HEIjJtuZ7twgQAYURcs2JeKjdiALEtL4GTahOs2Y=;
	b=UNyPCxDmeG5KfhdpKZJFidDlhvwwwSycA680k/cbPXNI2foW4NHIDkCwbfhGENrGnE7+
	 UJcpCkEZT4nD7UVNMuZbnmXR2bnZpJa3N8K2kPWsOsWla+8Po6tXt5nX13RhBp2pSuqsI
	 e8SRPKwDl2hQAHF8tjK7LloeqwftDe7149VG21B9KbjoBmVqR4CWs2NjsqDPGrRupLOQA
	 TTtFJKuDfT2XcFnxqMKTId5gVXjEJM+gaxw9Z2YAU1Io9QbuzT1OOdNmD9/+6vnFslC6J
	 4PvShRb7muPHiajVEoGnmW0QD18vl2HipEMUzzrIu6w6vB4bHnM4osdv8C1Q8jhAbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDx664Ij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059C360F566F;
	Mon, 21 Dec 2026 17:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDx664Ij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BDA1F000D9;
	Mon, 21 Dec 2026 17:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874204;
	bh=XO3HEIjJtuZ7twgQAYURcs2JeKjdiALEtL4GTahOs2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RDx664Ij2K4A0ZPVkjgGnOIbqKqvMHkptfo0Sqwfj6hvhBmOiB6TCbWVoeG+qGL83
	 Jeno7e+I1eo1GEMmQQ+qs+OBhb7wAu4RA+Gi39qn3jzgftVXGa8tTWgBYLUZE4ERNd
	 Pw2O5jsCvWGorhdVHFFWP8/GyMjKkV3+8KUf+dc6pC/Arnh9SxaiuzW4qdP9kGMBPx
	 YKnis+N8N0I07AtlkNmpAQc9nhKh1ztX0nX3gxF4k0auFp+Ih2+jH7tr9+rUhjeMsA
	 Ghjj4lLacgg+WOlJKQoDR1FJIlYJiDBK+nAhOKjxJtYSD1acx8LC7q+xOqIfZx5HOh
	 u7Uhs2SXvFU0Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	rostedt@goodmis.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ftrace/selftests: Change non-unique test symbol to init_once
Date: Mon, 21 Dec 2026 11:57:31 -0500
Message-ID: <20261221171316.1184659-536-sashal@kernel.org>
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

From: Alexander Gordeev <agordeev@linux.ibm.com>

[ Upstream commit d4d028a7ae6401ce70825a3eb663f0a2dfc49db6 ]

The name_show symbol is not the best choise, because it often
appears only three times on s390 in kallsyms, with two of them
having module annotations [mdev] and [i2c_core].

Switch to init_once which has many more duplicate instances
all in vmlinux, making it a more reliable non-unique symbol
for testing kprobe registration failure.

Link: https://lore.kernel.org/all/67ac21cd214ec9371276df9ba790e9832cf328d4.1787670777.git.agordeev@linux.ibm.com/

Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Verdict: YES for 7.3.6, which is the tree checked out here

This is a one-line change to a selftest's chosen symbol. It carries no
kernel runtime risk and it brings back coverage that the 7.3 tree lost.
The case is borderline because no crash or test failure is being fixed.
The test was being skipped on s390, and this makes it run again.

### Phase 1: Commit message
- **1.1 Subject:** `ftrace/selftests`. The verb is "Change", and the
  stated intent is to use a symbol that is reliably non-unique in
  vmlinux.
- **1.2 Tags:** the author's SoB (Alexander Gordeev, IBM s390), the
  maintainer's SoB (Masami Hiramatsu, tracing/probes maintainer) and a
  lore `Link:`. There is no Reported-by, Tested-by, Fixes or Cc: stable.
- **1.3 Body:** on s390, `name_show` shows up 3 times in kallsyms, and 2
  of those are module symbols (`[mdev]`, `[i2c_core]`). `init_once` has
  many copies, all in vmlinux.
- **1.4 Hidden fix?** Partly. The cover letter (0/2) says commit
  1870ddcd94b0 "broke registering kprobe on non-unique symbol test - fix
  and improve it". Patch 1/2 is the fix. This commit, 2/2, is the
  "improve" half. Without it the test is skipped on s390.

### Phase 2: Diff
- **2.1** One file, +1/-1: `SYMBOL='name_show'` becomes
  `SYMBOL='init_once'`.
- **2.2/2.3** The test's anchored regex (`... t ${SYMBOL}$`) only counts
  vmlinux symbols. Kernel commit 1870ddcd94b0 made unqualified kprobes
  resolve to vmlinux whenever the name exists there
  (`number_of_same_symbols()`, `kernel/trace/trace_kprobe.c:770-787`).
  So whenever `name_show` is unique in vmlinux the test skips itself.
  With `init_once`, which is a slab constructor passed by pointer and so
  never inlined away, vmlinux holds several copies. The test then really
  checks that registration fails with -EADDRNOTAVAIL.
- **2.4** The fix is obviously correct. It changes only test code, so
  kernel regression risk is zero.

### Phase 3: Git history
- **3.1 Blame:** the `SYMBOL='name_show'` line comes from 03b80ff8023ad
  (v6.6-rc7).
- **3.2 Fixes:** no tag. The behaviour change that caused this is
  1870ddcd94b06 (merged around v7.1), which **is an ancestor of HEAD**.
- **3.3 Related:** d22c3e0088e85 ("Fix unique symbol check", Sven
  Schnelle, v7.3-rc5) is in this tree. It is the same change as the
  series' patch 1/2, and it is what turns the s390 failure into a skip.
- **3.4 Author:** an s390 maintainer. The patch went in through the
  probes maintainer.
- **3.5 Dependencies:** none beyond d22c3e0, which is already in the
  tree. The file's blob in this tree, `07b1177c16344`, matches the
  diff's preimage exactly, so it applies cleanly.

### Phase 4: Mailing list
- `b4 dig` couldn't match the commit SHA. I got the thread with `lei q`
  (5 messages instead).
- Series 0/2 to 2/2 was posted 2026-08-25, followed by a ping on
  2026-09-08.
- Masami replied on 2026-10-13: "Looks good to me. Let me pick this to
  probes/for-next."
- I found no NAKs, objections or stable discussion.

### Phase 5: Code semantics
- Only a test script changes. The kernel path it exercises is
  `validate_module_probe_symbol()` → `number_of_same_symbols()`, reached
  through writes to `kprobe_events`.
- This tree has 30+ `static void init_once()` definitions across 32
  files. Several are always or usually built in: `fs/inode.c`,
  `fs/proc/inode.c`, `fs/aio.c`, `fs/debugfs`, `fs/hugetlbfs`.

### Phase 6: This tree (v7.3.6)
- The test file, the 1870ddcd behaviour and the d22c3e0 regex are all
  present. The patch applies cleanly.
- No equivalent change is already in the tree.

### Phase 7: Subsystem
- The ftrace/kprobe selftests are actively maintained, and CI farms run
  them, including IBM's s390 CI.

### Phase 8: Impact and risk
- **Who is affected:** anyone running ftracetest, mainly on s390 or on
  configs where `name_show` is unique in vmlinux.
- **Failure mode:** test coverage is silently lost. The case reports
  UNSUPPORTED instead of exercising the kernel. Severity is LOW.
- **Risk:** none for the kernel. On x86 the outcome stays PASS.

### Phase 9: Synthesis
**For backporting:**
- The 7.3 kernel behaves as 1870ddcd made it, and the test needs this
  symbol change to keep testing that behaviour.
- The companion regex fix is already here.
- The maintainer reviewed and took it.
- One line, applies cleanly.

**Against:**
- No crash or failing test is fixed. Without it the test is skipped, not
  failed.
- It is the "improve" half of the series.

**Stable rules checklist:**
1. Obviously correct: PASS
2. Real bug: PASS. The test no longer tests anything on s390.
3. Important issue: FAIL. It is a selftest fix, which stable routinely
   accepts.
4. Small: PASS (1 line)
5. No new features: PASS
6. Applies: PASS (preimage blob matches)

**Exception category:** test fix, with zero runtime risk.

Weighing it up, there is no risk and a real benefit: the 7.3.y selftest
keeps checking the non-unique-symbol rejection that 7.3 implements.

### Verification
- [Phase 1] Read the commit message and tags. The cover letter (via `lei
  q`) says the series fixes the breakage from 1870ddcd94b0.
- [Phase 2] Diff is a single-line SYMBOL change. Checked
  `number_of_same_symbols()` in `kernel/trace/trace_kprobe.c:770-787`:
  when vmlinux has the symbol, only vmlinux copies are counted.
- [Phase 3] `git blame` traced the line to 03b80ff8023ad. `git describe
  --contains` puts that commit at v6.6-rc7 and d22c3e0088e85 at
  v7.3-rc5.
- [Phase 3] `git merge-base --is-ancestor 1870ddcd94b06 HEAD` confirmed
  it is in the tree. The tree's blob `07b1177c16344` matches the diff's
  index line.
- [Phase 4] `b4 dig` found no match. `lei q --no-save` returned the
  5-message thread, including the cover letter, Sven's suggestion of
  patch 1/2, the ping and Masami's acceptance.
- [Phase 5] `git grep` found `static void init_once(` in 32 files,
  including `fs/inode.c`, `fs/proc/inode.c`, `fs/aio.c`, `fs/debugfs`
  and `fs/hugetlbfs`.
- [Phase 6] Tree is v7.3.6 (`git describe`, Makefile).
- UNVERIFIED: I did not boot a v7.3.6 kernel to count `init_once` in a
  real `/proc/kallsyms`, or to run the test on s390. The claim that
  init_once has many vmlinux copies rests on the source count above.

**YES**

 .../selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc
index 5b95c7f312f4c..f8e18ea8c268f 100644
--- a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc
@@ -3,7 +3,7 @@
 # description: Test failure of registering kprobe on non unique symbol
 # requires: kprobe_events
 
-SYMBOL='name_show'
+SYMBOL='init_once'
 
 # We skip this test on kernel where SYMBOL is unique or does not exist.
 if [ "$(grep -c -E "[[:alnum:]]+ t ${SYMBOL}\$" /proc/kallsyms)" -le '1' ]; then
-- 
2.53.0

