Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873879;
	b=uQiNm6g8e0vbsJUhYiJNkIGuRqV0CV/5m18n77OnAWs6kWvwXCrga4Oc7e80I2ED46te
	 557TqDcOLrJIr3nIr0vTwa27R05EvwrP50g1wCZOFIScgzEEflq1FDUDP6idKpyik7q1o
	 vu0Q07l2+rxGhIs/jYR8JZl6P3guEzU0zGKK70/vOC6GCvxtDG5Q/ibBnyZP/jKnHNitv
	 WjP5mEVL6DoxoTDT9TWU9uFNAotVRVJkoCcnAgO7F2yzXSOmlIUegpswZtjKb3Qk+f1BT
	 ADRETTojOLFUc1WzEIu+k6/k3zyv4j51Rzl1EVN8/PsntzpJeVe9xRCutSoixxsUm6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6Zce5a9Gnt/QyyRdzdd1V8TFo9nhbviJVhVqExQ4P+s=;
	b=efsNGKgk/IUAOLfb2Hz2+k701fumQA540qGGe9tnghp/4IWrfatfBXBLiPWDixjLrtnU
	 opjT/oLYoBX4K/peThCeBloB9or8V5KJ0xtbAg5BW9vq7PszVI038wjev5MDZfcmg7mek
	 p7kupFHDjLJYZjbSTi1lNu3t7ErT3a4ToEUx3Bnxad7CuUVX8zn7s9EY9MzE47F2aW0sf
	 JVIW2+RttO7zAZGIuMj4Xk8QnHqsblRa1mXHITmSfCHBA+od6dNE9OOw2VqHgAUZylwX7
	 I9/YuvGW53FSHSaYLf9r+xqGuYZL4SRRNdbnUnYh6ruNpUBNKzuCuhGQPGKGZuPmR6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di82CDJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B31C60C657E;
	Mon, 21 Dec 2026 17:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di82CDJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B91E81F000DB;
	Mon, 21 Dec 2026 17:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873879;
	bh=6Zce5a9Gnt/QyyRdzdd1V8TFo9nhbviJVhVqExQ4P+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=di82CDJTRQR7oR4R6mPOm+neg/2OAh8RotT1Ll6joZQ753YJLNkIlrf8HdsVCLRFW
	 2QHzDNxX0/liXedJVnFKAakr8tJb1gNVK4xbAoSKotru23CtZ+EsLIuPUffioBFz+c
	 ibFAsED3BewPLSWq5fIWSb/XBlt3kPLKOJh0HQ1IZLmJWZrdjhWeWmyz5VnIkxZWML
	 OJJQFUWV38ddC3Ct+iPbX0J09A36pDjwlXiJZHUjvhqb7OYY3ut7OKrTYcCYSiu58p
	 T5IZn/FcwOKI98EW0HGHbwVQVKmPTCzfV7020ezLDBeO/emejREmfAs7OUke1ASqcf
	 P3NwmToiEdfmg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Le Ma <le.ma@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: add get_rom_offset callback for NBIO 6.3.2
Date: Mon, 21 Dec 2026 11:54:45 -0500
Message-ID: <20261221171316.1184659-370-sashal@kernel.org>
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

From: Le Ma <le.ma@amd.com>

[ Upstream commit 73a2a3b1722dbafacff714d99eb2af73bf973916 ]

Add the get_rom_offset callback to retrieve the VBIOS ROM offset
from REGS_ROM_OFFSET_CTRL for vbios imaging fetching from spirom.

Signed-off-by: Le Ma <le.ma@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. Commit `73a2a3b1722d` is in mainline as
of v7.4-rc1 and is not in this tree. It should be backported: NBIO 6.3.2
is already supported here, and without this callback SPI ROM VBIOS reads
use offset 0, so the image is missed and probe can fail.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1:** Record: [drm/amdgpu] [add] [get_rom_offset callback for
NBIO 6.3.2, to read the VBIOS ROM offset from REGS_ROM_OFFSET_CTRL].

**Step 1.2:** Record: Signed-off-by: Le Ma <le.ma@amd.com>; Reviewed-by:
Hawking Zhang <Hawking.Zhang@amd.com>; Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>. No Fixes:, Reported-by:, Tested-by:, Link:,
or Cc: stable. Absence of Fixes:/Cc: stable is expected for this review
and is not a negative signal. Deucher is the amdgpu maintainer; Zhang
added the original `get_rom_offset` callback (`fb1d68351373`).

**Step 1.3:** Record: [Bug: NBIO 6.3.2 has no ROM-offset callback, so
SPI ROM VBIOS fetch cannot use REGS_ROM_OFFSET_CTRL.] [Symptom: VBIOS
image is not taken from the real SPI offset; the in-code comment says
the register returns 1 while the image starts at offset 2.] [No kernel
version named.] [Root cause, from the added comment: silicon reports the
wrong offset, and the callback was never installed.]

**Step 1.4:** Record: Yes, this is a bug fix written as an addition. The
new function is the same hook other NBIO versions already provide, plus
an explicit off-by-one workaround (`rom_offset += 1`).

## PHASE 2: DIFF ANALYSIS

**Step 2.1:** Record: [drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c, +16/−0]
[added `nbio_v6_3_2_get_rom_offset()`; assigned `.get_rom_offset` in
`nbio_v6_3_2_funcs`] [single-file surgical change]. Upstream commit
`73a2a3b1722dbafacff714d99eb2af73bf973916`.

**Step 2.2:** Record: Hunk 1 inserts a reader that does
`RREG32_SOC15(..., regREGS_ROM_OFFSET_CTRL)`, extracts `ROM_OFFSET`,
then adds 1. Hunk 2 publishes that function on the NBIO 6.3.2 ops table.
Before, the pointer stayed NULL. After,
`amdgpu_soc15_read_bios_from_rom()` uses `(field + 1) << 17` as the SPI
index instead of 0. This is the normal VBIOS-from-ROM probe path, not an
error-only path.

**Step 2.3:** Record: [Hardware quirk / missing callback] [Mechanism:
`amdgpu_soc15_read_bios_from_rom()` only calls
`nbio.funcs->get_rom_offset` when non-NULL; otherwise `rom_offset = 0`.
NBIO 6.3.2 never set the pointer. Sibling implementations in
`nbio_v4_3.c` and `nbif_v6_3_1.c` return the register field with no +1.
The +1 is specific to 6.3.2.]

**Step 2.4:** Record: [Quality: obviously matches the existing hook; 16
lines; no API or struct-layout change.] [Regression risk is limited to
IP version 6.3.2, the only user of `nbio_v6_3_2_funcs`. A wrong +1 fails
the `0x55 0xAA` / `" 761295520"` signature check and falls through,
which is the same result as today’s offset 0. The “Temp W/A” comment is
the only soft spot; mainline has not corrected it since v7.4-rc1.]

## PHASE 3: GIT HISTORY

**Step 3.1:** Record: [Buggy omission came with `44101a4a415ab`
(“drm/amdgpu: Add nbio v6_3_2 support”, 2026-04-24), which is in this
tree. Headers with `regREGS_ROM_OFFSET_CTRL` arrived in `12ae518fd4f2b`
the same day and are in this tree. The callback slot itself is
`fb1d68351373` (2022-04-28).]

**Step 3.2:** Record: No Fixes: tag. Not applicable. The introducing
support commit is in this tree; the fix is not.

**Step 3.3:** Record: File history in this tree is only `44101a4a415ab`
and `9e09187b6b6aa` (doorbell ranges). On `origin/master`,
`2a3a5b5b147a2` changes VCN doorbell `RANGE_SIZE` from 8 to 11 in
`nbio_v6_3_2_vcn_doorbell_range()` and is not in 7.3.6. It does not
overlap this diff. Not a numbered series. Standalone.

**Step 3.4:** Record: Le Ma is an active amdgpu author on this tree (GC
12.1 / soc v1.0 work). Hawking Zhang reviewed. Alex Deucher committed it
on 2026-08-25. Author date 2026-07-30.

**Step 3.5:** Record: No prerequisite commit. `get_rom_offset`,
`REG_GET_FIELD`, `RREG32_SOC15`, and `REGS_ROM_OFFSET_CTRL` /
`ROM_OFFSET` (mask `0x7F`) already exist here. The patch applies onto
the current function table, which matches the pre-patch tail through
`.init_registers`.

## PHASE 4: MAILING LIST AND EXTERNAL RESEARCH

**Step 4.1:** Record: `b4 dig -c 73a2a3b1722d` failed (lore returned a
server error; direct lore fetch hit an Anubis challenge). Patchwork
search did not return this patch. No lore URL. UNVERIFIED: review
thread, series revisions, NAKs.

**Step 4.2:** Record: From the commit trailers only: reviewer Hawking
Zhang, committer Alex Deucher. Original To/Cc list unverified because
`b4 dig -w` could not reach lore.

**Step 4.3:** Record: No Reported-by and no Link. No bugzilla or syzbot
report. Severity is from the code path, not a user report.

**Step 4.4:** Record: Subject has no “N/M”. Only this commit on that
file by Le Ma. Standalone relative to `2a3a5b5b147a2`.

**Step 4.5:** Record: Stable-list search not completed (lore blocked).
No stable discussion verified. The commit is in mainline: `git name-rev`
reports `tags/v7.4-rc1~113^2~17^2~319`; v7.4-rc1 is 2026-11-01. `linux-
next/master` and `origin/master` have no later change to this callback.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1:** Record: Added `nbio_v6_3_2_get_rom_offset`. Modified
initializer `nbio_v6_3_2_funcs`.

**Step 5.2:** Record: The new function is reached only through
`adev->nbio.funcs->get_rom_offset` in
`amdgpu_soc15_read_bios_from_rom()` (`amdgpu_bios.c`). Callers of that
helper are the `read_bios_from_rom` ops in `soc_v1_0.c`, `soc15.c`,
`soc21.c`, `soc24.c`, and `nv.c`. For this IP, discovery assigns
`nbio_v6_3_2_funcs` only for `IP_VERSION(6, 3, 2)`, and GC 12.1.0 uses
`soc_v1_0_asic_funcs`, which sets `.read_bios_from_rom =
amdgpu_soc15_read_bios_from_rom`. Probe context: after the common IP
block’s `early_init`, `amdgpu_get_bios()` → `amdgpu_get_bios_dgpu()` →
`amdgpu_read_bios_from_rom()`.

**Step 5.3:** Record: Callees are `RREG32_SOC15` and `REG_GET_FIELD`.
The consumer shifts the result by 17 and writes it to the SMUIO ROM
index register. SMUIO 14.0.2 and 15.0.8 in this tree both provide
`get_rom_index_offset` / `get_rom_data_offset`. The function returns
false immediately for `AMD_IS_APU`, so the callback is a dGPU path.

**Step 5.4:** Record: Reachable on device probe for a non-APU with NBIO
6.3.2, after ATRM, VFCT, VRAM BAR, platform ROM, and PCI ROM BAR have
failed. Not a direct unprivileged syscall. If every source fails,
`amdgpu_get_bios()` returns false and init returns `-EINVAL` unless
`AMDGPU_VBIOS_OPTIONAL` is set. `amdgpu_device_get_vbios_flags()` sets
skip/optional only when `aid_mask` is non-zero and the device is an APU
or in passthrough. A normal dGPU requires a VBIOS image.

**Step 5.5:** Record: Same register read exists in
`nbio_v4_3_get_rom_offset` and `nbif_v6_3_1_get_rom_offset`, without the
+1. No other NBIO 6.3.2 copy of this bug.

## PHASE 6: THIS TREE

**Step 6.1:** Record: Yes. `drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c` is
present. `nbio_v6_3_2_funcs` has no `.get_rom_offset`.
`amdgpu_discovery.c` selects that table for `IP_VERSION(6, 3, 2)`. The
bug has been in-tree since the April 2026 enablement, which is inside
7.3 (released 2026-10-18). `git merge-base --is-ancestor 73a2a3b1722d
HEAD` is false. `git describe HEAD` is `v7.3.6`.

**Step 6.2:** Record: Clean apply. Both hunk contexts match the current
file. The missing doorbell-size commit touches a different function.

**Step 6.3:** Record: `git log --grep` / `-S` on this file in HEAD found
no earlier `get_rom_offset` fix.

## PHASE 7: SUBSYSTEM

**Step 7.1:** Record: [DRM amdgpu, NBIO for a specific ASIC] [IMPORTANT
for owners of that GPU; peripheral for everyone else].

**Step 7.2:** Record: soc v1.0 / GC 12.1 and NBIO 6.3.2 are actively
landing (support from Dec 2025, NBIO block April 2026, this fix in the
7.4 merge window). The hole is in support this tree already ships.

## PHASE 8: IMPACT AND RISK

**Step 8.1:** Record: Driver-specific. Only `IP_VERSION(6, 3, 2)`
discrete GPUs. Other ASICs keep their own NBIO ops.

**Step 8.2:** Record: Trigger is probe when VBIOS must come from SPI
ROM. Earlier sources can hide it. An unprivileged user does not invoke
it directly; loading the driver on that hardware does. Timing-
independent.

**Step 8.3:** Record: [Failure: SPI read at index 0 fails the ATOM
signature, that source is skipped, and if nothing else supplies a VBIOS
the device init fails with `-EINVAL`.] [Severity: HIGH for that GPU
(does not initialize). Not a panic, data corruption, or security bug.]

**Step 8.4:** Record: [Benefit: high for NBIO 6.3.2 dGPUs that need SPI
VBIOS; none for other hardware.] [Risk: very low, 16 lines, one ops
table, signature check limits a bad offset.] [Favorable.]

## PHASE 9: SYNTHESIS

**Step 9.1:** For: real init failure on hardware this tree already
claims to support; hardware off-by-one workaround; same pattern as older
NBIO blocks; maintainer-committed; in mainline since v7.4-rc1 with no
fixup; registers, callback slot, and caller already here; clean apply;
no new API. Against: no user report; SPI ROM is a late fallback; comment
says “Temp W/A”; new ASIC rather than a regression in old code; mailing-
list thread not retrieved. Unresolved: lore discussion; which SMUIO
version the shipping NBIO 6.3.2 board reports (14.0.2 and 15.0.8 in this
tree do implement the ROM index/data accessors the caller requires).

**Step 9.2:**
1. Obviously correct and tested? PASS — same hook as v4.3 / nbif 6.3.1,
   reviewed and committed by the amdgpu maintainers, unchanged through
   v7.4-rc1. No separate Tested-by.
2. Fixes a real bug that affects users? PASS — wrong SPI index, VBIOS
   signature miss, probe can return `-EINVAL`.
3. Important? PASS — hardware quirk and failed device init. Severity
   HIGH for that GPU, not universal.
4. Small and contained? PASS — +16 lines, one file.
5. No new features or APIs? PASS — fills an existing function pointer.
   The +1 is a silicon workaround, which stable rules allow.
6. Applies to this tree? PASS — code and symbols are present; contexts
   match.

**Step 9.3:** Record: Hardware quirk/workaround for NBIO 6.3.2 ROM
offset, on a driver block already in this tree. Not a new driver, device
ID, DT change, or build fix.

**Step 9.4:** Backport it. Users of 7.3.6 with NBIO 6.3.2 already run
this driver. SPI ROM fetch is wired through `soc_v1_0` and currently
forces offset 0, so the image the register is meant to locate is never
read. The fix is the existing callback plus the documented +1, does not
touch other ASICs, and does not need the unrelated doorbell-size commit.

Verification:
- [Phase 1] `git show 73a2a3b1722d`: subject, body, SOB Le Ma, Reviewed-
  by Hawking Zhang, SOB Alex Deucher; no Fixes/Reported-by/Link/Cc
  stable
- [Phase 2] Diff is +16 in `nbio_v6_3_2.c`: new
  `nbio_v6_3_2_get_rom_offset()` reads `regREGS_ROM_OFFSET_CTRL`, adds
  1, and is stored in `nbio_v6_3_2_funcs`
- [Phase 2] `amdgpu_bios.c` 624–630: NULL callback forces `rom_offset =
  0`; non-NULL value is shifted by 17
- [Phase 2] Signature gate is `0x55 0xAA` plus `" 761295520"` at offset
  0x30 (`amdgpu_bios.c`)
- [Phase 3] `44101a4a415ab` and `9e09187b6b6aa` are the only commits to
  this file on HEAD; both are ancestors of HEAD
- [Phase 3] `fb1d68351373` added the `get_rom_offset` member
  (2022-04-28)
- [Phase 3] `2a3a5b5b147a2` is not an ancestor of HEAD and only changes
  VCN doorbell size 8→11
- [Phase 3] `git merge-base --is-ancestor 73a2a3b1722d HEAD` exit 1;
  ancestor of `origin/master` exit 0
- [Phase 4] `b4 dig -c 73a2a3b1722d` failed: lore server error.
  UNVERIFIED: mailing-list thread
- [Phase 4] `git name-rev`: `tags/v7.4-rc1~113^2~17^2~319`; v7.4-rc1
  dated 2026-11-01; no follow-up on the file in `origin/master` or
  `linux-next/master`
- [Phase 5] Grep: only caller is `amdgpu_soc15_read_bios_from_rom`; APU
  returns false before the callback; dGPU order ends at SPI ROM then
  disabled ROM BAR
- [Phase 5] `soc_v1_0_asic_funcs.read_bios_from_rom` is set; discovery
  uses `nbio_v6_3_2_funcs` only for IP 6.3.2
- [Phase 5] `amdgpu_device.c`: failed `amdgpu_get_bios()` returns
  `-EINVAL` unless VBIOS is optional
- [Phase 6] `git describe HEAD` = v7.3.6; Makefile
  VERSION/PATCHLEVEL/SUBLEVEL = 7.3.6; `get_rom_offset` absent from
  `nbio_v6_3_2_funcs`; `regREGS_ROM_OFFSET_CTRL` is `0xcc23` and
  `ROM_OFFSET` mask is `0x7F` in the 6.3.2 headers
- [Phase 6] Current funcs-table tail matches the patch context through
  `.init_registers`
- [Phase 8] Failure mode verified in code as signature failure then
  `-EINVAL`, not a panic
- UNVERIFIED: lore discussion and the exact SMUIO IP version paired with
  NBIO 6.3.2 on hardware; 14.0.2 and 15.0.8 in this tree do provide the
  ROM index/data ops

**YES**

 drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c b/drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c
index 5e8f466f23ad3..61682df53fef4 100644
--- a/drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c
+++ b/drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c
@@ -83,6 +83,21 @@ static u32 nbio_v6_3_2_get_memsize(struct amdgpu_device *adev)
 	return RREG32_SOC15(NBIO, 0, regRCC_DEV0_EPF0_RCC_CONFIG_MEMSIZE);
 }
 
+static u32 nbio_v6_3_2_get_rom_offset(struct amdgpu_device *adev)
+{
+	u32 data, rom_offset;
+
+	data = RREG32_SOC15(NBIO, 0, regREGS_ROM_OFFSET_CTRL);
+	rom_offset = REG_GET_FIELD(data, REGS_ROM_OFFSET_CTRL, ROM_OFFSET);
+
+	/* Temp W/A for nbio v6.3.2. Retrieving rom_offset as 1 but vbios
+	 * image is actually located from offset 2
+	 */
+	rom_offset += 1;
+
+	return rom_offset;
+}
+
 static void nbio_v6_3_2_enable_doorbell_aperture(struct amdgpu_device *adev,
 						 bool enable)
 {
@@ -366,4 +381,5 @@ const struct amdgpu_nbio_funcs nbio_v6_3_2_funcs = {
 	.sdma_doorbell_range = nbio_v6_3_2_sdma_doorbell_range,
 	.vcn_doorbell_range = nbio_v6_3_2_vcn_doorbell_range,
 	.init_registers = nbio_v6_3_2_init_registers,
+	.get_rom_offset = nbio_v6_3_2_get_rom_offset,
 };
-- 
2.53.0

