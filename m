Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874805;
	b=OF4ZvDz5Ns4rIBtHeoc1/wvJAnoOhAPfAgADYnXRe1rkb1+uVzekV+4ITR5IOeWSTBzj
	 wJQkT5QSYVHghQzOWE7DTSOZq8Fx6Wvi7rKzNOswQ/984vQi/P7vZtrj5ieVVjwDTOf1R
	 W+PALip5YDsHZ8sYMeXn5vCzzZCjmOdMmFGFN0THV/Ukuqr+IsJeUVDRIFDI9ih+fHlat
	 LDeqBr7tjtJd3EgHZT60DoSICiRXs7E4/pKfwIWDBsWTs4C7RrRP0NOQZUfV865G6Bt9u
	 Cr82xfevB6yzBvS0txcqGjTMycoajr19shPeqPfvVHO0JM3pf9cuoRCK5Fp3ZKv/GLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=4Kezc317jpNvMsQVUamou4wqtJ4G7qf8/jh1Pv17WBo=;
	b=mGLOhffayouySAdJa7Xa3uhq8VbYCVWWK30DgXovaKram9urQ60RAy7DdFlqapPNGP1k
	 OX6ym6SKbIVoz73as6vu/C4vdJBGBvMY+25N9f0MbIA5mePa1RRhOIumPMsB82TeVbKig
	 5XAcDLkHvCVYSU40UoaCr8VYQ3sb9kXXch3r+9Ft+wd6lmR9ahf68DvTjrYzPyNEcbPsL
	 MYVvy+D0/nwG9zNvtefmUmAwS8+HRdrb+lSzSbbcamwT4ur243DyvN5mxWKDrx5IEeIyx
	 lavITId9nbGlGBSbCzwSkXNp7LXLRxYuJs5oZWXCRuggqZDx9TEucz4wSpc3M8Zh0YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkUGRosG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEF6607256A;
	Mon, 21 Dec 2026 17:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkUGRosG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C931F000E8;
	Mon, 21 Dec 2026 17:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874805;
	bh=4Kezc317jpNvMsQVUamou4wqtJ4G7qf8/jh1Pv17WBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gkUGRosG/2XMWFK85Xv40ECZ17TqpEzVJPOYe7gk3RXZhtGuCGMUe7zi7+ZS5ZenG
	 taSvupQPSY5pxWtRDQ68QNIa+cTmlxtcoqkBieXSgm9UP+h++SdrPuxKixV9JfT35J
	 esbFl9H4S+o251mNsHJegiXqxMo5E62MFaUhkS0pAjMVk6TAAr9Nrp09574qppYeci
	 sZyQWg/gIu8kAlISOACtzW1R+jVrepNpJ6O5njA4ykTKBE31NoGUsdV4jXvYwMXt38
	 PG9LT8ZXPkMDBxHCsg8f/AXMg5OAOzBZEO+GGYjDlpmr3j6wf5IjmmA9fw5Iq1XM13
	 jGK910RmHuA3g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Masoud Aghasi <maghasi@disroot.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/bpf: Add tests for percpu map flags combination
Date: Mon, 21 Dec 2026 12:03:05 -0500
Message-ID: <20261221171316.1184659-870-sashal@kernel.org>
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

From: Masoud Aghasi <maghasi@disroot.org>

[ Upstream commit 22392799e251d8ddfbc766faf5c5fb0a5c69cf7d ]

All possible combinations of (BPF_EXIST, BPF_NOEXIST) and
(BPF_F_ALL_CPUS, BPF_F_CPU) flags are covered for all percpu map types.

As BPF_MAP_TYPE_PERCPU_CGROUP_STORAGE does not support BPF_NOEXIST and
also in order to reduce the amount of code duplicates, I added its
new test scenarios to the existing cpu_flag_percpu_cgroup_storage test.

But for other percpu map types, I added new tests to be able to
exercise all flag combinations and the edge cases such as percpu LRU
unnecessary deletion issue.

Signed-off-by: Masoud Aghasi <maghasi@disroot.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Leon Hwang <leon.hwang@linux.dev>
Link: https://patch.msgid.link/20261008120734.1565972-4-maghasi@disroot.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a test-only commit. It should go into 7.3.y because the two
kernel fixes it checks are already in v7.3.6, and it applies cleanly.

## Phase 1: Commit message

**Step 1.1** Record: [selftests/bpf] [add] Tests for every combination
of the BPF_EXIST/BPF_NOEXIST flags with the BPF_F_CPU/BPF_F_ALL_CPUS
flags, on all percpu map types. That includes the "percpu LRU
unnecessary deletion" edge case.

**Step 1.2** Record:
- Signed-off-by: Masoud Aghasi (author) and Alexei Starovoitov (BPF
  maintainer).
- Acked-by: Leon Hwang, who wrote the BPF_F_CPU/BPF_F_ALL_CPUS feature.
- Link: `20261008120734.1565972-4-maghasi@disroot.org`, which is patch
  3/3 of v6.
- No Fixes:, Reported-by:, Tested-by: or Cc: stable tags.

**Step 1.3** Record: The commit fixes no bug itself. It covers the flag
handling that patches 1/3 and 2/3 of the same series fix. Before those
fixes, BPF_EXIST and BPF_NOEXIST lost their effect when combined with
the CPU flags. BPF_F_CPU|BPF_EXIST could insert a new element,
BPF_F_CPU|BPF_NOEXIST could overwrite an existing one, and
BPF_F_ALL_CPUS|BPF_EXIST was wrongly rejected with -EINVAL.

**Step 1.4** Record: This is not a hidden bug fix. It is a pure test
addition that goes with a fix series.

## Phase 2: Diff analysis

**Step 2.1** Record: One file,
`tools/testing/selftests/bpf/prog_tests/percpu_alloc.c`, about +254/-0.
It adds these functions:
- `verify_map_value_all_cpus()` and `verify_map_value_first_cpu()`
- `test_percpu_cgroup_storage_flags_combination()`
- `test_percpu_map_flags_combination()` and `pin_current_cpu()`
- three subtest wrappers

It also adds one call in `test_percpu_cgroup_storage_cpu_flag()` and
three subtests. Scope: a single selftest file.

**Step 2.2** Record: Before, the file had no coverage of these flag
combinations. After, it checks the following:
- EXIST|NOEXIST returns -EINVAL.
- On hash maps, NOEXIST inserts and then returns -EEXIST, and EXIST on a
  missing key returns -ENOENT.
- On arrays, NOEXIST returns -EEXIST and EXIST succeeds.
- For cgroup storage, NOEXIST returns -EINVAL.
- For LRU, updating key 2 with ALL_CPUS|EXIST in a full 3-entry map must
  not evict key 0.

**Step 2.3** Record: No kernel code changes, so this is not a bug fix.
It is test coverage for logic and correctness fixes (category g) made
elsewhere.

**Step 2.4** Record: Kernel runtime risk is zero. The only possible risk
is a failing selftest, and I checked in Phase 6 that the local kernel
behaves the way the test expects.

## Phase 3: Git history

**Step 3.1** Record: The test context comes from `07bf7aa58e5e7`
(BPF_F_CPU tests, v7.0 cycle), `78980b4c7fcb5` and `3422808f4e959`
(v7.3-rc5). All of them are in this tree.

**Step 3.2** Record: There is no Fixes: tag on this commit. The fixes it
tests carry these Fixes: tags:
- `4a9b25fe8d138` has `Fixes: c6936161fd55`.
- `a898ff0f3e996` has `Fixes: 8eb76cb03f0f`.

Both targets landed in the next-20260205 cycle, so the bug is present in
7.3.

**Step 3.3** Record: The series is three patches: `a898ff0f3e996` (1/3,
arraymap), `4a9b25fe8d138` (2/3, hashtab) and `22392799e251d` (3/3, this
commit). The local tree already has backports of 1/3 and 2/3:
- `3f6796683f043` is the backport of `a898ff0f3e996` (`v7.3.6~512`).
- `f067d4893d125` is the backport of `4a9b25fe8d138` (`v7.3.6~511`).

**Step 3.4** Record: The author's other commits in this area are
`953824e508b27`, which is in this tree, and the two series fixes. The
author is a regular contributor, not the maintainer. Alexei Starovoitov,
the maintainer, applied the series.

**Step 3.5** Record: The test depends only on 1/3 and 2/3, and both are
in this tree. It uses the helpers `roundup`, `ASSERT_NEQ`,
`sched_getcpu` and `<sched.h>`, all of which already exist locally. It
is standalone for this tree.

## Phase 4: Mailing list

**Step 4.1** Record: `b4 dig -a` found revisions v1/v2 (2026-09-30)
through v6 (2026-10-08). The committed version is v6, the latest. The
series was posted against the `bpf` (fixes) tree, and patchwork-bot says
it was applied to bpf/bpf-next.git.

**Step 4.2** Record: Leon Hwang, who wrote the CPU-flags feature, acked
all three patches. Alexei applied them.

**Step 4.3** Record: No bug report applies. This is a selftest.

**Step 4.4** Record: The series context is as described above, and the
test is the companion to the two fixes.

**Step 4.5** Record: The `lei` subject search found no review discussion
or objections in the stable context. Its hits were stable release
announcements, which the evaluation rules say to ignore. There were no
NAKs.

## Phase 5: Code semantics

**Step 5.1** Record: The functions are the new test functions listed in
Step 2.1.

**Step 5.2** Record: Only `test_percpu_alloc()` in the `test_progs`
runner calls them.

**Step 5.3** Record: They call `bpf_map_create`, `bpf_map_update_elem`,
`bpf_map_lookup_elem`, `bpf_map__update_elem` and `sched_setaffinity`.
In the kernel these reach:
- `bpf_percpu_array_update()`
- `htab_map_check_update_flags()`, `check_flags()` and
  `__htab_lru_percpu_map_update_elem()`
- `bpf_percpu_cgroup_storage_update()`

**Step 5.4** Record: These kernel paths are reachable from userspace
through `bpf(BPF_MAP_UPDATE_ELEM)`, and the test exercises exactly those
paths.

**Step 5.5** Record: There are no similar patterns to look for. The
checks cover the same kinds of cases as the existing `cpu_flag_*`
subtests.

## Phase 6: Local tree

**Step 6.1** Record: The tree is v7.3.6. The kernel code under test is
present and already has the fixed semantics. I checked each case against
the code:
- `arraymap.c:441-451` returns -EINVAL for EXIST|NOEXIST and -EEXIST for
  NOEXIST.
- In `hashtab.c`, `check_flags()` uses bit tests,
  `htab_map_check_update_flags()` rejects EXIST|NOEXIST, and the LRU
  path uses `!(map_flags & BPF_EXIST)`, which fixes the unnecessary LRU
  eviction.
- `local_storage.c:225` rejects BPF_NOEXIST with -EINVAL.

Upstream has no follow-up changes to `bpf_lru_list.c`, `arraymap.c` or
`local_storage.c`.

**Step 6.2** Record: `git apply --check` of the upstream diff against
HEAD succeeds, so it applies cleanly.

**Step 6.3** Record: The fixes are present and the test is not. Mainline
has no follow-up fixes or reverts to this test as of v7.4-rc5.

## Phase 7: Subsystem

**Step 7.1** Record: BPF selftests (tools/). For runtime purposes this
is PERIPHERAL, but it validates core BPF map semantics.

**Step 7.2** Record: The file is actively developed.

## Phase 8: Impact and risk

**Step 8.1** Record: The change affects stable testers and CI that run
BPF selftests on 7.3.y (BPF CI, LKFT, distributions).

**Step 8.2** Record: Nothing triggers at runtime. The new subtests only
run when someone runs `test_progs`.

**Step 8.3** Record: The commit fixes no failure mode. Its value is
regression coverage for two fixes already in 7.3.y, including a case
that could silently evict LRU entries.

**Step 8.4** Record: The benefit is low to medium, since it lets testers
validate the backported fixes. The risk is close to zero because it is
test-only and applies cleanly. The ratio is favourable.

## Phase 9: Synthesis

**Step 9.1**
- **For:**
  - It is the 3/3 companion of a fix series whose patches 1/3 and 2/3
    are already in v7.3.6.
  - It applies cleanly and needs no new helpers.
  - The local kernel matches what the test expects.
  - It was acked by the author of the feature.
  - It touches no kernel code.
- **Against:** It fixes no bug by itself.
- **Unresolved:** I did not run the test on a 7.3.6 kernel.

**Step 9.2**
1. Obviously correct and tested: PASS. It is v6, acked, and in mainline
   with no follow-ups.
2. Fixes a real bug: FAIL as a standalone change. It covers real bugs
   whose fixes are already backported.
3. Important issue: FAIL by itself. As coverage it supports the fixes,
   which correct broken BPF_EXIST/BPF_NOEXIST handling.
4. Small and contained: PASS. About 254 lines, all in one test file.
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS.

**Step 9.3** Record: Test-only companion to backported fixes. Such tests
are routinely taken into stable together with their fixes.

**Step 9.4** Decision: Take it. The kernel half of the series is already
in this tree, so leaving out its test would leave 7.3.y unable to catch
regressions in those fixes. It carries no runtime risk.

## Verification
- [Phase 1] Read the commit tags: Acked-by from Leon Hwang, Link to v6
  patch 4 of the thread (3/3 of the series).
- [Phase 2] Diff: one selftest file, new functions only, plus one added
  call and three subtests.
- [Phase 3] `git describe HEAD` gives v7.3.6. Upstream commit is
  `22392799e251d` (next-20261019) and is not an ancestor of HEAD.
- [Phase 3] `git log --grep`: `f067d4893d125` (backport of
  `4a9b25fe8d138`) and `3f6796683f043` (backport of `a898ff0f3e996`) are
  in HEAD at `v7.3.6~511/~512`.
- [Phase 3] `git show f067d4893d125`: confirmed the `check_flags`,
  `htab_map_check_update_flags` and LRU `!(map_flags & BPF_EXIST)`
  changes.
- [Phase 4] `b4 dig -a`: v1 through v6, and the committed version is v6.
- [Phase 4] `b4 dig -m`: Leon Hwang acked all three patches, the
  patchwork-bot says it was applied to bpf-next, and there were no
  objections.
- [Phase 4] `lei` subject search: no stable discussion beyond release
  announcements, which I ignored.
- [Phase 6] `git apply --check` of the upstream diff succeeds.
- [Phase 6] Grepped the local helpers: `roundup` in
  `tools/include/linux/math.h`, `ASSERT_NEQ` in `test_progs.h`, and
  `sched_getcpu`/`<sched.h>` already used in the file.
- [Phase 6] Read the local `arraymap.c:431-451`, `hashtab.c:1452-1510`
  and `local_storage.c:216-226`. They match the test's expected error
  codes.
- [Phase 6] `git diff HEAD 22392799e251d`: no changes to
  `bpf_lru_list.c`, `arraymap.c` or `local_storage.c`.
- [Phase 6] `git log 22392799e251d..origin/master` on the file: no
  follow-ups.
- UNVERIFIED: I did not build or run `test_progs` on a 7.3.6 kernel.

**YES**

 .../selftests/bpf/prog_tests/percpu_alloc.c   | 254 ++++++++++++++++++
 1 file changed, 254 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/percpu_alloc.c b/tools/testing/selftests/bpf/prog_tests/percpu_alloc.c
index 7b4a1e24363b5..67124dd4d8a78 100644
--- a/tools/testing/selftests/bpf/prog_tests/percpu_alloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/percpu_alloc.c
@@ -449,6 +449,95 @@ static void test_lru_percpu_hash_cpu_flag_create(void)
 	test_percpu_map_cpu_flag_create(BPF_MAP_TYPE_LRU_PERCPU_HASH, 0);
 }
 
+static bool verify_map_value_all_cpus(int map_fd, void *key, void *values, size_t elem_sz,
+				      u32 expected_value, int nr_cpus)
+{
+	int i, err;
+
+	err = bpf_map_lookup_elem(map_fd, key, values);
+	if (!ASSERT_OK(err, "bpf_map_lookup_elem all_cpus"))
+		return false;
+
+	for (i = 0 ; i < nr_cpus ; i++) {
+		if (!ASSERT_EQ(*(u32 *)(values + elem_sz * i), expected_value,
+			       "bpf_map_lookup_elem value all_cpus"))
+			return false;
+	}
+
+	return true;
+}
+
+static bool verify_map_value_first_cpu(int map_fd, void *key, void *values, size_t elem_sz,
+				       u32 expected_value, int nr_cpus)
+{
+	int i, err;
+
+	err = bpf_map_lookup_elem(map_fd, key, values);
+	if (!ASSERT_OK(err, "bpf_map_lookup_elem cpu"))
+		return false;
+
+	if (!ASSERT_EQ(*(u32 *)values, expected_value, "bpf_map_lookup_elem value cpu"))
+		return false;
+
+	for (i = 1 ; i < nr_cpus ; i++) {
+		if (!ASSERT_NEQ(*(u32 *)(values + elem_sz * i), expected_value,
+				"bpf_map_lookup_elem value cpu"))
+			return false;
+	}
+
+	return true;
+}
+
+static void test_percpu_cgroup_storage_flags_combination(struct bpf_map *map, int nr_cpus,
+							 struct bpf_cgroup_storage_key *key)
+{
+	size_t value_sz = sizeof(u32), key_sz, elem_sz;
+	u32 *values, test_value = 0xAABBCCDD;
+	int err, map_fd;
+	u64 flags;
+
+	key_sz = sizeof(*key);
+	elem_sz = roundup(value_sz, 8);
+	map_fd = bpf_map__fd(map);
+	values = calloc(nr_cpus, elem_sz);
+	if (!ASSERT_OK_PTR(values, "calloc values"))
+		return;
+
+	flags = BPF_NOEXIST | BPF_EXIST;
+	err = bpf_map__update_elem(map, key, key_sz, values, elem_sz * nr_cpus, flags);
+	if (!ASSERT_EQ(err, -EINVAL, "bpf_map__update_elem noexist|exist"))
+		goto out;
+
+	flags = BPF_F_ALL_CPUS | BPF_NOEXIST;
+	err = bpf_map__update_elem(map, key, key_sz, values, value_sz, flags);
+	if (!ASSERT_EQ(err, -EINVAL, "bpf_map__update_elem all_cpus|noexist"))
+		goto out;
+
+	flags = BPF_F_CPU | BPF_NOEXIST;
+	err = bpf_map__update_elem(map, key, key_sz, values, value_sz, flags);
+	if (!ASSERT_EQ(err, -EINVAL, "bpf_map__update_elem cpu|noexist"))
+		goto out;
+
+	flags = BPF_F_ALL_CPUS | BPF_EXIST;
+	values[0] = test_value;
+	err = bpf_map__update_elem(map, key, key_sz, values, value_sz, flags);
+	if (!ASSERT_OK(err, "bpf_map__update_elem all_cpus|exist"))
+		goto out;
+
+	if (!verify_map_value_all_cpus(map_fd, key, values, elem_sz, test_value, nr_cpus))
+		goto out;
+
+	flags = BPF_F_CPU | BPF_EXIST;
+	values[0] = --test_value;
+	err = bpf_map__update_elem(map, key, key_sz, values, value_sz, flags);
+	if (!ASSERT_OK(err, "bpf_map__update_elem cpu|exist"))
+		goto out;
+
+	verify_map_value_first_cpu(map_fd, key, values, elem_sz, test_value, nr_cpus);
+out:
+	free(values);
+}
+
 static void test_percpu_cgroup_storage_cpu_flag(void)
 {
 	struct percpu_alloc_array *skel = NULL;
@@ -489,6 +578,7 @@ static void test_percpu_cgroup_storage_cpu_flag(void)
 		goto out;
 
 	test_percpu_map_op_cpu_flag(map, &key, sizeof(key), 1, nr_cpus, false);
+	test_percpu_cgroup_storage_flags_combination(map, nr_cpus, &key);
 out:
 	bpf_prog_detach2(-1, cgroup, BPF_CGROUP_INET_EGRESS);
 	close(cgroup);
@@ -537,6 +627,164 @@ static void test_hash_cpu_flag(void)
 	test_map_op_cpu_flag(BPF_MAP_TYPE_HASH);
 }
 
+static void test_percpu_map_flags_combination(enum bpf_map_type map_type)
+{
+	u32 max_entries = 3, key = 0, first_value = 0xAABBCCDD, test_value = first_value;
+	size_t value_sz = sizeof(u32), elem_sz;
+	int err, map_fd, nr_cpus;
+	bool is_hash_map;
+	u32 *values;
+	u64 flags;
+
+	is_hash_map = (map_type == BPF_MAP_TYPE_PERCPU_HASH ||
+		       map_type == BPF_MAP_TYPE_LRU_PERCPU_HASH);
+	nr_cpus = libbpf_num_possible_cpus();
+	if (!ASSERT_GT(nr_cpus, 0, "libbpf_num_possible_cpus"))
+		return;
+
+	elem_sz = roundup(value_sz, 8);
+	values = calloc(nr_cpus, elem_sz);
+	if (!ASSERT_OK_PTR(values, "calloc values"))
+		return;
+
+	map_fd = bpf_map_create(map_type, "test_flags_combination_map",
+				sizeof(u32), value_sz, max_entries, NULL);
+	if (!ASSERT_GE(map_fd, 0, "bpf_map_create")) {
+		free(values);
+		return;
+	}
+
+	flags = BPF_NOEXIST | BPF_EXIST;
+	err = bpf_map_update_elem(map_fd, &key, values, flags);
+	if (!ASSERT_EQ(err, -EINVAL, "bpf_map_update_elem noexist|exist"))
+		goto out;
+
+	flags = BPF_F_ALL_CPUS | BPF_NOEXIST;
+	values[0] = test_value;
+	key = 0;
+	err = bpf_map_update_elem(map_fd, &key, values, flags);
+	if (is_hash_map) {
+		if (!ASSERT_OK(err, "bpf_map_update_elem all_cpus|noexist"))
+			goto out;
+
+		if (!verify_map_value_all_cpus(map_fd, &key, values, elem_sz, test_value, nr_cpus))
+			goto out;
+
+		err = bpf_map_update_elem(map_fd, &key, values, flags);
+	}
+	if (!ASSERT_EQ(err, -EEXIST, "bpf_map_update_elem all_cpus|noexist"))
+		goto out;
+
+	flags = BPF_F_CPU | BPF_NOEXIST;
+	values[0] = --test_value;
+	key = 1;
+	err = bpf_map_update_elem(map_fd, &key, values, flags);
+	if (is_hash_map) {
+		if (!ASSERT_OK(err, "bpf_map_update_elem cpu|noexist"))
+			goto out;
+
+		if (!verify_map_value_first_cpu(map_fd, &key, values, elem_sz, test_value, nr_cpus))
+			goto out;
+
+		err = bpf_map_update_elem(map_fd, &key, values, flags);
+	}
+	if (!ASSERT_EQ(err, -EEXIST, "bpf_map_update_elem cpu|noexist"))
+		goto out;
+
+	flags = BPF_F_ALL_CPUS | BPF_EXIST;
+	values[0] = --test_value;
+	key = 2;
+	err = bpf_map_update_elem(map_fd, &key, values, flags);
+	if (is_hash_map) {
+		if (!ASSERT_EQ(err, -ENOENT, "bpf_map_update_elem all_cpus|exist"))
+			goto out;
+	} else {
+		if (!ASSERT_OK(err, "bpf_map_update_elem all_cpus|exist"))
+			goto out;
+
+		if (!verify_map_value_all_cpus(map_fd, &key, values, elem_sz, test_value, nr_cpus))
+			goto out;
+	}
+
+	flags = BPF_F_CPU | BPF_EXIST;
+	values[0] = --test_value;
+	err = bpf_map_update_elem(map_fd, &key, values, flags);
+	if (is_hash_map) {
+		if (!ASSERT_EQ(err, -ENOENT, "bpf_map_update_elem cpu|exist"))
+			goto out;
+	} else {
+		if (!ASSERT_OK(err, "bpf_map_update_elem cpu|exist"))
+			goto out;
+
+		if (!verify_map_value_first_cpu(map_fd, &key, values, elem_sz, test_value, nr_cpus))
+			goto out;
+	}
+
+	if (map_type != BPF_MAP_TYPE_LRU_PERCPU_HASH)
+		goto out;
+
+	/* Percpu LRU hash map should not delete old entries unnecessarily */
+	flags = BPF_F_ALL_CPUS | BPF_NOEXIST;
+	key = 2;
+	err = bpf_map_update_elem(map_fd, &key, values, flags);
+	if (!ASSERT_OK(err, "bpf_map_update_elem lru_percpu_hash all_cpus|noexist"))
+		goto out;
+
+	flags = BPF_F_ALL_CPUS | BPF_EXIST;
+	err = bpf_map_update_elem(map_fd, &key, values, flags);
+	if (!ASSERT_OK(err, "bpf_map_update_elem lru_percpu_hash all_cpus|exist"))
+		goto out;
+
+	key = 0;
+	verify_map_value_all_cpus(map_fd, &key, values, elem_sz, first_value, nr_cpus);
+
+out:
+	close(map_fd);
+	free(values);
+}
+
+static bool pin_current_cpu(cpu_set_t *old_mask)
+{
+	cpu_set_t new_mask;
+	int err, cpu;
+
+	err = sched_getaffinity(0, sizeof(*old_mask), old_mask);
+	if (!ASSERT_OK(err, "sched_getaffinity"))
+		return false;
+
+	cpu = sched_getcpu();
+	if (!ASSERT_GE(cpu, 0, "sched_getcpu"))
+		return false;
+
+	CPU_ZERO(&new_mask);
+	CPU_SET(cpu, &new_mask);
+
+	err = sched_setaffinity(0, sizeof(new_mask), &new_mask);
+	return ASSERT_OK(err, "sched_setaffinity");
+}
+
+static void test_percpu_hash_flags_combination(void)
+{
+	test_percpu_map_flags_combination(BPF_MAP_TYPE_PERCPU_HASH);
+}
+
+static void test_lru_percpu_hash_flags_combination(void)
+{
+	cpu_set_t old_mask;
+
+	if (!pin_current_cpu(&old_mask))
+		return;
+
+	test_percpu_map_flags_combination(BPF_MAP_TYPE_LRU_PERCPU_HASH);
+
+	sched_setaffinity(0, sizeof(old_mask), &old_mask);
+}
+
+static void test_percpu_array_flags_combination(void)
+{
+	test_percpu_map_flags_combination(BPF_MAP_TYPE_PERCPU_ARRAY);
+}
+
 void test_percpu_alloc(void)
 {
 	if (test__start_subtest("array"))
@@ -565,4 +813,10 @@ void test_percpu_alloc(void)
 		test_array_cpu_flag();
 	if (test__start_subtest("cpu_flag_hash"))
 		test_hash_cpu_flag();
+	if (test__start_subtest("cpu_flag_combination_percpu_hash"))
+		test_percpu_hash_flags_combination();
+	if (test__start_subtest("cpu_flag_combination_lru_percpu_hash"))
+		test_lru_percpu_hash_flags_combination();
+	if (test__start_subtest("cpu_flag_combination_percpu_array"))
+		test_percpu_array_flags_combination();
 }
-- 
2.53.0

