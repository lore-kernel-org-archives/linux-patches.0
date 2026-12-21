Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873301;
	b=WVgdIJnK4DZ6pvIz1227/rO9qmLk1L+YwD7omQx2Wok9zqyuT531ldxPZHvHbseizhWe
	 0Loqw2JXfZ4W0I3j0Yvy1GZ98c5d+cnkzXAhBRg4FNi+Iab66+831eVDs0Ac7HC47VrZx
	 6CnsnF+6Xk8Jc41EGQXLiZxcc7TI8JKOxkqZTeYcq8sa14m/zRZ1sik2iEA84VvPzT5Ao
	 pHvl97ul+LKR5Iv0FTrkfZGR02NPyYYeYFcC7xGbVs+LIHyzU/Q4HkiTXPevS0OVobJ2S
	 oX6dh+RDVmAckhAJCgF2S7zsvQMqiszHNNSqcxBX4rH+tEoAmNOUYdaVq5w9fES3sLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=rHUiU80OS9hIAgNs9C+B3z8lqIbo3rwUk/7YlVRDHzU=;
	b=k8osVuzuIW0Mo8u+4UIhso01o82yhD0b/UCJYxc/IY0i+eWphf2r2nC1orawTjAknMNF
	 oSVULzxU0rkGhaWUUa8VtUZNTMQLuP6XHV7q+YnnCYzqmffpUzIVmpoa06QBseugT/hoZ
	 SIRE3pfp1FdQYJO28ZT+DJ/rqlWJNz1wZQB92mf+3RBI5YC4tinraoujIQWOVghQuntwa
	 sfHMleJsoiazDS+pwh+TWhhWsDZL9dZe6PuvNI5fhAXdj29lpuO4ZROYLZol7WSBN/rgc
	 Vs0r17mC2VSFRbqgRZoTk85Jw5Jm9mha5kM+MLrdVKA0uhP62ddlpQHIimK/8e218HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZKeOcB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2311A60A5BC2;
	Mon, 21 Dec 2026 17:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZKeOcB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B52A1F000DD;
	Mon, 21 Dec 2026 17:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873301;
	bh=rHUiU80OS9hIAgNs9C+B3z8lqIbo3rwUk/7YlVRDHzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bZKeOcB+AGQV8u0F9bKN/P9naClknpSLZq5uxw5xPMm8jTbg5TrWrMrSvrjTzw8OL
	 /Cme7DtTE7muQibnn9wUcHLanyJ7vc9NGSCDmA0uho7b31UoW1kY54+EWaQeX7YcKB
	 7FtBSsK/6mu6+FnfmIGmNEL+7SpoapfXIzFq+fKyD0CFLjD+P/vj8wolLOEEJgUmul
	 63dKptj9eLz2zl8TtPxh4EljB5TdIhm2Yj39YDWk5bnuupoCMseOoWapTz5ezmeZMF
	 udQDvUYJEn/4yqsFIgjwgsOPQ4jDjmRG9OygNTi0mZZRnuHUvCfSYnSIJC/UBmK3zr
	 trN6oQaPnopXw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Richard Cheng <icheng@nvidia.com>,
	Chen Yu <yu.c.chen@intel.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	fenghua.yu@intel.com,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests/resctrl: Skip L3_CAT when no exclusive cache portion exists
Date: Mon, 21 Dec 2026 11:49:31 -0500
Message-ID: <20261221171316.1184659-56-sashal@kernel.org>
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

From: Richard Cheng <icheng@nvidia.com>

[ Upstream commit 9793a67915f2191eb00d04d23d496d278c43ca02 ]

L3_CAT requires an exclusive cache portion to test cache allocation.
This means that the cache portion used by the test can't overlap with
cache portions into which other agents may allocate.

Some platforms legitimately report every cache portion as shareable,
leaving no exclusive cache portion for the test and causing L3_CAT to
fail.

Skip the L3_CAT when the platform has no exclusive cache portion that
the test can use.

Link: https://lore.kernel.org/r/20260821003908.12977-1-icheng@nvidia.com
Tested-by: Chen Yu <yu.c.chen@intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Richard Cheng <icheng@nvidia.com>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `9793a67915f2` to the checked-out **v7.3.6** tree. Its Arm MPAM
driver can legitimately report every L3 cache bit as shareable. On that
configuration, `L3_CAT` returns a failure before it measures cache
allocation. The patch gives the correct kselftest result, `SKIP`. It
applies cleanly, and an independent tester reported one skip and zero
failures. [Local MPAM implementation](/home/sasha/linux-
cve/drivers/resctrl/mpam_resctrl.c:1226) · [Tester’s results](https://lo
re.kernel.org/r/c9bee1ad-10f8-4e69-8d90-609cdd72580e@intel.com)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `selftests/resctrl`, action `Skip`. The
  claimed intent is to skip `L3_CAT` when the platform provides no
  exclusive cache portion for testing.
- **1.2 Record:** The commit has six trailers, in order: `Link:` [v5 sub
  mission](https://lore.kernel.org/r/20260821003908.12977-1-
  icheng@nvidia.com), `Tested-by: Chen Yu <yu.c.chen@intel.com>`,
  `Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>`, `Signed-
  off-by: Richard Cheng <icheng@nvidia.com>`, `Reviewed-by: Reinette
  Chatre <reinette.chatre@intel.com>`, and `Signed-off-by: Shuah Khan
  <skhan@linuxfoundation.org>`. There are no `Fixes:`, `Reported-by:`,
  `Acked-by:`, or stable `Cc:` trailers.
- **1.3 Record:** The test requires cache capacity into which other
  agents cannot allocate. The author describes a false test failure on
  platforms that expose no such capacity. The message gives no affected
  release, crash trace, or separate bug-report link. [Submission](https:
  //lore.kernel.org/r/20260821003908.12977-1-icheng@nvidia.com)
- **1.4 Record:** This is an explicit test-result bug. The word “Skip”
  describes the correction to an observable failure.

### Phase 2 — Diff analysis

- **2.1 Record:** One file,
  `tools/testing/selftests/resctrl/cat_test.c`, with **22 insertions and
  one deletion**. The single hunk adds `cat_feature_check()` and changes
  the `l3_cat_test.feature_check` initializer.
- **2.2 Record:** Previously, L3 resource presence admitted the test.
  `cat_run_test()` then returned the mask helper’s error, which the
  runner counted as a failure. The new callback retains the resource
  check and tests for an exclusive mask before admitting `L3_CAT`. A
  false callback result takes the runner’s existing skip-and-cleanup
  path. [Original test](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/cat_test.c:224) ·
  [Runner](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrl_tests.c:152)
- **2.3 Record:** The bug is a missing eligibility check.
  `get_mask_no_shareable()` computes the longest contiguous run in
  `full_mask & ~shareable_mask`. When that expression is zero, the
  helper returns `-1`. The old failure therefore occurs before the
  allocation measurement. [Mask calculation](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrlfs.c:499)
- **2.4 Record:** The fix is narrow and correct for an all-shareable
  mask. There is one diagnostic drawback: the helper also returns `-1`
  for mask-file errors. The patch can therefore classify a missing or
  malformed file as a skip and print that all bits are shareable. I
  confirmed both cases. Eligible runs also read the masks again inside
  `cat_run_test()`. [Mask reader](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrlfs.c:341)

### Phase 3 — Git history

- **3.1 Record:** Blame and the introducing diff identify
  `b6dfac9486867`, “Exclude shareable bits from schemata in CAT test,”
  as the origin of the empty-mask failure path. Ancestry checks place it
  in **v6.9-rc1**, outside v6.8, and in local `HEAD`. `c603ff5bb830b`
  subsequently introduced the generic feature callback used here.
- **3.2 Record:** There is no `Fixes:` target to follow. I checked the
  blame-identified introducing commit directly.
- **3.3 Record:** Local file history includes `5339792bd64bd`, which
  named `L3_CAT`, and `08d592641ed06`, which reduced L2 interference
  during measurement. The latter is also the preceding change to this
  file in the candidate’s history. Neither corrects empty-mask
  classification.
- **3.4 Record:** The path-limited author search found this candidate as
  Richard Cheng’s only matching resctrl selftest commit on
  `origin/master`. The local `MAINTAINERS` lists reviewer Reinette
  Chatre for resctrl and committer Shuah Khan for kselftest. Reviewer
  Ilpo Järvinen authored the mask helper. [Resctrl
  maintainers](/home/sasha/linux-cve/MAINTAINERS:22916) · [Kselftest
  maintainer](/home/sasha/linux-cve/MAINTAINERS:14225)
- **3.5 Record:** The resource check, mask helper, and runner skip path
  all exist at `HEAD`. The patch introduces no dependency on another
  commit in the submission series.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the committed diff to **v5** by patch
  ID and found v1 through v5. Ilpo reviewed v2. Reinette requested
  platform-neutral wording and a standalone submission, reviewed v5, and
  asked Shuah to take it into kselftest’s `next` tree. I found no NAK or
  stable nomination in the retrieved review threads. [v2 review](https:/
  /lore.kernel.org/r/caa75960-6f21-3ae8-cb29-
  d5b08d89e74b@linux.intel.com) · [v4 feedback](https://lore.kernel.org/
  r/1eb20140-66e6-4e2e-b6e9-5172cfa29bbc@intel.com) · [v5
  discussion](https://lore-
  kernel.gnuweeb.org/lkml/20260821003908.12977-1-icheng%40nvidia.com/T/)
- **4.2 Record:** `b4 dig -w` confirmed that recipients included Tony
  Luck, Reinette Chatre, the x86 maintainers, Shuah Khan, Chen Yu, Ilpo
  Järvinen, `linux-kernel`, and `linux-kselftest`. The two recorded
  reviewers were Ilpo and Reinette. [Original
  recipients](https://lists.openwall.net/linux-kernel/2026/08/21/27)
- **4.3 Record:** Richard reported the failure on arm64 MPAM. Chen
  independently confirmed observing the issue and posted `resctrl_tests
  -t L3_CAT` output with **one skip and zero failures** after the
  change. The total affected population is unknown. [Author’s report](ht
  tps://lore.kernel.org/r/20260526024251.7895-1-icheng@nvidia.com) ·
  [Independent test](https://lore.kernel.org/r/c9bee1ad-10f8-4e69-8d90-
  609cdd72580e@intel.com)
- **4.4 Record:** In v2–v4 this was patch 1 of 3. Its siblings addressed
  arm64 cache flushing and `L3_NONCONT_CAT` vendor detection. The author
  split this fix out in v5 at Reinette’s request. The local build
  confirms it stands alone. [Series](https://lore.kernel.org/r/202607220
  35943.32337-1-icheng@nvidia.com) · [v5 changelog](https://lkml.indiana
  .edu/hypermail/linux/kernel/2608.2/09169.html)
- **4.5 Record:** Direct stable-archive searches returned HTTP 403/404,
  and the fallback search produced no separate stable discussion I could
  verify. Broader stable-list history remains **unverified** and carries
  no weight in the decision.

### Phase 5 — Code semantics

- **5.1 Record:** `cat_feature_check()` is the only new function. The
  only changed caller binding is `l3_cat_test.feature_check`.
- **5.2 Record:** `main()` dispatches enabled tests to
  `run_single_test()`, which calls the feature callback after
  `test_prepare()` mounts resctrlfs. This runs in the userspace selftest
  process. [Dispatch](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrl_tests.c:355) ·
  [Preparation and callback](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrl_tests.c:96)
- **5.3 Record:** The new callback calls
  `test_resource_feature_check()`, `get_mask_no_shareable()`, and
  `ksft_print_msg()`. The first checks resource presence. The second
  reads `cbm_mask` and `shareable_bits` and computes the exclusive
  portion. [Resource check](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrlfs.c:901) · [Mask
  helper](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrlfs.c:499)
- **5.4 Record:** A root invocation of `resctrl_tests -t L3_CAT`, or a
  suite run including it, reaches this path when the setup checks pass.
  The executable skips before dispatch for non-root users.
  [Selection](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrl_tests.c:280) · [Effective-
  UID check](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrl_tests.c:344)
- **5.5 Record:** CMT and MBA already combine resource presence with
  test-specific eligibility checks. The L2 and L3 non-contiguous CAT
  tests have their own `sparse_masks` check. Only `L3_CAT` uses the
  exclusive-mask helper in the local selftests. [CMT](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/cmt_test.c:206) ·
  [MBA](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/mba_test.c:212) · [Non-contiguous
  CAT](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/cat_test.c:352)

### Phase 6 — Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The unchecked callback and failing run path are
  present. The local MPAM driver explicitly sets `shareable_bits` to the
  full default mask for L3, and resctrlfs exports those values. This
  verifies the triggering configuration from the target tree itself.
  [MPAM assignment](/home/sasha/linux-
  cve/drivers/resctrl/mpam_resctrl.c:1226) · [Default
  bitmap](/home/sasha/linux-cve/include/linux/resctrl.h:405) · [Mask
  export](/home/sasha/linux-cve/fs/resctrl/rdtgroup.c:1015)
- **6.2 Record:** **Clean apply.** The local file and candidate preimage
  have the identical blob ID `371a2f26dc47b`. `git apply --check
  --index` passed. Applying the patch to a temporary copy produced the
  upstream postimage `0a417267dd744`, and the selftest built
  successfully.
- **6.3 Record:** The local file history and current callback show no
  equivalent fix. In a controlled test of the unpatched callbacks, equal
  masks still made `cat_run_test()` return `-1`.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for runtime criticality. The changed
  file belongs to the userspace resctrl validation suite. The kernel’s
  cache-allocation implementation and ABI are outside the diff.
- **7.2 Record:** The local subsystem history shows active maintenance,
  including CAT measurement changes in May 2026 and Hygon fixes in
  January 2026. The exclusive-mask failure path predates both groups of
  changes.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are people validating kernels on
  systems with L3 allocation support and no exclusive L3 portion. Arm
  MPAM supplies a concrete example in this checkout.
- **8.2 Record:** Once the test reaches the mask check, equal full and
  shareable masks deterministically trigger the false failure. Timing
  and load are irrelevant. An ordinary unprivileged invocation exits at
  the root check.
- **8.3 Record:** **MEDIUM for kernel validation.** A valid platform
  receives a failed TAP result, and a failure affects the suite’s exit
  status. The demonstrated impact is to testing. [Result
  handling](/home/sasha/linux-
  cve/tools/testing/selftests/resctrl/resctrl_tests.c:157) · [Suite exit
  accounting](/home/sasha/linux-
  cve/tools/testing/selftests/kselftest.h:399)
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  removes an independently observed false failure and preserves test
  admission when an exclusive portion exists. The main cost is reduced
  visibility of genuine mask-file errors in the TAP result, although the
  reader still prints its error.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a local driver that
  produces the triggering masks, independent test output, subsystem
  review, an exact preimage match, and successful local builds and
  callback checks. Evidence against is confined to the overbroad skip on
  mask-read errors and the test-only impact. A local hardware run and
  exhaustive stable-list history remain unverified.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Equal masks leave no usable
  portion. Independent TAP output and local callback checks confirm the
  skip. |
  | Fixes a real user-visible bug | PASS | Two correspondents observed
  the false failure. |
  | Important issue | PASS | A valid hardware configuration fails kernel
  validation. Severity is medium under the local rule covering real bugs
  that bother users. |
  | Small and contained | PASS | One selftest file, 22 insertions and
  one deletion. |
  | No new feature or API | PASS | Uses the existing eligibility
  callback and skip mechanism. |
  | Applies to this tree | PASS | Exact preimage, clean apply check,
  matching postimage, successful build. |

- **9.3 Record:** No special exception is needed. This qualifies as a
  demonstrated correctness fix under the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9).
- **9.4 Record:** The concrete improvement to v7.3.6 validation
  outweighs the bounded diagnostic drawback. The upstream patch can be
  used unchanged.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit with a path-limited subject search on
`origin/master`. `git show` confirmed the SHA, subject, body, author,
committer, and six trailers. |
| 2 | Inspected the patch, `--numstat`, test body, mask readers, and
runner. Confirmed one hunk, its exact scope, both result paths, and the
shared error return. |
| 3 | Ran bounded `git blame`, inspected `b6dfac9486867`, checked
ancestry against release tags and `HEAD`, and searched the file and
author histories by path. Verified the introducing release, callback
origin, neighboring commits, and existing prerequisites. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Retrieved all five revision
threads and read the relevant reports and replies. The direct web view
failed, but the downloaded mailboxes supplied the discussion. Stable-
specific searches were inconclusive. |
| 5 | Used `git grep` and source inspection to trace selection,
privilege and mount checks, callback dispatch, helper calls, sibling
callbacks, and TAP accounting. |
| 6 | Checked the version with `git describe` and the Makefile. Compared
Git blobs, ran the indexed apply check, applied the candidate in `/tmp`,
and built the original and patched executables. Both listed `L3_CAT`.
The reviewed checkout was unchanged. |
| 7 | Read the relevant `MAINTAINERS` entries and the last 20 path-
limited subsystem commits. Confirmed ownership, activity, and userspace
scope. |
| 8 | Exercised the real before-and-after callbacks with controlled
resource presence and mask reads. Equal masks changed from `-1` during
execution to skip during admission. A usable exclusive mask passed
admission in both builds. Missing and malformed mask data also changed
from failure to skip. A normal local invocation exited at the non-root
check, so the local run did not exercise physical CAT hardware. |
| 9 | Checked the evidence against `Documentation/process/stable-kernel-
rules.rst`. The decision relies on verified local applicability,
callback behavior, and the independent tester’s report. |

**YES**

 tools/testing/selftests/resctrl/cat_test.c | 23 +++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/resctrl/cat_test.c b/tools/testing/selftests/resctrl/cat_test.c
index 371a2f26dc47b..0a417267dd744 100644
--- a/tools/testing/selftests/resctrl/cat_test.c
+++ b/tools/testing/selftests/resctrl/cat_test.c
@@ -357,11 +357,32 @@ static bool noncont_cat_feature_check(const struct resctrl_test *test)
 	return resource_info_file_exists(test->resource, "sparse_masks");
 }
 
+static bool cat_feature_check(const struct resctrl_test *test)
+{
+	unsigned long mask;
+
+	if (!test_resource_feature_check(test))
+		return false;
+
+	/*
+	 * Test requires an exclusive cache portion. Some platforms may
+	 * legitimately report all bits as shareable, skip the test if that
+	 * is the case.
+	 */
+	if (get_mask_no_shareable(test->resource, &mask)) {
+		ksft_print_msg("All %s bits are shareable, test requires an exclusive cache portion\n",
+			       test->resource);
+		return false;
+	}
+
+	return true;
+}
+
 struct resctrl_test l3_cat_test = {
 	.name = "L3_CAT",
 	.group = "CAT",
 	.resource = "L3",
-	.feature_check = test_resource_feature_check,
+	.feature_check = cat_feature_check,
 	.run_test = cat_run_test,
 	.cleanup = cat_test_cleanup,
 };
-- 
2.53.0

