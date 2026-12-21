Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873369;
	b=iBC14926f89q5MxGjN16PfVRiUH6eqxEiJovHBlPgb0mysWAYmRGU9ZzuelxHDbBZRuc
	 +ws+IVkHErJ71OY+KDo7EXe0L5n4tR8EmndFi+5J3PxxXSpL4pl/Owu0VGunHazkR+RhZ
	 9o39XnNDIx7MXmQoUXLVkHoPCh/Wmv/smP80OPARAU9RY1CVMwKCXuSaSEhNjFSBiDmKC
	 zOelIMqPAI3V2G71jvYoBxxwAlLgEQeaF/Lw9AUcsf+nX/I0T8EbPOqd3+j1YVuytWnna
	 4OJmYGdmESGF7/DqR4EIwLdBDtq8HxYxGkChs2bJNECNkIPwTZpq49RnWcv+IhushzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=RGt+AoU1u6CTlYX68yIEqBjqm3jPu09pzUf/2ymA320=;
	b=LcS07lR/07++yoKnTzZithiqLlyF9K/ke50MAiY23SIOHGnC9Dj4pTmAUG5JBZ85v2i/
	 kBcCLo6aGHyHyFzSyfHI00BcAHo3tipvBlnPqQ8pwZj4xuWtXCzaP8InnAZELJHCh6gyk
	 /fM9WyxhsJcM/jDDDKR6WIhYNPyIWiZaXQHbmHwDCrxCVO/hgikCiokGdbP+T1uXdsRIx
	 40gy8/+9ygB+EmZn+IXjXwU5FoAIyGpp0XR8UhGwf+jHMUNuptWMXqrcKf6CTY/ovC1WQ
	 MMvT9zVm9ncpr56EL6BjaCffkDSfw7UuaoeVRhQ/xxvarsHjtX1H497PlYRgwF/Impw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvBQ3UcQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C2660A380D;
	Mon, 21 Dec 2026 17:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvBQ3UcQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108D61F00AE9;
	Mon, 21 Dec 2026 17:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873369;
	bh=RGt+AoU1u6CTlYX68yIEqBjqm3jPu09pzUf/2ymA320=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hvBQ3UcQsbtwm9iYXqZe8+RjkadsGNeh+iB8vItEw8ix5btBbv2YvxzDvdvBhzgJi
	 3sf+Zyh9e5Ox3LLOsbP8pwemIsCRv/2dnQ1RzPpaMTKc6v2MXXKMBvV7MYktI7/V2E
	 IcFAI0+ulWl8xm2K6vlgHr20CJuLgi1m68V55PMWh+WmBW5rdiuY/CejPZ0XulW3lr
	 uGg4orVCTt8IgBBpvhBvmhTiL8M19q2ATyWqNnoPR36uUr6OivnV9YeLrDZs8zUsIv
	 J0IyhDGgfHROP8+o37xIQMmPEWqMP1F6l3mMadzKNXAcBfgnc2cewBU64E7LtAp8NU
	 jLvIb2KCAUMLg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lijo Lazar <lijo.lazar@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Use 100M as refclock for SOCv1.0
Date: Mon, 21 Dec 2026 11:50:09 -0500
Message-ID: <20261221171316.1184659-94-sashal@kernel.org>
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

From: Lijo Lazar <lijo.lazar@amd.com>

[ Upstream commit 90580da8ce3f78461b1c33d075cb4ebf847d1efe ]

When VBIOS is not available, fallback to use 100M for refclock value.

Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is v7.3.6. `soc_v1_0_get_xclk()` is already here
and still returns an uninitialized reference clock when VBIOS is absent.
This change supplies the 100 MHz default on that path and should be
backported.

## Phase 1: Commit message forensics

**Step 1.1.** Subsystem `drm/amdgpu`, action "Use". Intent: when VBIOS
is missing on SOCv1.0, use a 100 MHz reference clock.

**Step 1.2.** Tags present:
- `Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>` (author)
- `Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>`
- `Signed-off-by: Alex Deucher <alexander.deucher@amd.com>` (amdgpu
  maintainer)
- No `Fixes:`, `Reported-by:`, `Tested-by:`, `Link:`, or `Cc: stable`.
  That absence is expected for this review and is not a reason to reject
  the patch.

**Step 1.3.** The body says that if VBIOS is unavailable, the refclock
falls back to 100 MHz. It does not include a stack trace, a reproducer,
or a version range. The failure mode is an unset reference clock, which
this driver reports to userspace as the GPU timestamp frequency.

**Step 1.4.** This is a real bug fix written as a fallback, not a
feature. The same class of change (hardcoded 100 MHz RLC reference clock
so GPU timestamps are valid) was previously sent to stable for Renoir
(`6e80fb8ab04f6`).

## Phase 2: Diff analysis

**Step 2.1.** One file, `drivers/gpu/drm/amd/amdgpu/soc_v1_0.c`. One
function, `soc_v1_0_get_xclk()`. About +5/−1. Single-function surgical
change.

**Step 2.2.** Before, the function always returned
`adev->clock.spll.reference_freq`. After, if `adev->bios` is NULL it
returns `10000` (100 MHz in the driver's 10 kHz units). If a VBIOS image
is present, the return value is unchanged.

**Step 2.3.** Logic/correctness fix and a hardware default.
`reference_freq` is filled only by
`amdgpu_atomfirmware_get_clock_info()` /
`amdgpu_atombios_get_clock_info()`, and `amdgpu_device.c` runs that only
when `adev->bios` is set. `adev` comes from `devm_drm_dev_alloc()` →
`kzalloc()`, so with no VBIOS the field stays 0. The only caller that
applies to this generation is `AMDGPU_INFO_DEV_INFO` in `amdgpu_kms.c`,
which publishes `gpu_counter_freq = amdgpu_asic_get_xclk(adev) * 10`. A
zero result is a 0 kHz crystal frequency for GPU timestamps. Legacy
powerplay callers of `amdgpu_asic_get_xclk()` do not run on GC 12.1 /
SOCv1.0.

**Step 2.4.** The change is obviously correct and minimal. The VBIOS
path is untouched, so it cannot change clocks on boards that have a
VBIOS. `10000` is the same constant `soc15_get_xclk()` already returns
for several data-center MP1 versions, and it matches `core_refclk_10khz`
in the atom firmware parser. Regression risk is low.

## Phase 3: Git history

**Step 3.1.** `git blame` attributes `soc_v1_0_get_xclk()` to
`297b0cebbcc3aa` ("drm/amdgpu: Add soc v1_0 support", 2025-12-08). That
commit is an ancestor of HEAD. The one-line return has not been modified
since the file was added.

**Step 3.2.** No `Fixes:` tag. The bug arrived with the SOCv1.0 support
commit itself.

**Step 3.3.** Recent history of this file is other SOCv1.0 bring-up
(partition zero-divisor guards, reset, doorbells, clockgating). None of
those change `get_xclk`. The mailed series is `[PATCH 1/4]` through
`[PATCH 4/4]`, but patches 2–4 are unrelated (PM unload timeout, a reset
handler, SMU v15.0.8 reset init) and are not prerequisites.

**Step 3.4.** Lijo Lazar writes and reviews amdgpu SOC/PM code
(including the review on `a101cfbd27711`, the SOCv1.0 zero-divisor
guard). Alex Deucher applied the patch. The drm-next-7.4 pull lists it
under Lijo Lazar.

**Step 3.5.** No dependency on another commit. The function,
`adev->bios`, and `adev->clock.spll.reference_freq` all exist in this
tree. It can be applied by itself.

## Phase 4: Mailing list

**Step 4.1.** The commit is not in this tree, so there is no local SHA
for `b4 dig`. Lore search found the submission:
https://lore.kernel.org/amd-
gfx/20260821161147.753435-1-alexander.deucher@amd.com/ (21 Aug 2026,
`[PATCH 1/4]`). The diff matches the candidate. No v2 was found. No
replies, NAKs, or stable nominations turned up on that message. It is
listed in Alex Deucher's `[pull] amdgpu, amdkfd, drm, UAPI drm-next-7.4`
(https://lore.kernel.org/all/20260910213040.826425-1-
alexander.deucher@amd.com/).

**Step 4.2.** Recipients were `amd-gfx@lists.freedesktop.org`, with Lijo
Lazar, Mukul Joshi, and Alex Deucher on Cc. `Reviewed-by: Mukul Joshi`
was already on the patch. Alex Deucher sent it and later pulled it.

**Step 4.3.** No bug-report `Link:` or `Reported-by:`.

**Step 4.4.** The 2/4–4/4 patches are separate fixes bundled in one `git
send-email` invocation. This patch does not depend on them.

**Step 4.5.** A lore stable-list query for this subject returned HTTP
404. No stable discussion was found. That is not evidence against the
fix.

## Phase 5: Call chain

**Step 5.1.** Modified function: `soc_v1_0_get_xclk()`. It is installed
as `soc_v1_0_asic_funcs.get_xclk` and reached through
`amdgpu_asic_get_xclk()`.

**Step 5.2.** Callers of `amdgpu_asic_get_xclk()` in this tree are
`amdgpu_kms.c` (`AMDGPU_INFO_DEV_INFO`) and old powerplay/DPM code (SI,
CI, Tonga, Fiji, Vega10/20, Polaris, SMU7). SOCv1.0 is GC 12.1.0 and
does not use those powerplay paths. The reachable caller is the info
ioctl, which any DRM client can issue.

**Step 5.3.** The function only reads `adev->bios` and
`adev->clock.spll.reference_freq`. No locks, allocations, or I/O.

**Step 5.4.** Reachable from userspace via `DRM_IOCTL_AMDGPU_INFO`. The
zero value is produced only when the driver has continued init without a
VBIOS. That path exists: `amdgpu_device_get_vbios_flags()` returns
`AMDGPU_VBIOS_OPTIONAL` when `aid_mask` is set and
`amdgpu_passthrough()` is true, and init then logs "proceeding without
VBIOS image" and skips clock init. `soc_v1_0_init_soc_config()` fills
`aid_mask` from `amdgpu_discovery_set_ip_blocks()`, which runs before
that VBIOS check. GC 12.1.0 is not in the discovery list that sets
`AMD_IS_APU`, so the `AMDGPU_VBIOS_SKIP` APU path does not apply to this
chip in this tree. The reachable case is multi-AID SOCv1.0 passthrough
with no VBIOS image.

**Step 5.5.** `soc15_get_xclk()` already returns `10000` for MP1
12.0.0/12.0.1/13.0.6/13.0.12/13.0.14. `nv_get_xclk()` and
`soc24_get_xclk()` still return `reference_freq` with no fallback. Those
are different ASICs; this patch does not need to change them.

## Phase 6: This tree

**Step 6.1.** `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). `soc_v1_0.c` is present.
`soc_v1_0_get_xclk()` still returns `adev->clock.spll.reference_freq`
with no VBIOS check. The bug is in this tree. The string "100MHz is the
default" is not in the tree.

**Step 6.2.** The pre-change function body matches the patch context.
Expected to apply cleanly.

**Step 6.3.** No other fix for this refclock is in the file history.
`git log --grep` limited to this file found nothing.

## Phase 7: Subsystem

**Step 7.1.** DRM amdgpu, a specific new ASIC (SOCv1.0 / GC 12.1.0).
Criticality: important for users of that GPU, peripheral relative to the
whole kernel.

**Step 7.2.** The file is actively changing (clockgating, VCN,
partition, reset). The missing fallback was left in the original support
commit and is still unfixed here.

## Phase 8: Impact and risk

**Step 8.1.** Driver-specific and config-specific: SOCv1.0 devices that
probe without a VBIOS. In this tree that is multi-AID passthrough where
VBIOS fetch fails. Boards that have a VBIOS are unaffected.

**Step 8.2.** Trigger is device init without a VBIOS, then any client
querying `AMDGPU_INFO_DEV_INFO` or converting `AMDGPU_INFO_TIMESTAMP`
with that frequency. Unprivileged clients that can open the DRM node can
observe it. It is not a timing race.

**Step 8.3.** Kernel failure mode is not an oops. Userspace is told the
GPU counter runs at 0 kHz, so timestamp conversion is wrong and a
divisor of zero is possible in userspace. Severity: high for that
configuration, medium as a kernel bug (wrong ABI data, not a panic or
corruption). The analogous Renoir clock fix was treated as stable
material because it broke GPU timestamps.

**Step 8.4.** Benefit is a correct timestamp frequency on a path the
driver already allows. Risk is very low: one function, VBIOS behavior
unchanged, constant already used for other AMD data-center parts.

## Phase 9: Synthesis

For backporting: the bug is present in v7.3.6; a missing VBIOS leaves
the refclock at 0; that 0 is published as `gpu_counter_freq`; the fix is
five lines, maintainer-applied, and reviewed; the 100 MHz value matches
existing amdgpu practice; the VBIOS path does not change.

Against: no kernel crash, no CVE, no syzbot report, and the trigger is
limited to SOCv1.0 without VBIOS. The commit message does not spell out
the userspace symptom.

Stable checklist:
1. Obviously correct and tested: PASS. Straight fallback, maintainer
   sign-off, reviewed. No separate `Tested-by`.
2. Fixes a real bug that affects users: PASS. Zero GPU counter frequency
   on the no-VBIOS path this driver supports.
3. Important: PASS. Wrong/zero timestamp clock on supported hardware.
   Same issue class as the Renoir stable fix. Not a panic.
4. Small and contained: PASS. One function, about five lines.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. The buggy function is unchanged since it
   was introduced.

Exception category: hardware clock workaround for an existing driver,
same idea as a quirk. Not a new device ID, DT update, build fix, or docs
fix.

Verification:
- [Phase 1] Parsed subject and body. Tags: Lijo Lazar SOB, Mukul Joshi
  Reviewed-by, Alex Deucher SOB. No Fixes, Reported-by, Link, or Cc
  stable.
- [Phase 2] Diff is `soc_v1_0_get_xclk()`: return `10000` when
  `!adev->bios`, otherwise `spll.reference_freq`.
- [Phase 2] `amdgpu_device.c` initializes clocks only inside `if
  (adev->bios)`.
- [Phase 2] `amdgpu_atomfirmware.c` writes `spll->reference_freq` from
  `core_refclk_10khz` / gfx_info refclk.
- [Phase 2] `drm_drv.c` `__devm_drm_dev_alloc()` uses `kzalloc`, so an
  unread `reference_freq` is 0.
- [Phase 2] `amdgpu_kms.c:950` sets `gpu_counter_freq =
  amdgpu_asic_get_xclk(adev) * 10`.
- [Phase 2] Tree-wide search of `amdgpu_asic_get_xclk` shows no other
  caller on the GC 12.1 path. No kernel divide-by-xclk on this ASIC.
- [Phase 3] `git blame -L 145,160`: lines from `297b0cebbcc3aa`. `git
  merge-base --is-ancestor` of that commit against HEAD succeeded.
- [Phase 3] `git log --oneline -30 -- soc_v1_0.c`: no refclock fallback.
  Zero-divisor commit `a101cfbd27711` is a different bug.
- [Phase 3] Lore series mates 2/4, 3/4, 4/4 have different subjects and
  authors' areas; not prerequisites.
- [Phase 4] Lore: https://lore.kernel.org/amd-
  gfx/20260821161147.753435-1-alexander.deucher@amd.com/
- [Phase 4] amdgpu 7.4 pull lists "drm/amdgpu: Use 100M as refclock for
  SOCv1.0" under Lijo Lazar.
- [Phase 4] Stable-list query returned HTTP 404. No discussion recorded.
- [Phase 5] `soc_v1_0_asic_funcs.get_xclk` wired at `soc_v1_0.c:265`.
- [Phase 5] `amdgpu_device_get_vbios_flags()`: `AMDGPU_VBIOS_OPTIONAL`
  iff `aid_mask` and `amdgpu_passthrough()`. `AMDGPU_VBIOS_SKIP` also
  requires `AMD_IS_APU`.
- [Phase 5] Discovery sets `AMD_IS_APU` for GC 9.1.0 through 11.7.1
  only. GC 12.1.0 is not in that list.
- [Phase 5] `soc_v1_0_init_soc_config()` sets `aid_mask` and is called
  from `amdgpu_discovery_set_ip_blocks()` before the VBIOS read.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Current
  `soc_v1_0_get_xclk()` still returns `reference_freq` only. Fallback
  comment is absent.
- [Phase 8] Failure mode verified as a 0 kHz `gpu_counter_freq` ioctl
  result, not a kernel oops.
- UNVERIFIED: no upstream SHA was extracted, and no userspace divisor
  was executed. The ioctl value of 0 is what this tree publishes.

**YES**

 drivers/gpu/drm/amd/amdgpu/soc_v1_0.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
index 4820171be1d2b..90d750d660b17 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
@@ -149,7 +149,11 @@ static u32 soc_v1_0_get_config_memsize(struct amdgpu_device *adev)
 
 static u32 soc_v1_0_get_xclk(struct amdgpu_device *adev)
 {
-	return adev->clock.spll.reference_freq;
+	/* 100MHz is the default */
+	if (!adev->bios)
+		return 10000;
+	else
+		return adev->clock.spll.reference_freq;
 }
 
 void soc_v1_0_grbm_select(struct amdgpu_device *adev,
-- 
2.53.0

