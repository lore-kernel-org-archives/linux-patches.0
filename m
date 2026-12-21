Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874432;
	b=q+0vOIftaB2DM2T4GEHlAL2rI6RjSIrfXdRTnZ3et2po+3KnxThjguV0rAjRz5w5p32s
	 Kk893fZ+eP32ugRvnRE9QCpEzOBehr0/qU07pKwdBCm0YBXjhP9U1khMtr4SksI/drI0S
	 09OosTfCJKbiUJ03GE2HqI+cWTxklzqPQGFEa0Vb60Qdxvgx+BsnLwQAH362QuW8mCF9V
	 tb2s7Pexa9VsRrmDr8yJ0EyGT794lEHE6985SeT0XrTSNr1HtOGx5OsmC7yF20aZJz/M0
	 ehsra8n3y1WpLq4htfET93eE2/1LPJ7bhFX3DAmURfPtRRhfmOnu/P2vQwdT8qMG2xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=seZlTHDHqyQA7LczrFeL64xPCr4vFBiapbmS4F+xuy0=;
	b=1L+W5KqA+XrYE7NT11kVjnYJy8XS1Y1Z3aR6qJQyc/xUOpQffsHtAb7nWFkTUT436QOs
	 2OUZNRb4s8Dsz/h6sY05A2BmrlGn8BplPMyZMzfMT6yohuICbZ2JO4kWYIDz5ApgOO9Sh
	 wA5fvVfFUOEi0xyex+V2yzgzFOWHJ5JQLtnC4Pws6U8blN/yQ3K8yXIqlsDHMPeUAEajC
	 SSQJVQ6s2wvFl/2tDJTXA5Nd0UctVaLn8df71miaSSmxj+yFhnJnn3VW3fOMwcK5rRIpW
	 fHDpu667BOdgVcExrS7D5yT3rpz3tTJKUNk1lXZ2rnnq00Da8kdOdFfS8q2FfYWZLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdJHfri9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7639C60A2BCD;
	Mon, 21 Dec 2026 17:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdJHfri9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DFAF1F000DC;
	Mon, 21 Dec 2026 17:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874432;
	bh=seZlTHDHqyQA7LczrFeL64xPCr4vFBiapbmS4F+xuy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MdJHfri9FkxvFUz827dYbYeRfcM+3Y5mm0MiHoay7uaP1cFf9B8ahnMP73tZHI3vg
	 eKGMzt93ZPdX7CcmwwT4XfWje5kSaKY4ydurOJ0qBbW9M5MeYYL5V7b5M/pGISw6x1
	 iDT3AKH0HWxMGnYe5zGOAC7CIdqDiR6sUkINoRcblnT6tkvqnjdkuCh6pEiHi9vQKT
	 CG7ykMJP+hki0NJyvG5MOoRTB1LUUw8o4gIZH0rVWvwho8nEWZY6h5/wRQJKcPxOGG
	 LqPgSbwzNdgJ4ZBEeZ76LLlyROVpVR+NcfF2ncr5h8K0pdyuifR5ZMANnBUNV8qHyi
	 Y0NrZZ0oK3jLw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: YuBiao Wang <YuBiao.Wang@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu/gfx12: read xccs-per-xcp from RLC_IMU_AID_CONFIG for VFI
Date: Mon, 21 Dec 2026 11:59:33 -0500
Message-ID: <20261221171316.1184659-658-sashal@kernel.org>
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

From: YuBiao Wang <YuBiao.Wang@amd.com>

[ Upstream commit 5e63e435b951a287c97d2d47f075c825e5d87505 ]

gfx_v12_1_get_xccs_per_xcp() supplies the compute partition layout that
gfx_v12_1_cp_resume() needs on a VF. Once VFI is enabled the VF reaches
registers through RLCG, which cannot access the GFX_IMU registers, so the
GFX_IMU_PARTITION_SWITCH read stops working. Take the same field from
RLC_IMU_AID_CONFIG instead, and read it with a direct MMIO access rather
than RREG32_SOC15, which would route back into the RLCG path.

Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5e63e435b951a` to the checked-out Linux v7.3.6 tree.** On a
GFX 12.1.0 virtual function with indirect GC register access enabled,
the driver asks RLCG to read a GFX_IMU register it cannot access. A
failed read can leave the driver unable to determine the compute
partition mode, causing graphics hardware initialization to return
`-EINVAL`. The local tree needs a one-hunk context adjustment. I
verified that the adjusted patch applies, compiled the affected object,
and tested both register-selection paths with mocked reads. [Verified
v7.3.6 backport patch](/tmp/gfx121-vfi-
review.XsKxcdAr/gfx121-vfi-v7.3.6.patch)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amdgpu/gfx12`. Action verb `read`. The
  intent is to obtain the number of compute complexes per partition from
  a register accessible to the virtual function (VF).
- **1.2 Record:** All three trailers, in order, are `Signed-off-by:
  YuBiao Wang <YuBiao.Wang@amd.com>`, `Reviewed-by: Lijo Lazar
  <lijo.lazar@amd.com>`, and `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`.
- **1.3 Record:** The author identifies two requirements. The count must
  come from `RLC_IMU_AID_CONFIG`, and the read must bypass RLCG. The
  message describes a failed partition read after VFI is enabled. It
  gives no kernel release, crash trace, reproducer, or hardware test
  result. [Original submission](https://www.mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg152393.html)
- **1.4 Record:** This is a correctness fix despite the neutral subject
  verb. The caller needs the returned value to initialize the VF’s
  compute partitions.

### Phase 2 — Diff analysis

- **2.1 Record:** `gfx_v12_1.c` gains 13 lines, `gc_12_1_0_offset.h`
  gains two, and `gc_12_1_0_sh_mask.h` gains four. Total **19
  insertions, zero deletions**, all in AMDGPU.
  `gfx_v12_1_get_xccs_per_xcp()` is the only modified function.
- **2.2 Record:** The driver hunk adds an early return for
  `amdgpu_sriov_vf(adev)`. It maps logical GC instance zero, reads the
  new register with `RREG32_NO_KIQ`, and extracts `TOTAL_XCCS_IN_XCP`.
  The offset hunk defines register `0x4e18` in base index `1`. The mask
  hunk defines shift `2` and mask `0x3c`, selecting bits 5 through 2.
  Physical functions continue through the existing read.
- **2.3 Record:** The bug is a hardware register-access error. Changing
  only the register name would leave the VF using the SOC15 accessor,
  which can dispatch GC reads through RLCG. The proposed accessor
  bypasses that dispatch and uses `readl()` for an offset inside the
  mapped MMIO aperture. [SOC15 accessor](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/soc15_common.h:66) · [Low-level
  read](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_reg_access.c:363)
- **2.4 Record:** The change is narrow and uses existing accessors. Its
  main regression exposure is that the new branch selects direct access
  for **every GFX 12.1 VF**, including one whose host has disabled
  indirect GC access. Actual hardware behavior across those host
  configurations remains unverified.

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `a0702a514f68f` as the commit that
  replaced a placeholder return value of `1` with the local GFX_IMU
  read. It first appeared in the v7.2 development cycle, absent from
  `v7.1` and present in `v7.2-rc1`. `bb418f99e6174` introduced the VF
  partition-initialization consumer. The adjacent definitions in both
  register headers trace to `91c93c090dfc5`.
- **3.2 Record:** The candidate has no `Fixes:` trailer. I inspected
  `a0702a514f68f` from blame and verified it is an ancestor of this
  checkout.
- **3.3 Record:** The relevant local history includes `0dd72af5528a4`,
  which implemented GFX 12.1 VFI, and `6eadd448d7e7d`, which selected
  SOC15 accessors at initialization. Upstream commit `6028808e373c2`
  later switched the fallback to a read-only shadow register. That
  explains the textual conflict.
- **3.4 Record:** YuBiao Wang has other AMDGPU SR-IOV contributions,
  including `39c21b8111232` on VF firmware loading and `89749f1d9e077`
  on VFI XCC addressing. Alex Deucher is a listed AMDGPU maintainer.
  Lijo Lazar reviewed this patch and authored the shadow-register
  change. [AMDGPU maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:22684)
- **3.5 Record:** The shadow-register commit is unnecessary for the VF
  fix. The added branch returns before the fallback and supplies its own
  register definitions. I verified this by building the adapted change
  without the shadow-register commit.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c 5e63e435b951a` could not retrieve a match
  from lore. I recovered the original submission by Message-ID and
  independently matched its Git patch ID,
  `3a7a636fcc7ef23c963252cb447a24c0e22f53ce`, to the candidate. The
  subject search found the September 30 submission and one reply. The
  reply adds recipients. Neither message contains an objection or a
  stable nomination. [Original thread](https://lore.kernel.org/amd-
  gfx/20260930024711.70728-1-YuBiao.Wang@amd.com/T/)
- **4.2 Record:** `b4 dig -w` also failed. The raw headers show that
  Wang sent the original to `amd-gfx@lists.freedesktop.org`. His reply
  copied Alex Deucher, Hawking Zhang, and Lijo Lazar. Lazar’s review was
  already on the original submission. [Follow-up](https://www.mail-
  archive.com/amd-gfx%40lists.freedesktop.org/msg152395.html)
- **4.3 Record:** The commit has no `Reported-by:` or `Link:` trailer.
  Searching the AMDGPU archive for the register and VFI found the patch
  and reply. I found no separate incident report, affected-user count,
  or observed crash.
- **4.4 Record:** `b4 dig -a` did not return revision data. The
  recovered submission is a standalone `[PATCH]` whose diff matches the
  commit. The archive search found no subsequent revision.
- **4.5 Record:** An unsaved `lei` query against the stable list for
  `RLC_IMU_AID_CONFIG` returned no matches. Stable archive mirror
  searches for the subject and original register also found no
  discussion.

### Phase 5 — Code semantics

- **5.1 Record:** The changed callback is
  `gfx_v12_1_get_xccs_per_xcp()`. GFX 12.1 registers it through
  `.get_xccs_per_xcp`. [Callback and operations
  table](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c:844)
- **5.2 Record:** Three relevant local consumers use the callback.
  `gfx_v12_1_cp_resume()` computes the partition count,
  `__soc_v1_0_calc_xcp_mode()` derives the partition mode, and
  `mes_v12_1_setup_coop_mode()` reads it during multi-XCC cooperative
  scheduling setup. [Command processor](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c:2862) · [SoC partition
  query](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c:403) · [MES
  setup](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c:1845)
- **5.3 Record:** On the affected path, `RREG32_SOC15` dispatches to
  `amdgpu_sriov_rreg()`. During non-runtime VF access, the host’s
  indirect-GC flag selects an RLCG read. GC 12.1 dispatches that read to
  the VFI handler. The handler initializes read data to zero and returns
  it on invalid-address status. [Access selection](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1384) · [VFI
  handler](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1417) · [VF read
  dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1665)
- **5.4 Record:** `gfx_v12_1_hw_init()` calls `gfx_v12_1_cp_resume()`,
  and `gfx_v12_1_resume()` reuses hardware initialization. On an
  uncached VF mode query, a zero count yields
  `AMDGPU_UNKNOWN_COMPUTE_PARTITION_MODE`, and CP resume returns
  `-EINVAL`. A valid cached mode can bypass that first check, after
  which CP resume reads the count again and uses it as a divisor without
  a zero check. **Initialization failure is supported by the code. A
  divide fault on hardware is unverified.** The read-only sysfs query
  can also consult the mode cache. I found no evidence establishing an
  unprivileged crash trigger. [Hardware init](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c:3136) · [Mode
  cache](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c:258) · [VF error and
  division](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c:2869)
- **5.5 Record:** The GFX 9.4.3 sibling reads its count from
  `CP_HYP_XCP_CTL`. A local AMD driver search found the affected
  `GFX_IMU_PARTITION_SWITCH` read in the GFX 12.1 callback. [Sibling
  implementation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c:786)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138e`. Both the VFI implementation and the affected GFX_IMU
  read are present. The local register is `regGFX_IMU_PARTITION_SWITCH`
  at `0x5f8c`. [Local read](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c:839)
- **6.2 Record:** `git apply --check` on the upstream diff failed only
  on the C hunk, where the context names
  `regGFX_IMU_PARTITION_SWITCH_SHADOW`. Both header hunks passed. Re-
  anchoring the same 13 added C lines above the local fallback produced
  a patch that passed `git apply --check`, `git diff --check`, and an
  x86-64 Kbuild compile of `gfx_v12_1.o`.
- **6.3 Record:** Path-limited history and direct inspection found no
  equivalent fix in this checkout. The callback still performs the SOC15
  GFX_IMU read unconditionally.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** under the requested classification.
  This is hardware-specific AMDGPU graphics and compute initialization.
  IP discovery selects this implementation for GC version 12.1.0. [IP
  selection](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:2812)
- **7.2 Record:** The local 20-commit AMDGPU history shows active
  maintenance. Recent changes to this file include GFX 12.1 SPM VMID
  initialization and clock-gating fixes. Neither changes this getter.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is guests using the AMDGPU
  driver with a GFX 12.1.0 SR-IOV VF and host-enabled indirect GC reads.
- **8.2 Record:** The trigger is a partition query during initialization
  or resume under those access conditions. It requires no timing race.
  Deployment frequency and an unprivileged way to force the failing
  initialization path are unverified.
- **8.3 Record:** **HIGH** for an affected guest. Failure to obtain a
  usable partition mode propagates an error out of graphics hardware
  initialization. The recommendation does not depend on a kernel panic,
  data loss, or security impact.
- **8.4 Record:** **High benefit for affected VFs, low backport risk.**
  The adjustment corrects a required hardware read, changes one
  callback, and adds six register-header lines. The residual risk is
  firmware and host compatibility across VFs, which a compile or mocked
  register test cannot establish.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** The evidence for backporting is the author’s hardware
  diagnosis, the matching local VFI route and failure path, subsystem
  review, and successful verification of the adapted code. The evidence
  weighing against is limited to the scope of the VF predicate and the
  absence of a hardware run. Actual host coverage, affected-user count,
  and occurrence of a divide fault remain unresolved.
- **9.2 Record:** Results against the six requested criteria follow.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Reviewed accessor and field
change. The adapted object compiled. A mocked test checked accessor
choice, mapped register offset, and all 16 field values on both
branches. Hardware validation remains unverified. |
| Fixes a real user-affecting bug | PASS | AMD identifies an
inaccessible register, and the local driver depends on its value during
VF initialization. |
| Fixes an important issue | PASS | The affected VF can fail graphics
hardware initialization or resume. |
| Small and contained | PASS | 19 added lines in one driver function and
its two register headers. |
| No new feature or API | PASS | The callback retains its interface and
returns the same hardware quantity. |
| Applies to the local tree | PASS | The supplied context-adjusted
backport applies and builds on v7.3.6. |

- **9.3 Record:** Hardware-specific register-access workaround for an
  existing driver.
- **9.4 Record:** Backport the context-adjusted VF branch and both
  register-header hunks to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject and blob IDs to `5e63e435b951a`. Read the full
Git message and all trailers. |
| 2 | Inspected the three hunks, compared the before/after blobs,
checked `--numstat`, and traced both access macros. Confirmed `+13`,
`+2`, `+4`. |
| 3 | Ran line-limited blame on the getter, its VF consumer, and both
header insertion sites. Inspected the introducing, VFI, and shadow-
register commits. Checked ancestry against `HEAD` and release tags.
Reviewed path-limited file and author history and `MAINTAINERS`. |
| 4 | Ran all three requested `b4 dig` modes. The archive endpoints
returned errors, including HTML in place of an mbox on a mirror retry.
Recovered both raw emails from a lore mirror, checked recipients, and
matched the patch ID. Searched AMDGPU and stable archives and cross-
checked with `lei`. |
| 5 | Traced callback registration, all relevant GFX 12.1 call sites,
mode caching, VFI error handling, direct MMIO dispatch, sysfs, and the
GFX 9.4.3 sibling in local source. |
| 6 | Confirmed the tag and Makefile version, tested the original and
adapted diffs, and compiled the adapted object with
`CONFIG_DRM_AMDGPU=m` and `CONFIG_PCI_IOV=y`. Initial temporary builds
hit sparse-checkout omissions and `/tmp` inode exhaustion. The completed
build produced an x86-64 ELF object. |
| 7 | Checked IP discovery, AMDGPU Kconfig, maintainer coverage, and the
latest 20 path-limited subsystem commits. |
| 8 | Traced the zero result through mode derivation and CP resume. Ran
32 mocked callback cases covering VF and physical-function reads. No GFX
12.1 VF hardware run, observed crash, or deployment count was available.
|
| 9 | Checked the local stable rules, reconfirmed the adapted patch
applies, and verified that the three target files in the user’s checkout
match `HEAD`. |

**YES**

 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c              | 13 +++++++++++++
 .../drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h  |  2 ++
 .../drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h |  4 ++++
 3 files changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 17b92a8316e66..24e086c1a9dfb 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -845,6 +845,19 @@ static int gfx_v12_1_get_xccs_per_xcp(struct amdgpu_device *adev)
 	u32 reg_data;
 
 	/* the register data is expected to be the same on all instances */
+	if (amdgpu_sriov_vf(adev)) {
+		/*
+		 * RLCG cannot access the GFX_IMU registers, so take the field
+		 * from RLC_IMU_AID_CONFIG and read it without going through
+		 * the RLCG path.
+		 */
+		reg_data = RREG32_NO_KIQ(SOC15_REG_OFFSET(GC, GET_INST(GC, 0),
+							 regRLC_IMU_AID_CONFIG));
+
+		return REG_GET_FIELD(reg_data, RLC_IMU_AID_CONFIG,
+				     TOTAL_XCCS_IN_XCP);
+	}
+
 	reg_data = RREG32_SOC15(GC, GET_INST(GC, 0),
 				regGFX_IMU_PARTITION_SWITCH_SHADOW);
 
diff --git a/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h b/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h
index dbd497d9fac15..249ffb38c05a2 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h
@@ -6649,6 +6649,8 @@
 #define regRLC_IMU_MISC_BASE_IDX                                                                        1
 #define regRLC_IMU_RESET_VECTOR                                                                         0x4e17
 #define regRLC_IMU_RESET_VECTOR_BASE_IDX                                                                1
+#define regRLC_IMU_AID_CONFIG                                                                           0x4e18
+#define regRLC_IMU_AID_CONFIG_BASE_IDX                                                                  1
 
 
 // addressBlock: CHIP_XCD_gfxip_xcc_gfx_cpwd_cpwd_rlcsdec
diff --git a/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h b/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h
index 68dfafd8d027f..f4a21a8c4e1bd 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h
@@ -20866,6 +20866,10 @@
 #define RLC_IMU_RESET_VECTOR__VECTOR_MASK                                                                     0x000000FCL
 #define RLC_IMU_RESET_VECTOR__RESERVED_MASK                                                                   0xFFFFFF00L
 
+//RLC_IMU_AID_CONFIG
+#define RLC_IMU_AID_CONFIG__TOTAL_XCCS_IN_XCP__SHIFT                                                          0x2
+#define RLC_IMU_AID_CONFIG__TOTAL_XCCS_IN_XCP_MASK                                                            0x0000003CL
+
 
 // addressBlock: CHIP_XCD_gfxip_xcc_gfx_cpwd_cpwd_rlcsdec
 //RLC_RLCS_DEC_START
-- 
2.53.0

