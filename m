Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873899;
	b=QOyjdmTGCItuCQxamgYaAfxBcXhPlGOc4wyjxXzpEQ8uWpDPfIDn2cPQ4qo3Ya+Z9fa3
	 Hy45IF3uo0mAqIpcCahgrN6Rk+zDldQi7ptzkTa804RMSlPOuZ4hrFk55syMSeVrYZqPT
	 Vz/9L0hDulsuYdzwQoWDXnrViAS7brT+9GPJER4NhWwmHUSaB3ijCif4Ew5SxbSrkcahM
	 tKJuebIy3wrbj//RB1vasSStanqcFwk+cASwOtcwgNlCgLqf60VtMvEKFzgit9uzAlYVj
	 YH+agj5dqxi87ryP0v6RyVXn9r2xeh2f3eXmphEaH3E17TSNgeXfqF6AiRFHWlApDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6ooW73HkM4mtokeGMaJANF5R8t7khHLXqZBsRHSQnZc=;
	b=PLovCA1zMhsZ+jsL768mGRjEcaNJ3Kyx87yz+3wsjl4mWbZ2ZE1X0T7AemXqBhV/X6Rz
	 hXUVnxatmUdatKUzKb8DDcr3fIsJDd7RzrnDyCGG7qdDEmquVOJolgeXTb85P9xZ6cPpg
	 Mei5ATWNVMiXp5PVxF12MaWk3OAMZr2Hhgc4AOy1oGP4oGIe74ZtlWw3FDNbyTJxrb5Tx
	 fRE3Hb55HEaIvfbG1GLAo4TbkNkw5tPPv5NdMWThWPUxu3+pcgVISJvX2dHZujMdp3gXu
	 tGliGXGFRPtojF2Oq24E0ZmOx16AQ11Me/62MVU4HUa0/H8jt4I63XPxIMYiXMLpFIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RStAqoI7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDA66073B56;
	Mon, 21 Dec 2026 17:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RStAqoI7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C1B1F008B3;
	Mon, 21 Dec 2026 17:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873899;
	bh=6ooW73HkM4mtokeGMaJANF5R8t7khHLXqZBsRHSQnZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RStAqoI7lyZqCOSD4wnj/hfb9Oqm0CumjLXEzVjhdpflEP6kPDVtUQAhLNF1riI1d
	 uwAhW5u9GgLzz5xVQlz8+40QZFdfrAHDvlK7hueHPh66opcZd1AW7TSdVmZIHISQDT
	 2UdqxHyr/Wu9G4Wjr0dBFXpbXQnBMyK1lwTA+Qb6xmOgjJuloiZtwJplSyPSucV0R7
	 0wZMijHFt0PgZ13iIZLrb+uWtoXsirjQ/zoXJw4gdL94KT2CI81AXAJCAaZLWme6Jl
	 L4djluu+NiyRgyEAb3IbyPe9MOLn754XIx73ZJsLJfwU//iCw6G6idGnxaDr+3YT1q
	 BBk4khMZj3mFQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Waiman Long <longman@redhat.com>,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lizefan.x@bytedance.com,
	hannes@cmpxchg.org,
	shuah@kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/cgroup: Add tests for isolcpus housekeeping check
Date: Mon, 21 Dec 2026 11:54:55 -0500
Message-ID: <20261221171316.1184659-380-sashal@kernel.org>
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

From: Waiman Long <longman@redhat.com>

[ Upstream commit 1f14d20bf330c8968f32b2d9eb1df90e47c33ca0 ]

Whenever a partition is enabled or the cpumask of a valid partition
changes, a housekeeping check will be performed to ensure that the
change won't violate the imposed housekeeping constraints. One of the
constraints is that a boot-time isolated CPU will not be used to form
a non-isolated root partition. This requires the presence of boot-time
isolated CPUs when a test is run.

The test_cpuset_prs.sh test script is now updated to run a set a
special housekeeping check tests that will only be run if a suitable
boot-time isolated CPU is present. This will enable us to detect bugs
or regressions in the housekeeping checking code though a "isolcpus="
boot parameter with CPUs beyond CPU 8 must be present.

This patch also includes a minor fix to the REMOTE_TEST_MATRIX to avoid
test failure when the -v option is used.

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
Signed-off-by: Waiman Long <longman@redhat.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: selftests/cgroup: Add tests for isolcpus housekeeping check
(upstream 1f14d20bf330c)

**Tree:** v7.3.6 (`git describe HEAD`, Makefile 7.3.6).

### Phase 1: Commit message
- **1.1 Subject.** Record: [selftests/cgroup] [add] adds tests for the
  cpuset housekeeping check that applies when boot-time isolcpus are
  present.
- **1.2 Tags.** Record: Reviewed-by Guopeng Zhang; SoB Waiman Long
  (cpuset maintainer) and Tejun Heo (cgroup maintainer). There is no
  Fixes:, Reported-by:, Cc: stable or Link: tag.
- **1.3 Body.** Record: the patch adds a test matrix
  (`ISOLCPUS_TEST_MATRIX`) that runs only when a boot isolated CPU above
  CPU 8 exists. It also carries a "minor fix to the REMOTE_TEST_MATRIX
  to avoid test failure when the -v option is used". No kernel bug is
  described.
- **1.4 Hidden fix?** Record: only partly. The REMOTE_TEST_MATRIX change
  fixes the test, not the kernel. Everything else is new test coverage.

### Phase 2: Diff
- **2.1 Scope.** Record: one file,
  `tools/testing/selftests/cgroup/test_cpuset_prs.sh`, +98/-22. The
  changes are:
  - the BOOT_ISOLCPUS detection
  - a new `set_cpus()` helper
  - `run_state_test()`
  - the new matrix
  - one REMOTE_TEST_MATRIX entry
- **2.2 Flow.**
  - BOOT_ISOLCPUS is now read from `/sys/devices/system/cpu/isolated`
    instead of `cpuset.cpus.isolated`. The test is skipped if the
    current isolated set does not match the boot set.
  - The `I` placeholder in C/X/CX commands and in ECPUS is replaced with
    the first boot isolated CPU.
  - `run_state_test` returns early for the isolcpus matrix when no
    suitable boot isolated CPU exists.
  - REMOTE entry changes from `C1-4:P1 … p1:4` to `C1-5:P1 … p1:4-5`.
- **2.3 Mechanism.** Record: test infrastructure plus a correction to
  one test case. No kernel code changes.
- **2.4 Quality.** Record: kernel runtime risk is zero. Without
  `isolcpus=` above CPU 8, the new matrix is skipped. I applied the
  patch to the local script and `bash -n` passed.

### Phase 3: Git history
- **3.1 Blame/base.** Record: the BOOT_ISOLCPUS block it replaces comes
  from earlier test commits that are in v7.3. The REMOTE entry it edits
  came from 645c3b7ef1a7e (7.2), which is in this tree.
- **3.2 Fixes:** Record: none on this patch. The series patches carry
  `Fixes: 4a74e418881f`, `103b08709e8a` and `11e5f407b64a`. All three
  are ancestors of HEAD.
- **3.3 Series context.** Record: this is patch 7/9 of "cgroup/cpuset:
  Fix various housekeeping check problems" (v4). Patches 1–6 are all
  already in 7.3.6:

  | Upstream | Subject | 7.3.6 commit |
  |---|---|---|
  | 46b885416c272 | Fix a missing isolated_cpus update | 84b854a205091 |
  | 53bbfb33b1f4f | Consolidate isolated_cpus_can_update() |
  a9ae64cb5d285 |
  | 9527ff78a413e | Consider all exclusive CPUs | 0272122140c2b |
  | 2c0a5742fc459 | Housekeeping check before invalid→valid |
  414e4015da187 |
  | db27a748a399e | Properly disable partition on failure |
  5ba729165a9ec |
  | c0189e75d3b83 | No child root under isolated parent | 8c6412fecad0c
  |

  Patches 8/9 (989ca25c10ca8) and 9/9 (4c665c94b86cb) are not in the
  tree; both build on this patch.
- **3.4 Author.** Record: Waiman Long is the cpuset maintainer.
- **3.5 Dependencies.** Record: every kernel fix this matrix exercises
  is in the tree. Several later upstream follow-ups are also already
  here (0bce85ff→7e413e7d, 69a75e4f→220c4130, d3873b45→641635cb,
  10a6f00d→5d1ae77c, a7d89d92→7784be97, ec0254b9→439b2fa8). Later
  commits depend on this one: 8b89d073a6d99, a Fixes:-tagged
  housekeeping fix that is not yet in 7.3.y, edits the ISOLCPUS block
  added here (`-le 8` → `-le 9`). 989ca25c10ca8 extends the same
  infrastructure.

### Phase 4: Mailing list
- **4.1 Revisions.** Record: `b4 dig -a` found v1 (5 patches), v2 (6),
  v3 (9) and v4 (9). The committed version is v4 7/9. The v4 cover
  letter says it adds more test cases and addresses Sashiko and Guopeng
  feedback.
- **4.2 Reviewers.** Record: posted to cgroups@vger. Tejun replied
  "Applied 1-9 to cgroup/for-7.4-fixes". There were no objections.
- **4.3 Bug report.** Record: none for this patch.
- **4.4 Series.** Record: as listed in 3.3. This is the test patch for
  kernel patches 1–6.
- **4.5 Stable discussion.** Record: the lore search found only the v3
  and v4 cgroups postings. There was no stable-list discussion and no
  NAK.

### Phase 5: Semantic analysis
- **5.1–5.4** Record: shell functions only (`set_cpus`,
  `set_ctrl_state`, `run_state_test`). Nothing is reachable from the
  kernel.
- **5.2 Kernel semantics the test relies on.** Record:
  - In this tree, `/sys/devices/system/cpu/isolated` is `possible &
    ~HK_TYPE_DOMAIN_BOOT` (drivers/base/cpu.c:293).
  - `isolated_cpus` is seeded from HK_TYPE_DOMAIN_BOOT at init
    (cpuset.c:4055).
  - So the new "current == boot" check matches at the start of a clean
    run.
- **5.5 Similar patterns.** Record: existing uses of BOOT_ISOLCPUS
  (lines 855 and 972) get the same value from the new source.

### Phase 6: Local tree
- **6.1 Code presence.** Record: the test file and all the kernel
  housekeeping-check code under test (`prstate_housekeeping_conflict()`,
  PERR_HKEEPING paths) are present.
- **6.2 Applicability.** Record: `git apply --check` succeeds, with
  hunks 3–9 at a +28-line offset. The offset comes from extra test lines
  added by the later fixes already backported.
- **6.3 Already applied?** Record: no. The local script still has the
  old `cpuset.cpus.isolated`-based BOOT_ISOLCPUS logic and no
  `ISOLCPUS_TEST_MATRIX`.

### Phase 7: Subsystem
- Record: kselftest for cgroup/cpuset. Kernel-side cpuset is core, but
  this change is test-only. The subsystem is very active, with about 20
  cpuset backports in 7.3.y.

### Phase 8: Impact and risk
- **8.1 Affected.** Record: people running cgroup selftests on 7.3.y,
  such as CI and distro QA.
- **8.2 Trigger.** Record: the new matrix runs only with `isolcpus=`
  above CPU 8. The REMOTE matrix change applies to every run.
- **8.3 Severity.** Record: there is no kernel bug. The benefit is
  regression coverage for six housekeeping fixes that 7.3.y already
  carries. It also adds the base later backports need: 8b89d073a6d99
  edits the ISOLCPUS block added here.
- **8.4 Risk/benefit.** Record: kernel risk is zero. The only test-side
  risk is the new skip when current and boot isolated CPUs differ, which
  only happens if earlier runs left partitions behind. The benefit is
  low to moderate. The ratio is favourable.

### Phase 9: Synthesis
**For:**
- Companion test (7/9) for a series whose six kernel patches are all in
  7.3.6.
- Includes a small fix to an existing test case.
- Applies cleanly and the resulting script passes a syntax check.
- Zero runtime risk.
- Needed for clean backports of later selftest hunks (8b89d073a6d99,
  989ca25c10ca8).

**Against:**
- Does not fix a kernel bug.
- Adds tests rather than fixing them.

**Unresolved:** I did not run the new matrix on a 7.3.6 kernel booted
with `isolcpus=`.

**Stable checklist:**
1. Correct and reviewed: PASS (Reviewed-by, applied by the maintainer).
2. Real bug: FAIL for the kernel. It is a test-coverage and test-fix
   change.
3. Important: FAIL as a kernel fix. It validates important fixes that
   are already backported.
4. Small and contained: PASS (one test script).
5. No new feature or API: PASS (no kernel change).
6. Applies: PASS.

**Exception category:** the usual practice of taking selftest updates
that go with backported fixes.

This is the test half of a fix series whose kernel half is already in
this tree. Taking it keeps 7.3.y's `test_cpuset_prs.sh` in line with the
backported cpuset housekeeping behaviour and gives the later
Fixes:-tagged follow-ups the context they need. The risk is nil.

### Verification
- [Phase 1] Read the upstream message for 1f14d20bf330c (linux-
  next/master). Tags are Reviewed-by Guopeng Zhang and SoBs from Waiman
  Long and Tejun Heo. There is no Fixes: or Reported-by:.
- [Phase 2] Compared the candidate with upstream. Both have 98+/22− and
  include the "invalidated root partition" cases and the C1-5 REMOTE
  change.
- [Phase 3] `git log v7.3..HEAD` on the cpuset files: series patches 1–6
  are present as 84b854a2, a9ae64cb, 0272122140c2b, 414e4015, 5ba72916
  and 8c6412fe. 989ca25c10ca8, 4c665c94b86cb, 362212853cd09 and
  8b89d073a6d99 are absent.
- [Phase 3] `git merge-base --is-ancestor` shows 4a74e418881f,
  103b08709e8a and 11e5f407b64a are all in HEAD.
- [Phase 3] `git show 8b89d073a6d99` shows it edits the
  BOOT_ISOLCPUS/ISOLCPUS block that this commit introduces.
- [Phase 3] `git log v7.3..1f14d20bf330c` on cpuset.c: everything
  housekeeping-related is in 7.3.6. Only cleanups are missing (5a711e2f,
  85ad3963, 024e82e1, 7dba0775).
- [Phase 4] `b4 dig -a` found v1 through v4. The applied version is v4
  7/9.
- [Phase 4] `b4 mbox` thread (13 messages): Tejun applied 1–9 to
  cgroup/for-7.4-fixes. No objections and no mention of stable.
- [Phase 4] `lei q` found only the v3 and v4 cgroups postings, nothing
  on the stable list.
- [Phase 5] drivers/base/cpu.c:293 uses HK_TYPE_DOMAIN_BOOT, and
  cpuset.c:4055 seeds `isolated_cpus` from boot isolcpus. The new
  boot/current comparison is consistent with this tree.
- [Phase 6] `git apply --check` on the upstream patch succeeds with a
  28-line offset. The patched copy of the script passes `bash -n`.
- UNVERIFIED: I did not run `ISOLCPUS_TEST_MATRIX` or the changed REMOTE
  entry on a running 7.3.6 kernel. The expected outcomes rest on the
  matching kernel fixes being present.

**YES**

 .../selftests/cgroup/test_cpuset_prs.sh       | 120 ++++++++++++++----
 1 file changed, 98 insertions(+), 22 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_cpuset_prs.sh b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
index cd29cf740e408..b3522b81d195c 100755
--- a/tools/testing/selftests/cgroup/test_cpuset_prs.sh
+++ b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
@@ -86,26 +86,37 @@ echo "" > test/cpuset.cpus
 
 #
 # If isolated CPUs have been reserved at boot time (as shown in
-# cpuset.cpus.isolated), these isolated CPUs should be outside of CPUs 0-8
-# that will be used by this script for testing purpose. If not, some of
-# the tests may fail incorrectly. Wait a bit and retry again just in case
-# these isolated CPUs are leftover from previous run and have just been
-# cleaned up earlier in this script.
+# /sys/devices/system/cpu/isolated), these isolated CPUs should be outside of
+# CPUs 0-8 that will be used by this script for testing purpose. If not, some
+# of the tests may fail incorrectly.
 #
-# These pre-isolated CPUs should stay in an isolated state throughout the
+# The current set of isolated CPUs (as shown in cpuset.cpus.isolated) should
+# be the same as the boot value. If not, wait a bit and retry again just in
+# case these isolated CPUs are leftover from previous run and have just been
+# cleaned up earlier in this script. If they still don't match, we report an
+# warning and skip the test.
+#
+# These boot isolated CPUs should stay in an isolated state throughout the
 # testing process for now.
 #
-BOOT_ISOLCPUS=$(cat $CGROUP2/cpuset.cpus.isolated)
+BOOT_ISOLCPUS=$(cat /sys/devices/system/cpu/isolated)
+CURRENT_ISOLCPUS=$(cat $CGROUP2/cpuset.cpus.isolated)
+FIRST_ISOLCPUS=
+TEST_ISOLCPUS=
+
 [[ -n "$BOOT_ISOLCPUS" ]] && {
+	FIRST_ISOLCPUS=$(echo $BOOT_ISOLCPUS | sed -e "s/[,-].*//")
+	echo "Boot isolated CPUs: $BOOT_ISOLCPUS"
+	[[ $FIRST_ISOLCPUS -le 8 ]] &&
+		skip_test "Boot isolated CPUs overlap CPUs to be tested"
+}
+
+[[ "$BOOT_ISOLCPUS" != "$CURRENT_ISOLCPUS" ]] && {
 	sleep 0.5
-	BOOT_ISOLCPUS=$(cat $CGROUP2/cpuset.cpus.isolated)
+	CURRENT_ISOLCPUS=$(cat $CGROUP2/cpuset.cpus.isolated)
+	[[ "$BOOT_ISOLCPUS" != "$CURRENT_ISOLCPUS" ]] &&
+		skip_test "Current isolated CPUs ($CURRENT_ISOLCPUS) don't match boot isolated CPUs!"
 }
-if [[ -n "$BOOT_ISOLCPUS" ]]
-then
-	[[ $(echo $BOOT_ISOLCPUS | sed -e "s/[,-].*//") -le 8 ]] &&
-		skip_test "Pre-isolated CPUs ($BOOT_ISOLCPUS) overlap CPUs to be tested"
-	echo "Pre-isolated CPUs: $BOOT_ISOLCPUS"
-fi
 
 cleanup()
 {
@@ -202,7 +213,7 @@ test_add_proc()
 #
 # ECPUs    - effective CPUs of cpusets
 # Pstate   - partition root state
-# ISOLCPUS - isolated CPUs (<icpus>[,<icpus2>])
+# ISOLCPUS - isolated CPUs (<icpus>[,<icpus2>] or .)
 #
 # Note that if there are 2 fields in ISOLCPUS, the first one is for
 # sched-debug matching which includes offline CPUs and single-CPU partitions
@@ -490,6 +501,46 @@ TEST_MATRIX=(
 	"   C0-3     .      .    C4-5   X3-5     .      .      .     1 A1:0-3|B1:4-5"
 )
 
+# Test matrix with boot time isolated CPUs present for housekeeping check testing
+ISOLCPUS_TEST_MATRIX=(
+	#  old-A1 old-A2 old-A3 old-B1 new-A1 new-A2 new-A3 new-B1 fail ECPUs Pstate ISOLCPUS
+	#  ------ ------ ------ ------ ------ ------ ------ ------ ---- ----- ------ --------
+	# A local isolated partition containing boot isolated CPU cannot be
+	# switched to root partition.
+	" C1-2,I:P2  .      .      .      P1     .      .      .     0 A1:1-2,I A1:P-1 ."
+
+	# A remote isolated partition containing boot isolated CPU cannot be
+	# switched to root partition.
+	" X1-2,I CX1-2,I:P2 .      .       .    P1      .      .     0 A2:1-2,I A2:P-1 ."
+
+	# A local isolated partition with a boot isolated CPU distributed to a
+	# child isolated partition also cannot be switched to a root partition.
+	" C1-3,I:P2 C1,I:P2 .      .      P1     .      .      .     0 A1:1-3,I|A2:1,I A1:P-1|A2:P-2 ."
+
+	# A remote isolated partition with a boot isolated CPU distributed to a
+	# child isolated partition also cannot be switched to a root partition.
+	" X1-3,I C1-3,I:P2 C1,I:P2 .       .    P1      .      .     0 A2:1-3,I|A3:1,I A2:P-1|A3:P-2 ."
+
+	# The cpumask of a local root partition cannot be changed to include a
+	# boot isolated CPU.
+	" C1-2:P1    .      .      .     C2,I    .      .      .     0 A1:2,I A1:P-1 ."
+
+	# The cpumask of a remote root partition cannot be changed to include a
+	# boot isolated CPU.
+	" CX1-2,I  CX1-2:P1 .      .       .   CX2,I    .      .     0 A1:1-2,I|A2:2,I A2:P-1 ."
+
+	# Passing an boot isolated CPU down to a child root partition will invalidate it
+	" C2-3,I:X2-3 CX2-3,I .    .       .    P1      .      .     0 A1:I|A2:2-3 A2:P1 ."
+	" C2-3,I:X2-3 CX2-3,I:P1 . .     X2-3,I  .      .      .     0 A1:2-3,I|A2:2-3,I A2:P-1 ."
+
+	# An invalidated root partition must stay invalid when cpus grows but
+	# effective xcpus still contains a boot isolated CPU.
+	" CX1,I:P1   .      .      .     C1,2,I  .      .      .     0 A1:1-2,I|XA1:1,I A1:P-1 ."
+
+	# Growing cpus.exclusive must not revive it either
+	" CX1-2,I:X1,I:P1 . .      .     X1,2,I  .      .      .     0 A1:1-2,I|XA1:1-2,I A1:P-1 ."
+)
+
 #
 # Cpuset controller remote partition test matrix.
 #
@@ -542,8 +593,8 @@ REMOTE_TEST_MATRIX=(
 							 p1:P1|c11:P1|c12:P-1"
 	# Narrowing cpuset.cpus to previously sibling-excluded CPUs should
 	# not return CPUs that were never actually owned.
-	"  C1-4:P1   .   C1-2:P1  C1-3:P2  .       .  \
-	      .      .     .       C3      .       .     p1:4|c11:1-2|c12:3 \
+	"  C1-5:P1   .   C1-2:P1  C1-3:P2  .       .  \
+	      .      .     .       C3      .       .     p1:4-5|c11:1-2|c12:3 \
 							 p1:P1|c11:P1|c12:P2 3"
 	# Expanding cpuset.cpus to include a previously sibling-excluded CPU
 	# after the sibling has become a member should correctly request it.
@@ -592,6 +643,27 @@ write_cpu_online()
 	pause 0.05
 }
 
+#
+# Set the CPUS variable
+#  $1 - the passed in cpu parameter
+#
+# The special "I" CPU if present is being replaced by the first boot CPU
+# and assigned to the "CPUS" variable when the TEST_ISOLCPUS flag is set.
+# If not, the program will exit with an error.
+#
+set_cpus()
+{
+	local cpus=$1
+	if [[ $(expr "$cpus" : ".*I") -gt 0 ]]
+	then
+		[[ -z "$TEST_ISOLCPUS" ]] &&
+			skip_test "Special 'I' CPU added to non-isolcpus testing matrix!"
+		CPUS=$(echo $cpus | sed -e "s/I/$FIRST_ISOLCPUS/")
+	else
+		CPUS=$cpus
+	fi
+}
+
 #
 # Set controller state
 #  $1 - cgroup directory
@@ -626,16 +698,16 @@ set_ctrl_state()
 		}
 		case $CMD in
 		    X*)
-			CPUS=${CMD#?}
+			set_cpus ${CMD#?}
 			COMM="echo $CPUS > $XFILE"
 			eval $COMM $REDIRECT
 			;;
 		    CX*)
-			CPUS=${CMD#??}
+			set_cpus ${CMD#??}
 			COMM="echo $CPUS > $CFILE; echo $CPUS > $XFILE"
 			eval $COMM $REDIRECT
 			;;
-		    C*) CPUS=${CMD#?}
+		    C*) set_cpus ${CMD#?}
 			COMM="echo $CPUS > $CFILE"
 			eval $COMM $REDIRECT
 			;;
@@ -1029,8 +1101,11 @@ run_state_test()
 	I=0
 	eval CNT="\${#$TEST[@]}"
 
+	# Skip isolcpus specific test matrix if FIRST_ISOLCPUS not defined
+	[[ -n "$TEST_ISOLCPUS" && -z "$FIRST_ISOLCPUS" ]] && return
+
 	reset_cgroup_states
-	console_msg "Running state transition test ..."
+	console_msg "Running state transition test for $TEST ..."
 
 	while [[ $I -lt $CNT ]]
 	do
@@ -1049,7 +1124,7 @@ run_state_test()
 		NEW_A3=$7
 		NEW_B1=$8
 		RESULT=$9
-		ECPUS=${10}
+		ECPUS=$(echo ${10} | sed -e "s/I/${FIRST_ISOLCPUS}/g")
 		STATES=${11}
 		ICPUS=${12}
 
@@ -1335,6 +1410,7 @@ test_inotify()
 trap cleanup 0 2 3 6
 run_state_test TEST_MATRIX
 run_remote_state_test REMOTE_TEST_MATRIX
+TEST_ISOLCPUS=1 run_state_test ISOLCPUS_TEST_MATRIX
 test_isolated
 test_boot_isolated
 test_inotify
-- 
2.53.0

