Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873910;
	b=K0cRmGAPseIEix3ggJDE7thGJ6+T80IeoLAJh/1H9W0ZO8bfdC9QxVOkGRPP2WG92+1/
	 qCWehVRDeKHONqMWvO7oC2Bqil3jwiPf9dvYLvo/jCxiDvc6r+FR7uucHRu7xYG8Y5VyS
	 PYOO49OL580zFLqMcKDHBGWav06C7V9q0RyDojuAqlWX1wqNjZioXPFuvpT6HWNeFva5e
	 t0joWNxoxJL98heeaYFmg9etiG6f3H4gHc43JF6qFF/PEBpiyHV58hl0Aq1/BfpmSBxB4
	 agvWeptPtuLEdO9oiNzHw1ozQA8k/MaPmIuj0ko6gwlTHAm0YCjwBFPTh1cWWaRKVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=69l38VD6VcK65JIyp3Dpre4vk865dRUt7EsGAluMlK8=;
	b=HR/++KAq1uwMBlbQ0Q63UVzaV6QMPG9lUT6G1r9dbRtuMPTIHpxQeZ8Q3atXs/fLwReV
	 bqpj6BqHG1qPnL+XLV9BWmO2nk0EQnej+bsD1U8YoIuWylIXlA6Xs/Z2lFO4zPeB3q7sj
	 /42eBaQUvJpqDvBK/TW16y7mk2lJuJ8YnLhHRGXm/0eBOxY+W2ABQHzOZUJpP9zQ+vg7n
	 xb1L6ocvO6LIT12dFqeA8usvE4qH1lM+mlc1zAIknLLjdTGsJbDXh13ONeN9j/IR6DOxa
	 nFF9WJy690Cp6QZvsHAtqLkPKbJrzUFSsV8wEIzIwE3Ts+RHIpYGjArd+YkQ+qxupUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2GlW4mP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18576073526;
	Mon, 21 Dec 2026 17:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2GlW4mP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D15A1F000E8;
	Mon, 21 Dec 2026 17:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873910;
	bh=69l38VD6VcK65JIyp3Dpre4vk865dRUt7EsGAluMlK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m2GlW4mPZft3+KdAlZ6kgkhPKzE8kuU3bacIttRSif/C6TLCs7WOGG2HeRVXEEBJN
	 f4yvQfQ/mn9RyMBp6e/j9f73QCZU1EkHdwTWgonwQGOBq9UKUiW5+DOwAstXPxx1WL
	 Kg2tvE12IeGeQVu14/9gNHCfJNIjJCguIis1BLEHaD0Zr2yiY18WQ0fxHDqR9WPI0N
	 uy5HoJCTompyz/E4/V2TlXmeVPWgGQt4WaKpatnzEILLqhMp19GW0k2uwKUgrWa4H0
	 DRje1qogVJj/N5rVGUf6hOLoQNEB2U3AdK7++ilqrECRXXLuW4kAFlj+2oE9x9FKDY
	 7Pl/NCr9iXDiQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lu Baolu <baolu.lu@linux.intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	dwmw2@infradead.org,
	joro@8bytes.org,
	will@kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] iommu/vt-d: Use old domain parameter when attaching the blocking domain
Date: Mon, 21 Dec 2026 11:55:00 -0500
Message-ID: <20261221171316.1184659-385-sashal@kernel.org>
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

From: Lu Baolu <baolu.lu@linux.intel.com>

[ Upstream commit 91b55eb171cb72c9d0bb8c5bb1dfb32606a2cca7 ]

blocking_domain_attach_dev() drops the old domain’s iopf reference using
info->domain, but that value may already be cleared by
device_block_translation().

On attach failure fallback paths, this can cause the function to drop a
NULL-domain ref instead of @old, leaking the real old-domain reference.
Repeated leaks grow info->iopf_refcount, keep the device stuck on the
iopf queue, and can trigger WARN_ON(info->iopf_refcount) when PRI is
disabled.

Use the core-provided @old parameter directly. It always identifies the
correct domain to release and matches other attach paths.

Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
Reviewed-by: Kevin Tian <kevin.tian@intel.com>
Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: backport. It's a one-line fix, it applies cleanly to
this tree (v7.3.6), and 7.3.y has every other patch of the same 9-patch
pull request except this one. Two of those (patches 7 and 8) left the
tree with a reference leak that this patch fixes.

## Phase 1: Commit message

- **1.1 Subject:** `iommu/vt-d`, verb "Use". It changes
  `blocking_domain_attach_dev()` to drop the IOPF reference through the
  `@old` argument instead of `info->domain`.
- **1.2 Tags:** Author is Lu Baolu (VT-d maintainer). Reviewed-by Kevin
  Tian, committed by Joerg Roedel. There is no Fixes:, Cc: stable,
  Reported-by or Link:, which is expected for this pipeline.
- **1.3 Body:** `info->domain` may already be NULL because
  `device_block_translation()` cleared it. On the attach-failure
  fallback paths the function then drops nothing (a NULL domain) and
  leaks the real old domain's IOPF reference. Each leak raises
  `info->iopf_refcount`, which keeps the device on the IOPF queue and
  triggers `WARN_ON(info->iopf_refcount)` when PRI is disabled.
- **1.4 Hidden fix?** No. It openly describes a reference-count leak.

## Phase 2: Diff

- **2.1:** One file, `drivers/iommu/intel/iommu.c`, +1/−3 lines, one
  function (`blocking_domain_attach_dev`).
- **2.2:**
  - Before: `iopf_for_domain_remove(info->domain ? &info->domain->domain
    : NULL, dev)`.
  - After: `iopf_for_domain_remove(old, dev)`.
- **2.3:** Reference-count leak (a missing put).
- **2.4:** The change is obviously correct.
  - In the normal case `old` and `info->domain` name the same domain, so
    nothing changes.
  - When the old domain is the identity domain, `info->domain` is NULL
    and `old` has no `iopf_handler`. Both versions do nothing.
  - On first probe `old` is NULL, and `iopf_for_domain_remove()` returns
    early for NULL.
  - It differs only when `info->domain` was NULLed but the old domain's
    reference is still held, which is exactly the leak case.

## Phase 3: Git history

- **3.1 Blame:** The `info->domain` lookup came from 17fce9d2336d ("Put
  iopf enablement in domain attach path", v6.16 cycle). The `old`
  parameter came from fd714986e4e46e (2025). Both are in v7.3.
- **3.2 No Fixes: tag.** The leak path became real through 236dd58fabd2e
  ("Fix iopf_refcount leak on RID domain replacement", in v7.3). After
  it, `intel_iommu_attach_device()` puts the old domain's reference back
  on failure, after `device_block_translation()` has already cleared
  `info->domain`.
- **3.3 Series:** Mainline 91b55eb171cb7 is patch 6/9 of Lu Baolu's v7.4
  VT-d pull request. The original posting was patch 5/7 of "iommu/vt-d:
  Fix issues reported by Sashiko". `git log v7.3..HEAD --
  drivers/iommu/intel/` shows the other patches already in 7.3.6:
  - 1/9: 3ec31b7d4836f
  - 2/9: 675c262914630
  - 3/9: c4ea4386c808c
  - 4/9: 84a99c4bf8cda
  - 5/9: d9ea309f76d4a
  - 7/9 "Fix iopf refcount leak in nested attach": 689d18e8e2510
  - 8/9 "Drop old iopf ref only after attach succeeds": 23a6748ee12e6
  - 9/9: b7fafd14c6f5e

  Patch 6/9 is the only one missing.
- **3.4 Author:** VT-d maintainer.
- **3.5 Dependencies:** None. The `old` parameter already exists here.

## Phase 4: Mailing list

- **4.1:** `b4 dig` found the pull-request copy,
  `20260928032722.2868623-7-baolu.lu@linux.intel.com`. `lei` found the
  original, `20260909075106.738691-6-baolu.lu@linux.intel.com`, which
  matches the committed diff.
- **4.2:** Sent to Joerg Roedel, Will Deacon, Robin Murphy, Jason
  Gunthorpe and Kevin Tian, Cc iommu@ and LKML. Kevin Tian gave
  "Reviewed-by for entire series". Baolu replied "Queued for
  iommu/next."
- **4.3:** The cover letter says the bugs were found by Sashiko review.
  There is no user report.
- **4.4:** Patches 6 and 7 of the original posting (7/9 and 8/9 in the
  pull request) are the ones that make nested and identity attach keep
  the old reference until success. That design relies on this patch to
  release the reference on the blocking fallback.
- **4.5:** No NAKs. Patch 1/7 had Cc: stable; this one didn't.

## Phase 5: Code semantics

- **Callers:** The core's `__iommu_device_set_domain()` falls back on
  failure with `IOMMU_SET_DOMAIN_MUST_SUCCEED` and calls
  `__iommu_attach_device(group->blocking_domain, dev, old_domain)`.
  Release also calls it:
  `release_domain->ops->attach_dev(release_domain, dev, group->domain)`,
  since `intel_iommu_ops.release_domain = &blocking_domain`.
- **Leak scenarios in this tree:**
  - **Paging attach fails:** `intel_iommu_attach_device()` clears
    `info->domain`, `dmar_domain_attach_device()` fails, and
    `iopf_for_domain_replace(old, domain)` restores the old reference.
    The blocking fallback then removes NULL, so the reference leaks.
  - **Identity attach fails (made reachable by 23a6748 in 7.3.6):**
    pass-through setup fails and the old reference is now kept. The
    blocking fallback leaks it. Before 23a6748 the identity path dropped
    the reference early, so this case did not leak.
  - **Nested attach fails:** same pattern after 689d18e8e2510.
- **Consequence:** At device release, `intel_iommu_disable_iopf` / PRI
  disable hits `WARN_ON(info->iopf_refcount)` at
  `drivers/iommu/intel/iommu.c:923`, and the device stays on the IOPF
  queue.

## Phase 6: This tree

- `git describe HEAD` = v7.3.6. The buggy line is at
  `drivers/iommu/intel/iommu.c:2904`, unchanged from mainline.
- `git apply --check` of the mainline patch succeeds.
- No other fix for this is present.

## Phases 7–8: Impact

- **Who:** Intel VT-d systems using IOPF-capable domains (iommufd fault
  hwpt, nested). Peripheral but real.
- **Trigger:** A domain attach has to fail (ENOMEM, or pass-
  through/PASID setup failure) while the old domain holds an IOPF
  reference. That is rare.
- **Severity:** MEDIUM. A refcount leak, a stuck IOPF queue membership
  and a WARN_ON on release. With `panic_on_warn` the WARN becomes a
  crash.
- **Risk:** Very low. It's one line, and it is a no-op wherever the old
  and new lookups agree.

## Phase 9: Synthesis

**For:**
- It's a real refcount bug in the error-recovery path.
- The fix is trivial, obviously correct, and reviewed by Kevin Tian.
- The tree already has patches 7/9 and 8/9, which depend on the blocking
  path using `old`. With 23a6748 present, the identity-failure fallback
  now leaks where it didn't before, so leaving this out keeps the series
  inconsistent.
- It applies cleanly.

**Against:**
- The trigger is rare, it was found by code review (no user report), and
  the visible symptom is a WARN rather than a crash.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct | PASS |
| 2. Real bug | PASS |
| 3. Important issue | PASS (moderate: refcount leak plus WARN, and it
completes a backported series) |
| 4. Small and contained | PASS (1 line) |
| 5. No new features | PASS |
| 6. Applies to this tree | PASS |

No exception category applies.

## Verification

- [Phase 1] Read the commit message of mainline 91b55eb171cb7. Tags are
  Reviewed-by Kevin Tian and SoBs from Baolu and Joerg; no Fixes:, Cc:
  stable or Reported-by.
- [Phase 2] The diff removes the `info->domain` lookup and passes `old`.
  I read `iopf_for_domain_remove()` in `iommu.h:1279`; it returns early
  for NULL or a domain with no `iopf_handler`.
- [Phase 3] `git blame` on lines 2898–2907 shows 35a99c54dd60,
  fd714986e4e4 and 17fce9d2336d. `git merge-base --is-ancestor`
  confirmed 17fce9d and 236dd58 are in v7.3.
- [Phase 3] `git log v7.3..HEAD -- drivers/iommu/intel/` shows the other
  series patches backported. `git show 23a6748ee12e6` and
  `689d18e8e2510` confirmed the upstream SHAs 5fbb0fa7327667 and
  83871c3ae10e3.
- [Phase 3] `git log stable/master -- drivers/iommu/intel/iommu.c` shows
  mainline order 91b55eb → 83871c3 → 5fbb0fa.
- [Phase 4] `b4 dig -c` found the pull-request message. `lei q` for
  `m:20260909075106.738691-6` fetched the original thread (10 messages):
  the cover letter, Kevin's Reviewed-by for the whole series, and
  Baolu's "Queued for iommu/next". No objections.
- [Phase 5] Read `__iommu_device_set_domain()`
  (`drivers/iommu/iommu.c:2396`), which falls back to the blocking
  domain with `old_domain`. Read the release path (`iommu.c:587`), and
  `intel_iommu_attach_device()`, `identity_domain_attach_dev()` and
  `intel_nested_attach_dev()` in this tree. All call
  `device_block_translation()` first, which clears `info->domain`, and
  keep the old reference on failure.
- [Phase 5] Confirmed `WARN_ON(info->iopf_refcount)` at
  `drivers/iommu/intel/iommu.c:923` and `.release_domain =
  &blocking_domain` at line 4067.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  mainline patch says APPLIES.
- UNVERIFIED: how often attach failures happen in the field (the bug
  came from code review, not a reported crash).

**YES**

 drivers/iommu/intel/iommu.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index fddb624af7c17..e3ec7f3b78261 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -2899,9 +2899,7 @@ static int blocking_domain_attach_dev(struct iommu_domain *domain,
 				      struct device *dev,
 				      struct iommu_domain *old)
 {
-	struct device_domain_info *info = dev_iommu_priv_get(dev);
-
-	iopf_for_domain_remove(info->domain ? &info->domain->domain : NULL, dev);
+	iopf_for_domain_remove(old, dev);
 	device_block_translation(dev);
 	return 0;
 }
-- 
2.53.0

