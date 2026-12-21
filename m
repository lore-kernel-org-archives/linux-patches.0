Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873818;
	b=1VyuyfTHJj4LtSs2tnod3495pQSfrSN9PScmCknc4uDKs14/2OZbYKcqlPTAQ5oiBMZq
	 yYQyhjlkZGmggP8dDLfO4AXdNuTLcxqfcX8QZ4YccBwmtJq4xEFV9lr1/mhO3ZOyACIDw
	 zVHcBaEfChARU6njCFRBCKP/Lbfsd2TewqjDyL2MptDpUPotWF9wT16ykjaWIqfONwcJP
	 x+p49zc2ci7oEsRF91CTBAYpy5qyMel/gOiHYsROxznnoYX3Y3iZ00gVwDwNOIbbhLbEr
	 +wuic6gGF6EKVIou1Ii/EfyMfZ7ITe3aJxvHa732NYQyzKkWiL0unF+UxeXv9XmrnVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873818;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+Hluo4YGznh/Xbe4Pmu9dNFbziucz/HZO1UK2aDNv1Q=;
	b=D0DadfEIXqe8Kbmme8OMWofRydAMaGOegf6k0YuMmnkj/kcaNwgzla04PPSaDxoxajRs
	 wWJ9k1CmuSMsjsdFTOdYubNBxwb/EMM80jZotp5PQPxKRMw4T/VkZi5/QuF+/IEK4WUED
	 B8XMnXzFivapaW5UdbNv0UsZE26JVWPsD/V6EpiTyuyacdk2PnhNtmyRICQYfobkFGI/d
	 E2QWb8lxcW9aZUjacCbN60rniF6efwcgQFLF3MpwiZK8ceOvKSEHlMsVZeXoe6EkVZ+N/
	 /U9/rrkESABrJTNIs8lbJQOecGiOvsWBTdQDqgAKoW+v1hAeHsuOmOx8nC7c7yF11lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH1JT5md;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C569E60839E4;
	Mon, 21 Dec 2026 17:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH1JT5md
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EF3A1F000DC;
	Mon, 21 Dec 2026 17:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873818;
	bh=+Hluo4YGznh/Xbe4Pmu9dNFbziucz/HZO1UK2aDNv1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UH1JT5mdeg5wtx5ZROXwvbtHNMCy/JJnskJcMebnqSemjt+SQ1YI3pwrR8hYn/nBs
	 ppNp1btTfwTBAiisHFZ+mMVFHG44kzkf7XQs4uXquJMbgnR5k7K2kS0jV8VayV3d1l
	 jh9wIofFhG5UU0L0YqnVow73poAIaTdTJusJkU/v29gjSxxDBys7jhs42B1xYRpM+J
	 V7ai1gvvN7GkGK8Z4k+SEu96DOXTzFXmo3wFZOIcx0msTRdttI8jF5M7WUvOV0Vobq
	 qi5Wng7eHarOk9i0okpb+NdhI5NLZ+qAa9DzDsNEf6Me8RwPH2AE8vvCeiLdAv8x/V
	 fo3mBL52ezb+w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vasant Hegde <vasant.hegde@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Akshata V Unkal <Akshata.VUnkal@amd.com>,
	Nathan Blomquist <nblomquist@gmail.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	joro@8bytes.org,
	will@kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] iommu/amd: Mark v2 page tables incoherent on Cezanne
Date: Mon, 21 Dec 2026 11:54:13 -0500
Message-ID: <20261221171316.1184659-338-sashal@kernel.org>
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

From: Vasant Hegde <vasant.hegde@amd.com>

[ Upstream commit 10bcc637f7a657725dd8bbcc2b30d027acee6f2d ]

DMA fails on Cezanne (family 19h, model 50h) when a device is placed in
an IOMMU v2 paging domain due to missing coherency setting in IOMMU HW.
The IOMMU walks v2 page tables without observing CPU writes still held
in the cache. v1 PTEs have a Force Coherent bit, which the driver sets
on every entry, but the v2 format has no equivalent bit, so v2 walks
are not kept coherent.

Set PT_FEAT_DMA_INCOHERENT for v2 domains on this CPU so the generic
page-table code clflushes table memory before the IOMMU reads it.

Link: https://lore.kernel.org/linux-iommu/CACOV87VBwH+R3eSBEOuz8hk7OaT63+A9m6ipPSW5wt1VhHMFPg@mail.gmail.com/
Cc: Mario Limonciello (AMD) <superm1@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>
Tested-by: Akshata V Unkal <Akshata.VUnkal@amd.com>
Co-developed-by: Nathan Blomquist <nblomquist@gmail.com>
Signed-off-by: Nathan Blomquist <nblomquist@gmail.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Tested-by: Nathan Blomquist <nblomquist@gmail.com>
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6081
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This 7.3 tree should take the Cezanne v2 coherency quirk. DMA domains
that use AMD IOMMU v2 page tables on that CPU are walked from memory the
IOMMU does not snoop, so devices fault or fail to come up. The fix is a
small, tested CPU check that turns on the existing cache-flush path.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [iommu/amd] [Mark] [v2 page tables incoherent on
Cezanne (family 19h, model 50h)]. The subject is a hardware workaround,
not a new feature.

**Step 1.2.** Record:
- Link: https://lore.kernel.org/linux-iommu/CACOV87VBwH+R3eSBEOuz8hk7OaT
  63+A9m6ipPSW5wt1VhHMFPg@mail.gmail.com/
- Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6081
- Cc: Mario Limonciello (AMD), Alex Deucher
- Tested-by: Akshata V Unkal (AMD), Nathan Blomquist (reporter)
- Co-developed-by / Signed-off-by: Nathan Blomquist
- Signed-off-by: Vasant Hegde, Joerg Roedel
- Reviewed-by: Jason Gunthorpe, Mario Limonciello (AMD)
- No Fixes: tag (expected for this review)
- Upstream commit in this repo:
  `10bcc637f7a657725dd8bbcc2b30d027acee6f2d` (committed 2026-11-27,
  `v7.4-rc4-10`)

**Step 1.3.** Record: On Cezanne, placing a device in an IOMMU v2 paging
domain breaks DMA. The IOMMU walks v2 page tables without seeing CPU
writes that are still in cache. v1 PTEs have a Force Coherent bit, which
this driver sets on every v1 table (`PT_FEAT_AMDV1_FORCE_COHERENCE` is
force-enabled in `drivers/iommu/generic_pt/fmt/iommu_amdv1.c`). The v2
format has no equivalent bit. The fix sets `PT_FEAT_DMA_INCOHERENT` so
the generic page-table code `clflush`es table memory before the IOMMU
reads it. The reporter's symptom, from the linked thread, is Navi GPU
init failure (RX 6600 and RX 5500 XT on a Ryzen 5 5600G): IOMMU page
faults, PSP firmware load failure, probe `-22`. Identity mapping works.
Cache flushing passes; two `MFENCE`s without a flush still fail.

**Step 1.4.** Record: This is an explicit hardware bug fix, not a
disguised cleanup.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `drivers/iommu/amd/iommu.c`. About +16
lines. New helper `amd_iommu_force_incoherent()`, and a feature-bit
update inside `amd_iommu_domain_alloc_paging_v2()`. Single-file surgical
change.

**Step 2.2.** Record:
- Before: every v2 domain is created with only
  `PT_FEAT_X86_64_AMD_ENCRYPT_TABLES` plus a flush-range feature. No
  cache flush of page-table memory.
- After: on family `0x19` model `0x50` only, the domain also gets
  `PT_FEAT_DMA_INCOHERENT`, and `domain->iommu.iommu_device` is set to
  the allocating device so `pt_iommu_init()` accepts the feature
  (`WARN_ON(!iommu_device)` returns `-EINVAL` otherwise).
  `pt_iommu_zero()` keeps a caller-supplied `iommu_device`. Other CPUs
  are unchanged.

**Step 2.3.** Record: Hardware workaround / cache-coherency fix. On x86,
`iommu_pages_flush_incoherent()` is `clflush_cache_range()` and does not
use the device pointer for DMA mapping. Intel already sets
`iommu_device` to the same `dev` argument when it enables
`PT_FEAT_DMA_INCOHERENT`. The v2 format list in `iommu_x86_64.c` already
allows that feature.

**Step 2.4.** Record: The change is obviously limited to one CPU model.
Regression risk is low: non-Cezanne systems keep the old flags; Cezanne
v2 maps pay for `clflush`, which is the behavior that makes DMA work.
Jason Gunthorpe later asked for a viommu block if stage-2 is non-
coherent and noted this may be missing BIOS programming. That extra
restriction is not in the merged patch, and nothing in `v7.4` reverts or
replaces this commit. The merged clflush itself matches what the
reporter and AMD tested.

## Phase 3: Git history

**Step 3.1.** Record: `amd_iommu_domain_alloc_paging_v2()` comes from
`789a5913b29c25` ("iommu/amd: Use the generic iommu page table",
2025-11-05, `v6.18-rc3-20`). That commit is an ancestor of `v7.3.6`. v1
force-coherence is older generic-PT behavior and is present here.

**Step 3.2.** Record: No Fixes: tag. The user-visible spike the reporter
bisected is `bf5bdfd1f8d4` ("iommu/amd: Force identity mode for selected
GPUs only", committed 2026-09-24, described as `v7.3-rc4-4`). That
commit is in `v7.4` and is not an ancestor of `v7.3`, `v7.3.6`, or
`v7.3.10`. It narrows identity mapping so ordinary PASID-capable GPUs
get a translated domain. It is not required for this patch to apply or
to be correct.

**Step 3.3.** Record: The v2 allocator, `PT_FEAT_DMA_INCOHERENT`, and
`pt_iommu_zero()`'s preservation of `iommu_device` are already in
`v7.3.6`. No follow-up fix to `drivers/iommu/amd/` between `10bcc637`
and `v7.4` changes this logic. Standalone patch, not part of a numbered
series.

**Step 3.4.** Record: Vasant Hegde is the AMD IOMMU developer who owns
this driver. Joerg Roedel applied it. Jason Gunthorpe (IOMMU core) and
Mario Limonciello (AMD) reviewed it. The reporter co-developed and
retested it.

**Step 3.5.** Record: Dependencies that this tree already has:
`PT_FEAT_DMA_INCOHERENT`, `struct pt_iommu.iommu_device`,
`pt_iommu_x86_64_init()` / `pt_iommu_zero()`, and
`amd_iommu_domain_alloc_paging_v2()`. The patch applies to the `v7.3.6`
function body as written. It does not depend on `bf5bdfd1f8d4`.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c
10bcc637f7a657725dd8bbcc2b30d027acee6f2d` found two messages, no later
revision of the committed diff:
- Bug report (2026-11-13): https://lore.kernel.org/linux-iommu/CACOV87VB
  wH+R3eSBEOuz8hk7OaT63+A9m6ipPSW5wt1VhHMFPg@mail.gmail.com/
- Patch (2026-11-20): https://lore.kernel.org/linux-
  iommu/20261120152308.76894-1-vasant.hegde@amd.com/

Jason's first reply (2026-11-20) gave Reviewed-by: "It seems OK to me
otherwise," and asked whether anything else is accidentally non-
coherent. His later reply (2026-11-23), after Vasant called it missing
BIOS programming, said a BIOS update might fix it and that viommu should
be blocked when stage-2 is non-coherent. Joerg still merged the original
diff on 2026-11-27. No NAK. No explicit stable nomination in the fetched
replies.

**Step 4.2.** Record: `b4 dig -w` shows the report went to Joerg Roedel,
Vasant Hegde, Suravee Suthikulpanit, and linux-iommu. The patch review
thread includes Will Deacon, Robin Murphy, Mario Limonciello, and Alex
Deucher.

**Step 4.3.** Record: Real machines, not a theoretical report. Ryzen 5
5600G (Cezanne, family 19h model 50h) plus Navi dGPUs. Failure is
reproducible across flush on/off on one kernel. AMD's Akshata V Unkal
also tested. The freedesktop AMDGPU item is the tracker the reporter and
Mario cite. The wide failure the reporter hit started in 7.4-rc1 because
that is when those GPUs stopped being forced into identity mode. The
incoherent v2 walk itself is older.

**Step 4.4.** Record: The committed patch is the single v1 from Vasant.
Nathan's earlier mail was a diagnostic that enabled
`PT_FEAT_DMA_INCOHERENT` for every AMD v2 domain and pointed
`iommu_device` at the IOMMU PCI device. The merged version narrows the
quirk to Cezanne and uses the endpoint `dev`, which is the same pattern
Intel uses and is enough on x86 because the flush ignores the pointer.

**Step 4.5.** Record: No stable-list discussion was retrieved. Lore
returned 403 for one patch URL; the bug report and both Jason replies
were fetched.

## Phase 5: Code paths

**Step 5.1.** Record: `amd_iommu_force_incoherent()` (new),
`amd_iommu_domain_alloc_paging_v2()` (modified).

**Step 5.2.** Record: `amd_iommu_domain_alloc_paging_v2()` is static and
is called only from `amd_iommu_domain_alloc_paging_flags()`, which is
`amd_iommu_ops.domain_alloc_paging_flags`. Callers:
- Default DMA domain setup in `drivers/iommu/iommu.c`
  (`__iommu_group_alloc_default_domain()`). If `dev->iommu->max_pasids`
  is non-zero, it passes `IOMMU_HWPT_ALLOC_PASID`.
- iommufd hardware page-table allocation, which can pass the same flag.

`max_pasids` is set from `pci_max_pasids()` capped by the IOMMU
(`dev_iommu_get_max_pasids()`). A PASID-capable PCI device on a GT-
capable AMD IOMMU therefore requests a v2 domain whenever the core
allocates a paging domain.

**Step 5.3.** Record: The allocator calls `pt_iommu_x86_64_init()`. With
`PT_FEAT_DMA_INCOHERENT`, map/unmap paths call
`iommu_pages_flush_incoherent()` → `clflush_cache_range()` on x86.

**Step 5.4.** Record: Reachable from device probe when a paging domain
is chosen, and from iommufd. On this 7.3 tree the default for a PASID-
capable device is still identity, unless memory encryption is on, SNP is
on, or the device is untrusted:

```3157:3180:drivers/iommu/amd/iommu.c
static int amd_iommu_def_domain_type(struct device *dev)
{
        ...
        if (pdev_pasid_supported(dev_data) &&
            !cc_platform_has(CC_ATTR_MEM_ENCRYPT) &&
            !amd_iommu_snp_en) {
                return IOMMU_DOMAIN_IDENTITY;
        }
        return 0;
}
```

That is the `v7.3.6` body. With SME, `iommu_subsys_init()` also forces
translated mode, `def_domain_type()` returns 0, and the core then
allocates a PASID-compatible domain, which this driver implements as v2.
`amd_iommu=pgtbl_v2` likewise builds v2 domains for devices that are not
pinned to identity. Those paths exist in 7.3 and do not get a coherent
walk. The 7.4 GPU-policy change only made v2 the common case for
discrete Navi GPUs; it did not create the broken allocator.

**Step 5.5.** Record: Intel sets the same feature and the same
`iommu_device = dev` pattern in `intel_iommu_domain_alloc_first_stage()`
and `intel_iommu_domain_alloc_second_stage()`. v1 AMD tables force
`PT_FEAT_AMDV1_FORCE_COHERENCE` instead, which v2 cannot express.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is `v7.3.6-9106-gd1461b6bd0c5b`,
Makefile `7.3.6`, branch `autosel`. `v7.3.6` contains
`amd_iommu_domain_alloc_paging_v2()` without the Cezanne check.
`PT_FEAT_DMA_INCOHERENT` and the x86 `clflush` helper are present.
Upstream `10bcc637` is not an ancestor of `v7.3` through `v7.3.10`. The
bug was introduced with generic v2 tables in 6.18, which this tree
includes.

**Step 6.2.** Record: Clean apply. The `v7.3.6` insertion point is the
same `cfg.common.features = BIT(PT_FEAT_X86_64_AMD_ENCRYPT_TABLES);`
followed by the `amd_iommu_np_cache` test. No conflicting rewrite of
that function in the 7.3 tags.

**Step 6.3.** Record: No other Cezanne v2 coherency fix in `v7.3.6` or
later 7.3 tags. `git log 10bcc637..v7.4 -- drivers/iommu/amd/` has no
follow-up to this change.

## Phase 7: Subsystem

**Step 7.1.** Record: AMD IOMMU driver (`drivers/iommu/amd/`).
Important: every DMA device behind that IOMMU, but the new behavior is
limited to Cezanne v2 domains.

**Step 7.2.** Record: Actively maintained. The v2 generic-PT conversion
is in-tree since 6.18 and is the code this fix hooks.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific. Cezanne (Ryzen 5000 APUs such
as the reported 5600G) when a device is given a v2 paging domain. On 7.3
that is SME/SNP (the driver intentionally stops forcing identity),
untrusted PASID devices, `amd_iommu=pgtbl_v2`, and iommufd PASID page
tables. Default non-SME desktop GPUs stay in identity mode until the 7.4
policy change, so the mass Navi regression the reporter bisected is not
the 7.3 default.

**Step 8.2.** Record: Trigger is "use a v2 domain on this CPU," which
7.3 still does for the cases above. An unprivileged user does not need a
special syscall; device probe and DMA setup hit it. iommufd is an
additional userspace path.

**Step 8.3.** Record: IOMMU page faults, device probe failure, and DMA
that does not see the page tables the CPU wrote. Stale PTEs can also
point DMA at the wrong page. Severity HIGH for machines that actually
allocate v2 domains. v1 domains are unaffected because they set Force
Coherent.

**Step 8.4.** Record: Benefit is restoring DMA on broken silicon for
every v2 domain this tree creates. Risk is a 16-line model check plus
`clflush` on that one CPU. No API, no new driver, no lock change.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: real DMA failure on shipping Cezanne silicon;
mechanism matches v1's force-coherent bit and Intel's incoherent-table
feature; patch is tiny; AMD and the reporter tested it; IOMMU
maintainers merged it; every helper it uses is already in 7.3.6; it
applies cleanly and does not depend on the 7.4 identity-policy commit.

Against: the widespread "GPU dead since 7.4-rc1" regression needs
`bf5bdfd1f8d4`, which is not in this tree, so most 7.3 Cezanne desktops
still identity-map PASID GPUs and never enter
`amd_iommu_domain_alloc_paging_v2()`. Jason asked for a viommu
restriction and questioned a silicon-ID workaround for a BIOS miss; that
extra restriction did not land. `clflush` costs extra cycles on Cezanne
v2 maps.

Unresolved: the freedesktop item body was not fetched beyond the lore
summary; no stable-list thread was found.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Model check plus an existing
   flush flag; two Tested-by tags; maintainer merge.
2. Fixes a real bug that affects users? PASS. v2 domains on this CPU
   fail DMA, and 7.3 still allocates those domains when identity mode is
   not forced.
3. Important? PASS. Device failure and bad DMA translations, HIGH on the
   affected path. Not a universal 7.3 boot crash.
4. Small and contained? PASS. One function, one CPU model.
5. No new features or APIs? PASS. Uses `PT_FEAT_DMA_INCOHERENT`, which
   this tree already implements.
6. Applies to this tree? PASS. The pre-fix function and its callees are
   in `v7.3.6`.

**Step 9.3.** Record: Hardware quirk for one CPU model. That is an
accepted stable category.

**Step 9.4.** The 7.4 policy change made this hit every discrete Navi
GPU, but the broken walk is already in this tree's v2 allocator. Leaving
it out keeps SME, untrusted, `pgtbl_v2`, and iommufd PASID users on
Cezanne failing in the same way. The patch does not need the 7.4 commit,
does not change other CPUs, and is the fix that upstream shipped.

Verification:
- [Phase 1] Parsed subject and tags from `git log -1 --format=fuller
  10bcc637f7a657725dd8bbcc2b30d027acee6f2d` and the local backport
  `f7f9b6229f6e07`. Tested-by, Reviewed-by, Link, and Closes match the
  prompt. No Fixes: tag.
- [Phase 2] Diff is `drivers/iommu/amd/iommu.c` only:
  `amd_iommu_force_incoherent()` plus `PT_FEAT_DMA_INCOHERENT` and
  `iommu_device = dev` in `amd_iommu_domain_alloc_paging_v2()`.
- [Phase 2] `pt_iommu_init()` returns `-EINVAL` on
  `PT_FEAT_DMA_INCOHERENT` without `iommu_device`
  (`drivers/iommu/generic_pt/iommu_pt.h`). `pt_iommu_zero()` restores a
  pre-set `iommu_device`.
- [Phase 2] x86 `iommu_pages_flush_incoherent()` is
  `clflush_cache_range()` (`drivers/iommu/iommu-pages.h`), same at
  `v7.3.6`.
- [Phase 2] v1 force-enables `PT_FEAT_AMDV1_FORCE_COHERENCE`
  (`drivers/iommu/generic_pt/fmt/iommu_amdv1.c`). v2 `iommu_x86_64.c`
  allows `PT_FEAT_DMA_INCOHERENT` and has no force-coherent feature.
- [Phase 2] Intel sets `dmar_domain->iommu.iommu_device = dev` next to
  the same feature bit.
- [Phase 3] `git blame` attributes the new lines to `f7f9b6229f6e07` and
  the surrounding allocator to `789a5913b29c25`. `git merge-base --is-
  ancestor 789a5913b29c25 v7.3.6` succeeded. `git describe` of that
  commit is `v6.18-rc3-20-g789a5913b29c2`.
- [Phase 3] `bf5bdfd1f8d4` is an ancestor of `v7.4` and not of `v7.3`,
  `v7.3.6`, or `v7.3.10`. `10bcc637` is `v7.4-rc4-10` and is not an
  ancestor of those 7.3 tags. No amd IOMMU follow-up between the fix and
  `v7.4`.
- [Phase 4] `b4 dig -c 10bcc637` and `-a` found the 2026-11-13 report
  and the 2026-11-20 patch. Fetched the report, Jason's 2026-11-20
  Reviewed-by, Jason's 2026-11-23 viommu/BIOS reply, and Mario's
  Reviewed-by. One lore URL returned 403.
- [Phase 5] `domain_alloc_paging_flags` is the AMD op.
  `drivers/iommu/iommu.c` passes `IOMMU_HWPT_ALLOC_PASID` when
  `dev->iommu->max_pasids` is set. `v7.3.6` `case
  IOMMU_HWPT_ALLOC_PASID` returns `amd_iommu_domain_alloc_paging_v2()`.
- [Phase 5] `v7.3.6` `amd_iommu_def_domain_type()` still returns
  `IOMMU_DOMAIN_IDENTITY` for PASID devices unless SME, SNP, or the
  device is untrusted.
- [Phase 6] `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
  Makefile is version 7.3.6. `v7.3.6:drivers/iommu/amd/iommu.c` has the
  v2 allocator and does not have `amd_iommu_force_incoherent()`.
- [Phase 6] `v7.3.6` `pt_iommu_zero()` preserves `iommu_device`. Default
  `amd_iommu_pgtable` is `PD_MODE_V1` (`drivers/iommu/amd/init.c`).
- [Phase 8] Reporter symptoms (IOMMU faults, PSP failure, probe -22;
  flush passes; MFENCE-only fails) come from the fetched lore report,
  not from an unverified bug tracker scrape.
- UNVERIFIED: full freedesktop work-item text and any stable@ mailing-
  list thread. Neither was used to decide.

**YES**

 drivers/iommu/amd/iommu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index e0fe635bf7c3b..48e95743673c2 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2789,6 +2789,15 @@ static const struct iommu_domain_ops amdv2_ops = {
 	.enforce_cache_coherency = amd_iommu_enforce_cache_coherency,
 };
 
+/*
+ * Force a clflush on Cezanne (family 19h, model 50h) when the v2
+ * page-table is enabled.
+ */
+static bool amd_iommu_force_incoherent(void)
+{
+	return boot_cpu_data.x86 == 0x19 && boot_cpu_data.x86_model == 0x50;
+}
+
 static struct iommu_domain *amd_iommu_domain_alloc_paging_v2(struct device *dev,
 							     u32 flags)
 {
@@ -2807,6 +2816,13 @@ static struct iommu_domain *amd_iommu_domain_alloc_paging_v2(struct device *dev,
 	domain->iommu.nid = dev_to_node(dev);
 
 	cfg.common.features = BIT(PT_FEAT_X86_64_AMD_ENCRYPT_TABLES);
+
+	if (amd_iommu_force_incoherent()) {
+		cfg.common.features |= BIT(PT_FEAT_DMA_INCOHERENT);
+		/* pt_iommu_init() rejects DMA_INCOHERENT without a device */
+		domain->iommu.iommu_device = dev;
+	}
+
 	if (amd_iommu_np_cache)
 		cfg.common.features |= BIT(PT_FEAT_FLUSH_RANGE_NO_GAPS);
 	else
-- 
2.53.0

