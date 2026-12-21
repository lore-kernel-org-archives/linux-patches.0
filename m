Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875000;
	b=sJxLVsqzz1bg9XSl/AbqSzH+Fc7GCDutAiY4OAGyicbeOitHiZ34AwwdeFLfsUHdqve5
	 cJR77x8pOGcdIp7fSMMbMaakA/rU/Hmv0UvWVJHUNuSPaBhEZIN4WKT5SlvClYS5Pe61n
	 x58HaR/YvIUYATFz8MypE7xHcW5b7nhnT3YNV4ErhzQBcbEHsNBCUoZE9xrCPOYuJWPcw
	 K+OF/LDNjFbdJeKUtzvn7eDtyLZDCGAbb9EwAHfom3oXMP/KMJ/gH/7FQXXtNiNCsY1FB
	 BkIYBA57Bjtv1jCLNFldxb8j7E73sr7NN277yKk247etIs4YBNiVaPlqJipOX1tZEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=s5yaf1mIc7oDpXJMgQd8qNpE6yN74Xte27k6s7/xPu0=;
	b=JpMkl9iMCNtRMIpFDET7xb9QABf8EBwY36BHdMdN0xIfMAW1cPNdx9BXhcK6OhXTrfR1
	 TGCt53q6quGIB1nxOXEfp4te+oDHErbCrD8rxrgAjW6j0he4yxWG/g7VOhPnqF0zw2Tor
	 Xnxx/10BtSI//YUaiZ3aedv3n/EoOClooHRaC/APdhaenE5LQK2dn+02Cn5rvyQFfR78R
	 hcXvxEQB4bvxw4X6ASUgA26uuySf0NGkVO3rp6/Jgtr74TFeDW9ut08a4fDYpJVlG2gsV
	 1htfa+8v3N+21Upb9n2BS5mBVd2LABWYcnuFDU3ejLGnzogwBd2bsq0CNfKJokbUNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAgaF7rf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC57C60C6568;
	Mon, 21 Dec 2026 17:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAgaF7rf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E57261F000DA;
	Mon, 21 Dec 2026 17:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875000;
	bh=s5yaf1mIc7oDpXJMgQd8qNpE6yN74Xte27k6s7/xPu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kAgaF7rfYZR0vTrj2PsazNMaAWEAHI9I9rGp3yEZu2u2SzfxxMXRf0X3T4JwUP2Q0
	 7z5gerbxvKBgdjvwtkEVss0aetZWJ/HdICG3YYKyZqh/csSo7SKKDn4Lneg0yiSKe2
	 JQ9BJqlcWVegYe8tsg8kZRpaNsbMUhSNpvEey+GzafDVgyT20mmzDC60913UJcjEZt
	 dtB64ljaM0kRu3iC04OtCZaOKSH08oE0760FbxPi0wW8KosFKemAx0FdcLNrJ5kPNw
	 3tiCyAvR5UeHy+71IY2KyLO+hKuzvTZzEBwhRU/GBiQ8jpTX4TBeFNKh7ppdnThfVd
	 abMgLEd/JSw8w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mangesh Gadre <Mangesh.Gadre@amd.com>,
	Asad Kamal <asad.kamal@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Updated compute partition validation
Date: Mon, 21 Dec 2026 12:05:00 -0500
Message-ID: <20261221171316.1184659-985-sashal@kernel.org>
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

From: Mangesh Gadre <Mangesh.Gadre@amd.com>

[ Upstream commit ae6552ed047ddbbac335179e717e682b12e48695 ]

DPX is only valid partition mode in NPS2.
Updated check which was making CPX as
available compute partition mode instead of DPX

Signed-off-by: Mangesh Gadre <Mangesh.Gadre@amd.com>
Reviewed-by: Asad Kamal <asad.kamal@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is v7.3.6, and it still has the old `soc_v1_0` partition
checks. This commit corrects them and should be backported here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amdgpu] [Updated] [compute partition
validation on soc v1.0]. The verb is not “fix,” but the body describes a
wrong mode being accepted.

**Step 1.2:** Record: Signed-off-by: Mangesh Gadre
<Mangesh.Gadre@amd.com>; Reviewed-by: Asad Kamal <asad.kamal@amd.com>;
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>. No Fixes:,
Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of those tags is
expected for this review and is not a negative signal.

**Step 1.3:** Record: In NPS2, DPX is the only valid compute partition
mode. The old check treated CPX as valid and rejected some DPX
configurations. Symptom is a wrong available-mode set and a successful
switch into CPX. No stack trace, no version range, no crash text.

**Step 1.4:** Record: Yes, this is a hidden correctness fix. “Updated
check which was making CPX available instead of DPX” is a predicate bug,
not a feature.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/gpu/drm/amd/amdgpu/soc_v1_0.c` only,
function `__soc_v1_0_is_valid_mode()`. Mailing-list copy is +5/−3.
Single-file surgical change.

**Step 2.2:**
- DPX: `num_mem_partitions <= 2 && (num_xcc % 4) == 0` becomes `(num_xcc
  % 2) == 0`. Even XCC counts pass; counts that are even but not a
  multiple of 4 (2, 6) newly pass.
- CPX: previously any `num_xcc > 1` evenly divisible by
  `num_mem_partitions`. Now also requires `num_mem_partitions` of 1 or 4
  (NPS1 or NPS4). NPS2 no longer passes.

**Step 2.3:** Record: Logic/correctness bug.
`soc_v1_0_get_xcp_res_info()` already lists CPX as compatible only with
NPS1 and NPS4. The validator did not. NPS2 therefore kept CPX in
`avail_xcp_modes` and `soc_v1_0_switch_partition_mode()` accepted it.
AUTO mode (`__soc_v1_0_get_auto_mode()`) already returns DPX when
`num_mem_partitions == 2` and that count is not equal to the XCC count,
but the `% 4` test rejected DPX when the XCC count was not a multiple of
4.

**Step 2.4:** Record: The predicates match the existing NPS masks and
the author’s rule. Scope is one static helper. CPX becomes stricter. DPX
becomes looser only for even non-multiples of 4. For the XCC counts that
already advertise DPX (4 and 8, in
`amdgpu_xcp_update_supported_modes()`), `% 4` and `% 2` are the same, so
DPX behavior does not change. Regression risk is low. The sysfs writer
in `amdgpu_gfx_set_compute_partition()` still rejects DPX unless
`num_xcc % 4 == 0`, so this does not open a new sysfs mode for 6 XCCs.

## Phase 3: Git history

**Step 3.1:** Record: `git blame -L 629,662` attributes the whole
function to `a936896135633` (“drm/amdgpu: Add soc_v1_0_xcp_funcs”,
Hawking Zhang, 2025-06-06). `git merge-base --is-ancestor` confirms that
commit is in HEAD. The buggy predicates have not been touched since.

**Step 3.2:** Record: No Fixes: tag. Not applicable.

**Step 3.3:** Record: Recent `soc_v1_0.c` history is GFX 12.1 bring-up
(clockgating, VCN, reset, register accessors). `a101cfbd27711` already
aborts probe when `num_mem_partitions` is 0, so the CPX modulo is not a
new divide-by-zero fix. `fd25254f0bdd8` only changes where the current
mode is read. This patch is standalone relative to those commits. It was
mailed as patch 4/7 of `20260821160541`, mixed with unrelated GFX 12.1
fixes. It does not depend on them.

**Step 3.4:** Record: Mangesh Gadre is an amdgpu contributor (PSP, RAS,
NBIO, SMU). Asad Kamal reviewed it. Alex Deucher applied it. Not a
drive-by patch.

**Step 3.5:** Record: The diff uses only fields and enums already in
this tree (`num_mem_partitions`, `NUM_XCC`, `AMDGPU_*_PARTITION_MODE`).
No missing helper. A later series the same day (`20260821161546`) adds
DPX to the 6-XCC supported-mode mask and then skips that advertisement
on GC 9.4.3/9.4.4/9.5.0. Those patches sit in `amdgpu_xcp.c`. This
commit does not need them: `__soc_v1_0_is_valid_mode()` is soc v1.0 / GC
12.1 only, and those GC versions are not this file.

## Phase 4: Mailing list

**Step 4.1:** Record: Posted 21 Aug 2026, Message-ID
`20260821160541.752029-4-alexander.deucher@amd.com`, subject `[PATCH
4/7] drm/amdgpu: Updated compute partition validation`. Body matches the
commit. Reviewed-by was already on the submission. No later revision and
no NAK in the July–October 2026 amd-gfx archives. It was pulled in `amd-
drm-next-7.4-2026-09-10` (10 Sep 2026).

**Step 4.2:** Record: Sent by Alex Deucher. Reviewed-by Asad Kamal. No
public thread replies beyond that.

**Step 4.3:** Record: No bugzilla, syzbot, or user report. The bug is
described by the hardware owner.

**Step 4.4:** Record: Same-day follow-ups “add DPX mode for 6-XCC
configuration” and “skip DPX mode for unsupported GC parts” build on the
`% 2` check. They are not required for the NPS2/CPX rejection, and they
do not change this function.

**Step 4.5:** Record: No stable-list discussion. The 7.4 pull lists it
under new amdgpu partitioning work, not as a stable nomination. `b4 dig`
was not run: the commit is not an object in this checkout, so there is
no local SHA to match.

## Phase 5: Call chain

**Step 5.1:** Record: `__soc_v1_0_is_valid_mode()` only.

**Step 5.2:** Record: Called from
`__soc_v1_0_update_available_partition_mode()` (builds
`avail_xcp_modes`, shown by `available_compute_partition`) and from
`soc_v1_0_switch_partition_mode()` (rejects the request with `-EINVAL`).
The switch runs from `amdgpu_gfx_set_compute_partition()` (root sysfs
`current_compute_partition`) and from `gfx_v12_1_cp_resume()` when the
queried mode is unknown, using `amdgpu_user_partt_mode` (default AUTO).

**Step 5.3:** Record: On a passing check the switch locks KFD, calls
`amdgpu_xcp_pre_partition_switch()` (which runs
`amdgpu_amdkfd_device_fini_sw()`), then
`imu_v12_1_switch_compute_partition()` → `psp_spatial_partition()`. The
PSP return value is ignored. The driver then re-inits XCP and KFD in the
requested geometry.

**Step 5.4:** Record: Reachable from root sysfs and from device init.
Not an unprivileged syscall. Selecting CPX in NPS2 is not a harmless
rejected ioctl: KFD is torn down and brought back in CPX while memory
stays in NPS2.

**Step 5.5:** Record: `aqua_vanjaram` (GC 9.4.x / 9.5.0) has its own
validator and still uses `(num_xcc % 4) == 0` for DPX. This patch does
not change that file. GC 9.5.0 CPX-in-NPS2 support that already went to
stable stays untouched.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The old predicates are at `soc_v1_0.c`
lines 639–656. The bug has been in this tree since the June 2025 xcp-
callback commit.

**Step 6.2:** Record: Clean apply. The mailed diff’s removed lines match
this file exactly. No conflicting edit to the function.

**Step 6.3:** Record: `git log --grep='compute partition' --
drivers/gpu/drm/amd/amdgpu/soc_v1_0.c` shows reporting and init fixes
only. Nothing equivalent to this validator change is present.

## Phase 7: Subsystem

**Step 7.1:** Record: DRM amdgpu, soc v1.0 / GC 12.1 compute
partitioning (Instinct-class multi-XCC). Criticality: IMPORTANT for
users of that GPU, peripheral for everyone else.

**Step 7.2:** Record: The file is actively developed in this tree
(clockgating, VCN, reset, partition reporting). The validator itself has
been unchanged since it was added.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. GC 12.1 / soc v1.0 only. Other
AMD GPUs use `aqua_vanjaram.c`.

**Step 8.2:** Record: Trigger is NPS2 (a normal memory mode on these
parts) plus either an explicit CPX switch or AUTO/DPX when the XCC count
is not a multiple of 4 and the current mode is unknown. Root or the
module parameter can trigger the switch. Not unprivileged.

**Step 8.3:** Record: Failure mode is a wrong spatial partition: KFD is
reinitialized with CPX geometry against NPS2 memory, or, for a non-
multiple-of-4 XCC count, AUTO→DPX returns `-EINVAL` from
`gfx_v12_1_cp_resume()` and the device does not finish init. Severity
HIGH for that GPU. No oops, hang, or memory-safety bug was demonstrated
in the commit or the code.

**Step 8.4:** Record: Benefit is high for GC 12.1 NPS2 users (the
validator stops programming an unsupported mode and allows the DPX mode
AUTO already chooses). Risk is low: one predicate, stricter CPX, DPX
unchanged for 4- and 8-XCC parts that already support it.

## Phase 9: Synthesis

**Step 9.1:** For: real mode bug, matches the NPS mask already in
`soc_v1_0_get_xcp_res_info()`, wrong mode is actually programmed through
PSP and KFD, tiny and reviewed, code is in v7.3.6 and the patch applies
cleanly, same class of fix AMD has sent to stable for older GC parts.
Against: no crash report, root-only trigger, the `% 2` half is also what
a later 7.4 patch uses to advertise 6-XCC DPX. That follow-up is not
required here and does not make this commit unsafe on GC 12.1.
Unresolved: no upstream SHA in this clone, so `b4 dig` was not run; no
public confirmation that a 2-XCC NPS2 SKU exists (AUTO would return CPX,
and this patch would reject it).

**Step 9.2:**
1. Obviously correct and tested? PASS. Predicate matches the in-file NPS
   policy and was reviewed by Asad Kamal and applied by Alex Deucher. No
   separate Tested-by.
2. Fixes a real bug that affects users? PASS. NPS2 accepts CPX and can
   reject DPX.
3. Important? PASS. Unsupported partition reprogramming of a multi-XCC
   GPU, and possible failure of device init. Not a security bug.
4. Small and contained? PASS. One function, about eight lines.
5. No new features or APIs? PASS. No new sysfs, ioctl, or mode value. It
   changes which existing modes the validator accepts.
6. Applies to this tree? PASS. Old lines are present and unchanged.

**Step 9.3:** Record: Not a device ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bugfix.

**Step 9.4:** Backport it. v7.3.6 contains the broken check, the fix is
self-contained, and selecting the mode it currently allows tears down
KFD and reprograms the GPU.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message: Reviewed-
  by Asad Kamal, SOB Mangesh Gadre and Alex Deucher; no Fixes/Reported-
  by/Cc stable
- [Phase 2] Diff compared with `soc_v1_0.c:629-662`: DPX `% 4` → `% 2`;
  CPX limited to 1 or 4 memory partitions
- [Phase 2] `soc_v1_0_get_xcp_res_info()` CPX mask is NPS1|NPS4 only;
  DPX mask is NPS1 only in this tree
- [Phase 2] `amdgpu_xcp_update_supported_modes()`: DPX is in the mask
  only for 4 and 8 XCCs; both are divisible by 4 and by 2
- [Phase 3] `git blame -L 629,662`: introduced by `a936896135633`
  (2025-06-06); `git merge-base --is-ancestor` true
- [Phase 3] `git log --grep='compute partition' -- soc_v1_0.c`: no
  equivalent validator fix; `a101cfbd27711` is a separate zero-divisor
  guard
- [Phase 4] August 2026 amd-gfx archive: Message-ID
  `20260821160541.752029-4-alexander.deucher@amd.com`, patch 4/7, same
  diff; no replies or NAKs in July–October archives
- [Phase 4] Follow-ups in series `20260821161546`: 6-XCC DPX
  advertisement and a GC 9.4.3/9.4.4/9.5.0 skip, both in `amdgpu_xcp.c`,
  not required by this function
- [Phase 4] Listed in the 10 Sep 2026 drm-next-7.4 pull; no stable
  nomination found
- [Phase 4] UNVERIFIED via `b4 dig`: commit object is not in this
  checkout
- [Phase 5] Callers: update of `avail_xcp_modes` and
  `soc_v1_0_switch_partition_mode()`; sysfs in `amdgpu_gfx.c`; init in
  `gfx_v12_1_cp_resume()`; PSP submit ignores its return after KFD fini
- [Phase 6] `git describe HEAD` = v7.3.6; old checks still at lines 640
  and 655–656; clean context match
- [Phase 8] Failure mode verified as bad partition programming /
  `-EINVAL` on init, not as an oops

**YES**

 drivers/gpu/drm/amd/amdgpu/soc_v1_0.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
index 1918313d14960..7ae41592eba9c 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
@@ -637,7 +637,7 @@ static bool __soc_v1_0_is_valid_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 	case AMDGPU_SPX_PARTITION_MODE:
 		return adev->gmc.num_mem_partitions == 1 && num_xcc > 0;
 	case AMDGPU_DPX_PARTITION_MODE:
-		return adev->gmc.num_mem_partitions <= 2 && (num_xcc % 4) == 0;
+		return adev->gmc.num_mem_partitions <= 2 && (num_xcc % 2) == 0;
 	case AMDGPU_TPX_PARTITION_MODE:
 		return (adev->gmc.num_mem_partitions == 1 ||
 			adev->gmc.num_mem_partitions == 3) &&
@@ -652,8 +652,10 @@ static bool __soc_v1_0_is_valid_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 		 * (num_xcc % adev->gmc.num_mem_partitions) == 0 because
 		 * num_compute_partitions can't be less than num_mem_partitions
 		 */
-		return ((num_xcc > 1) &&
-		       (num_xcc % adev->gmc.num_mem_partitions) == 0);
+		return (adev->gmc.num_mem_partitions == 1 ||
+			adev->gmc.num_mem_partitions == 4) &&
+		       (num_xcc > 1) &&
+		       (num_xcc % adev->gmc.num_mem_partitions) == 0;
 	default:
 		return false;
 	}
-- 
2.53.0

