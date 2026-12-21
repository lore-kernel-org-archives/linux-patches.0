Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874122;
	b=4d8uF9h/HPPE5lBn5HivfJ95uDdIRYcRZOPn13m/bFyf6fKSk9w36+YDoPvUv57FKYHH
	 /QgmE2rtyy2+VbIMQO4ZKjwHx1Sp30eljrcZhinHRWsF81fdNIZufmKdQSzZo6HM0ISAp
	 BTdRtvj0tD/+Xl9rhEr9hvjUNB5Xui8SGFySb+prskO/gCIZKcSTyNcXYMsqQAxp0NHpD
	 unWF0yWTOOAuGA/3ANw5MoJJWllRN4V2i+9BDNAZc53j7RPt/8J8m40aZqITTJLPuaPmq
	 rbKBpzFYrid6jvtbeYoPi0PGJ0WlexLPhIWxluR8II/wynYdssJYGWsqOXLF0t7XfgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gBS2CPBGMaeHZkKEboOnRCRQlrkqfTNzt97MiEuBt6I=;
	b=wyWUQWVMfilQjxUdfjDMNs/qB5WeGGL3m7YOq90F+L8/2dhBRfC2Wp8evntXBpZInMPC
	 Tm0yHRorONqslX1+M83CwCHDqxtdvZaF7v2T52El8X3lP1b8Yv4CHSAev4XizbVWssdlb
	 8jqCGVNWjOWh3QSUvM8/JZ2lN/g8P4lhv5sQ6VaG4xBor02kQh9abghEUSH3rdnwlUhvp
	 SmTDYln6JEstR8eLwscRlmdEDy41+IUU5TRgxlFsnuUBKOYNFs1ikdf7KwNI5vWK9dO6z
	 dHD4vts+l1BbXZmuzkLQ6rKEljNV5DazV7NrpXINM66Gyfwz0bJb0FWSliYG1ZMnYmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxt7xh6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FCF60E8D05;
	Mon, 21 Dec 2026 17:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxt7xh6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D1411F000DB;
	Mon, 21 Dec 2026 17:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874122;
	bh=gBS2CPBGMaeHZkKEboOnRCRQlrkqfTNzt97MiEuBt6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxt7xh6jbo/OWUvyu5ZpIXugzlsdBvMzj5oJ3F7VuhnD2obM3ph4NqaDLUBcAtO2M
	 +LVDn0+ITaHVh85/JgeqX9pgNt0wLLwYN5KfyG60B+0eUZS6d7MRTA7nCp2By0lRaV
	 T50oLkFrDOFbejy1LX1Qm6ckRzevhpqaHHaLVUEx8iNj6AIig930o9zrzhIZidnKDI
	 9Y5gpZX3CCZvkV1g5Ne0w0faDKRXRm8hpAy+0sTyAVUeXdHPkgNRH0brtTt6yl8Ooe
	 yJ/usHMqUr7+iTDt4lvcU8HJ76aWLUqSeNdx0D5RgKwlY3xiqA89QK42jaTtN7eDEb
	 5hURkwRRHAA3Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Connor Abbott <cwabbott0@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	robdclark@gmail.com,
	quic_abhinavk@quicinc.com,
	dmitry.baryshkov@linaro.org,
	airlied@gmail.com,
	daniel@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/msm/dpu: Fix GAMMA LUT for sm8750 related DPUs
Date: Mon, 21 Dec 2026 11:56:47 -0500
Message-ID: <20261221171316.1184659-492-sashal@kernel.org>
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

From: Rob Clark <robin.clark@oss.qualcomm.com>

[ Upstream commit 3389406e6a032b92c4770380c4aeec8dbf38cfae ]

Add missing GC block.  Fixes GAMMA LUT on glymur/knp/etc.

Reported-by: Connor Abbott <cwabbott0@gmail.com>
Suggested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/757345/
Link: https://lore.kernel.org/r/20260930152645.22194-1-robin.clark@oss.qualcomm.com
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: drm/msm/dpu: Fix GAMMA LUT for sm8750 related DPUs
(mainline 3389406e6a032, v7.4-rc1)

The patch adds two missing lines of hardware description. They let the
gamma LUT, which already works on every other DSPP-capable DPU since
v7.0, work on the four SoCs that share `sm8750_dspp_sblk`. In this tree
the bug is real: those SoCs never expose `GAMMA_LUT`. The fix is data
only and touches nothing outside those SoCs. My verdict is a borderline
YES.

### Phase 1: Commit message
- **1.1** Subsystem `drm/msm/dpu`. Verb "Fix". It adds the missing GC
  (gamma correction) sub-block to `sm8750_dspp_sblk`.
- **1.2** Tags:
  - Reported-by: Connor Abbott
  - Suggested-by and Reviewed-by: Dmitry Baryshkov, the DPU maintainer,
    who also committed it
  - Author: Rob Clark (msm maintainer)
  - Patchwork and Link present
  - No Fixes:, no Cc: stable, no syzbot
- **1.3** "Add missing GC block. Fixes GAMMA LUT on glymur/knp/etc." No
  trace. The symptom is that gamma LUT does not work on these DPUs.
- **1.4** Not a hidden fix: it is labelled a fix outright. It is an
  omission in the hardware catalog.

### Phase 2: Diff
- **2.1** One file, `dpu_hw_catalog.c`, +2 lines, inside the static
  const `sm8750_dspp_sblk`. A surgical data change.
- **2.2** Before: `sm8750_dspp_sblk` has only PCC, so `gc.base == 0`.
  After: GC at 0x17c0, len 0x40, version 0x10008. These values are
  identical to `sdm845_dspp_sblk`.
- **2.3** It is a hardware-description bug. In this tree:
  - `dpu_crtc_init()` (`dpu_crtc.c:1918`) attaches `GAMMA_LUT` and sets
    the gamma size only when `dspp[0].sblk->gc.base` is non-zero.
  - `dpu_hw_dspp.c:147` installs `setup_gc` only when `gc.base` is set.
  - So on SM8750, Glymur (Snapdragon X2 Elite laptops), Kaanapali and
    Eliza, `GAMMA_LUT` is never exposed. Night light and colour
    calibration do not work there.
- **2.4** Obviously correct as data: same offset and version as the
  sdm845 GC block, and a Qualcomm developer wrote it at the maintainer's
  suggestion. The only regression risk is a wrong offset on DPU 12/13.
  Both the author and the maintainer come from Qualcomm, which makes
  that unlikely.

### Phase 3: Git history
- **3.1** `sm8750_dspp_sblk` came in with c2577fc1740d3, "Add support
  for SM8750", in drm-next-2025-07-30. At that point no DSPP sblk had a
  GC entry.
- **3.2** The real origin is 39a750ff5fc9c, "Add DSPP GC driver to
  provide GAMMA_LUT DRM property" (drm-next-2026-02-11, v7.0). It added
  `.gc` to `msm8998_dspp_sblk` and `sdm845_dspp_sblk` but missed
  `sm8750_dspp_sblk`. Both commits are in v7.3.6.
- **3.3** The other users of `sm8750_dspp_sblk` arrived with
  e2aeb8deddae7 (Glymur), 83fe2cd56b1dd (Kaanapali) and 0eb707bbc7fc0
  (Eliza). All are in this tree. The fix is a standalone single patch,
  not part of a series.
- **3.4** The author is the msm DRM maintainer, and the DPU maintainer
  suggested and applied it.
- **3.5** No prerequisites. The GC driver, the `DPU_DSPP_GC` flush in
  `dpu_hw_ctl.c:403` and `DPU_GAMMA_LUT_SIZE` are all already in 7.3.6.

### Phase 4: Mailing list
- **4.1** `b4 dig` could not resolve the msgid; I used `lei` instead.
  The thread has three messages: the v1 patch (30 Sep 2026), Dmitry's
  Reviewed-by, and Dmitry's "Applied" reply. No NAKs, no other
  revisions, no discussion of stable.
- **4.2** The DPU maintainer reviewed it.
- **4.3** A `lei` search for Connor Abbott's original report found
  nothing, so the reporter's own context is unverified.
- **4.4** Standalone, `[PATCH]` with no numbering.
- **4.5** No stable discussion found.

### Phase 5: Code semantics
- **5.1** Only static catalog data changes. The behaviour it affects
  lives in `dpu_crtc_init()`, `dpu_hw_dspp_create()` and
  `_dpu_crtc_setup_cp_blocks()`.
- **5.2–5.4** The CRTC is set up at probe time. GC registers are written
  only from the atomic commit path, and only when userspace sets
  `GAMMA_LUT` or CTM. Userspace reaches it through compositors
  (GNOME/KDE night light) and the legacy SETGAMMA ioctl.
- **5.5** `sm8750_dspp_sblk` is the only DSPP sblk without GC. msm8998
  and sdm845 both have it.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6. Line 428 lacks `.gc`. All four affected
  SoCs are in the `dpu_kms.c` match table (lines 1483–1515).
- **6.2** `git apply --check` on the mainline patch passes cleanly.
- **6.3** No equivalent fix is in v7.3..v7.3.6. The DPU backports there
  are unrelated. No follow-ups or reverts in mainline through v7.4-rc4.

### Phase 7: Subsystem
- **7.1** msm display driver: IMPORTANT for Snapdragon phones and the
  new X2 Elite (Glymur) laptops, PERIPHERAL otherwise.
- **7.2** The subsystem is under active development.

### Phase 8: Impact and risk
- **8.1** Affects users of SM8750, Glymur, Kaanapali and Eliza only.
- **8.2** Any compositor that uses `GAMMA_LUT` (night light, ICC
  calibration) runs into it.
- **8.3** Failure mode: no gamma or night light, since the property is
  missing. No crash or corruption. Severity is LOW–MEDIUM: a functional
  gap on real hardware.
- **8.4** Benefit is moderate: a hardware feature that works on every
  other DPU since v7.0 starts working here. Risk is very low: 2 lines of
  static data, effective only on 4 SoCs, and only when userspace sets
  gamma.

### Phase 9: Synthesis
- **For:**
  - It is a real hardware-description omission, user-reported.
  - Two maintainers, the author and the reviewer, called it a fix.
  - It is tiny, applies cleanly, and needs nothing else.
  - The GC infrastructure is fully present in 7.3.
  - It is the same kind of change as a DT hardware-description fix.
- **Against:**
  - The effect is enabling gamma rather than fixing a crash.
  - Exposing `GAMMA_LUT` makes compositors allocate DSPPs. That is the
    same behaviour other DPUs have had since v7.0.
- **Stable rules:**
  1. Correct and tested: PASS (in mainline since v7.4-rc1, values match
     the sdm845 GC block, reviewed by the maintainer).
  2. Real bug: PASS (reported).
  3. Important: borderline. It is a functional gap, not a crash.
  4. Small: PASS (+2 lines).
  5. No new APIs: PASS (it uses the existing `GAMMA_LUT` property).
  6. Applies: PASS.
- **Exception category:** hardware description fix for existing
  hardware.

### Verification
- [Phase 1] Read the commit message and tags. Reported-by is Connor
  Abbott; Reviewed-by and Suggested-by are Dmitry Baryshkov.
- [Phase 2] Read the diff: +2 lines adding `.gc` to `sm8750_dspp_sblk`,
  identical to `sdm845_dspp_sblk`.
- [Phase 2] Read the code paths: `dpu_crtc.c:1918` gates `GAMMA_LUT` on
  `gc.base`, and `dpu_hw_dspp.c:147` gates `setup_gc`.
- [Phase 3] `git log -S sm8750_dspp_sblk` shows the struct and its users
  came from c2577fc1740d3, e2aeb8deddae7, 83fe2cd56b1dd and
  0eb707bbc7fc0.
- [Phase 3] `git show 39a750ff5fc9c` confirms the GC driver added `.gc`
  to msm8998/sdm845 only. That commit is in v7.0 and in this tree.
- [Phase 3] `git describe --contains` and `merge-base`: the candidate is
  in v7.4-rc1. There are no later GC or DSPP fixes through v7.4-rc4.
- [Phase 4] `b4 dig` failed to resolve. `lei q` on the msgid found the
  3-message thread (patch, Reviewed-by, applied); no NAKs, no stable
  comments.
- [Phase 4] The search for Connor's report returned 0 hits. UNVERIFIED:
  the original report's details.
- [Phase 5] `dpu_hw_ctl.c:403` handles `DPU_DSPP_GC` flushes, so the
  infrastructure is present in 7.3.6.
- [Phase 6] `git describe` gives v7.3.6. `dpu_kms.c` matches all four
  SoCs. `git apply --check` applies cleanly.
- UNVERIFIED: hardware documentation for the GC offset on DPU 12.x/13.x.
  I relied on the Qualcomm author and the maintainer.

**YES**

 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c
index 9a993cdfab856..107150a8553fe 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c
@@ -428,6 +428,8 @@ static const struct dpu_dspp_sub_blks sdm845_dspp_sblk = {
 static const struct dpu_dspp_sub_blks sm8750_dspp_sblk = {
 	.pcc = {.name = "pcc", .base = 0x1700,
 		.len = 0x90, .version = 0x60000},
+	.gc = {.name = "gc", .base = 0x17c0,
+		.len = 0x40, .version = 0x10008},
 };
 
 /*************************************************************
-- 
2.53.0

