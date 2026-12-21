Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875117;
	b=EKnZV3zq89nsWQL7S5RvQoHIw2eQPqqiCohTMYtMRVCM7Z65VK1Z2erB9axB1J2ENirt
	 xE2iFbAmGklOyVepMmnUrfwP5vtOTwBpqLz7fSFxh0KdMw5OqWW7EAwrMjKa1W6M8Me7p
	 Vo2F1zPf7taGsP/ynOLlgwy+c/y6XVLOJfn8NBQ7m5ROVqd5AFJ6LzSHlJA4BW3tHAdKF
	 WHuT6zr5iDZxFIoJzF2qobDhBrH9gowgn0hJ5HzxWyRvNBIZ6Joi8X/n321fOnrJ48pGL
	 YVkxfP4KLixRzf5N8KZk9Oe5XAAYZ82gXeSEL473CwTbcurh+FKS35nVOWtqjwJ76RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lTWp/J8KwLH0o5zY0M06pVVFvfVdcQSFeEHBqBosjLk=;
	b=DN+G3crJ5Rd4qzdtvKhXR19tpmv40mhndY3o4m2ZDXhQQt+owrxDnG1MV2iI6BOyv7Tg
	 znkdDgK9Hk70MMqwPMz+zX5y3L91IYTv4JWNzS3ZsAkfLng7Nozm6qddheU9o/HgbAAiZ
	 hhw7SEzxvOZWrnsLr4jCo6Ooxj/fx53Ciq5ZM5+UGboqpcQ3Lu360EOjKBjc1yKq8g4K2
	 6cAixzyodEqenjeozWyKFF+KlyZ2HOkuNs67bx64/yr+Af/8iURjVu32v/UHP0Wi42Tdu
	 NSwISnqJZ1UIxt+ZL3XAEIgrj5NP9xPxY8I1vAsx3TnbxepJ5otP60bxKXDQgE06gzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba4jUwP1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACF660894D0;
	Mon, 21 Dec 2026 17:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba4jUwP1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526721F000DB;
	Mon, 21 Dec 2026 17:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875117;
	bh=lTWp/J8KwLH0o5zY0M06pVVFvfVdcQSFeEHBqBosjLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ba4jUwP1HFy81z4WDJayfP6txWLwx/Bmfv7i9he5mKHyOIfUj3RG4YQ1VXPdGO5Vu
	 eZxN0l9/DEUufaLZdLKHeK7E0T9xLJLPwGUfTIaVzPZcMHT5tGwguBoLmGeoksShp7
	 rCfYyQoFkwS+5gFRpDJRAeTWM6gRrtECTEXfVs47qmB7FzC2FvDWrOU9yCWd328g52
	 3bZ0TmKi3zIysR0CpcClAHV9G2PNIRBr4e5/CIYxUYPzb6cf/kJTBhfsshwZbMoBL/
	 awmrkk0H0oGUNxvUmXUyz76XR8TM+4YZS+/elkJuk71ScR2sP2Qe633hwDtd0My1eU
	 TLBBU9mqCFnqg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lin Cao <lincao12@amd.com>,
	Frank Min <Frank.Min@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/amdgpu: skip vpe dpm enable if dpm_enabled flag is false
Date: Mon, 21 Dec 2026 12:06:06 -0500
Message-ID: <20261221171316.1184659-1051-sashal@kernel.org>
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

From: Lin Cao <lincao12@amd.com>

[ Upstream commit c80aa8172d942fb1e2b4d72b54c6e3d3e32f6bc4 ]

amdgpu_dpm_enable_vpe() should be skipped if dpm_enabled is false

Signed-off-by: Lin Cao <lincao12@amd.com>
Reviewed-by: Frank Min <Frank.Min@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Analysis: c80aa8172d942 "drm/amdgpu: skip vpe dpm enable if
dpm_enabled flag is false" for the local tree (v7.3.6)**

## Phase 1: Commit message forensics
- **1.1** Record: subsystem `drm/amdgpu` (VPE IP block). Verb "skip".
  The intent is to stop calling `amdgpu_dpm_enable_vpe()` when
  `adev->pm.dpm_enabled` is false.
- **1.2** Record: tags are Signed-off-by Lin Cao (AMD), Reviewed-by
  Frank Min (AMD) and Signed-off-by Alex Deucher (the amdgpu
  maintainer). There is no Reported-by, Tested-by, Link, Fixes or Cc:
  stable.
- **1.3** Record: the body is one sentence and names no symptom. The
  symptom is visible in the code (Phase 2): the SMU entry point issues a
  `dev_WARN` and returns `-EOPNOTSUPP` when DPM is off.
- **1.4** Record: this is a hidden fix. The old code already detected
  `!dpm_enabled` and logged "Without PM, cannot support powergating",
  but then called into the SMU anyway. The patch adds the missing early
  return.

## Phase 2: Diff analysis
- **2.1** Record: one file, `amdgpu_vpe.c`, +3/−1, all in
  `vpe_set_powergating_state()`. It is a single-function surgical fix.
- **2.2** Record:
  - Before: when `!dpm_enabled`, it logged a `dev_err` and fell through
    to `amdgpu_dpm_enable_vpe()`.
  - After: it logs the `dev_err` and returns 0.
  - Only the DPM-off path changes.
- **2.3** Record: logic fix (missing early return). The broken path in
  this tree is `amdgpu_dpm_enable_vpe()` →
  `amdgpu_dpm_set_powergating_by_smu()` → `smu_dpm_set_power_gate()`
  (amdgpu_smu.c:400). When `!smu->pm_enabled || !adev->pm.dpm_enabled`,
  that function fires `dev_WARN("SMU uninitialized but power %s
  requested...")` and returns `-EOPNOTSUPP`. The caller then logs "DPM
  %s vpe failed". Because `ret != 0`, `pm.pwr_state` is never updated.
  As a result the "already in target state" short-circuit never fires,
  and every call produces a new WARN.
- **2.4** Record: the fix is obviously correct. When DPM is off the SMU
  call fails anyway, so skipping it changes no hardware state. One side
  effect: on GATE, `vpe->context_started = false` is no longer set when
  DPM is off. That flag only drives the context-indicator write in
  `vpe_ring_begin_use()`, which exists so the VPE firmware can request
  DPM levels from PMFW (the comment above `amdgpu_vpe_configure_dpm`).
  Without DPM that write has no purpose. Regression risk is very low.

## Phase 3: Git history
- **3.1** Record: blame shows the unguarded block came from
  5f82a0c90ccaf0 "drm/amdgpu/vpe: enable vpe dpm" (v6.8 cycle). The
  signature was later touched by 80d80511241cd3. The `dev_WARN` in the
  SMU came from 85c1b9bd13b0b2 (v5.17 cycle). Both are present here.
- **3.2** Record: there is no Fixes: tag. The effective origin is
  5f82a0c90ccaf0, which is in this tree.
- **3.3** Record: there are no later commits touching amdgpu_vpe.c after
  c80aa8172d942 on master. Nothing in v7.3..HEAD touches the file, so
  the fix is standalone.
- **3.4** Record: the author's other commits are mostly SR-IOV fixes
  (for example "fix ring timeout issue in gfx10 sr-iov environment" and
  "fix failure mapping legacy queue when FLR"). That suggests an SR-IOV
  trigger, but this is unverified. The patch was merged by Alex Deucher.
- **3.5** Record: there are no dependencies. Only existing fields are
  used.

## Phase 4: Mailing list
- **4.1–4.5** Record: `b4 dig -c` and `-a` both failed with "Server
  returned an error". `lei q` against lore returned unrelated results,
  so lore search is not working right now. Review discussion, revisions
  and any stable nomination are **UNVERIFIED**. Upstream, the commit
  entered the tree via next-20261006.

## Phase 5: Code semantics
- **5.1** Record: the only function modified is
  `vpe_set_powergating_state()`.
- **5.2** Record: it is reached via
  `amdgpu_device_ip_set_powergating_state(…VPE…)` from:
  - `vpe_hw_init` (boot and resume, UNGATE)
  - `vpe_hw_fini` (GATE)
  - `vpe_idle_work_handler` (GATE)
  - `vpe_ring_begin_use` (UNGATE on each new context, so on VPE job
    submission from userspace)
  - `vpe_ring_reset` (GATE and UNGATE)
- **5.3** Record: the callee is `amdgpu_dpm_enable_vpe()` → SMU path, as
  described in 2.3.
- **5.4** Record: `dpm_enabled` stays false when:
  - `amdgpu.dpm=0`: `smu->pm_enabled = !!amdgpu_dpm`, and `smu_hw_init`
    returns before setting `dpm_enabled = true`.
  - SR-IOV multi-VF mode: `smu_hw_init` returns early.
  - SR-IOV FLR: `amdgpu_dpm_set_mp1_state` clears `dpm_enabled`.
  - SMU setup failure.

  In those cases a WARN fires at boot (hw_init) and again on every VPE
job submission after idle.
- **5.5** Record: sibling VCN code already uses this guard, for example
  vcn_v2_0.c:1014 `if (adev->pm.dpm_enabled)
  amdgpu_dpm_enable_vcn(...)`. Within this file,
  `amdgpu_vpe_configure_dpm` and `vpe_get_dpm_level` are already
  guarded. The fix makes VPE consistent with them.

## Phase 6: Local tree
- **6.1** Record: the tree is v7.3.6. The buggy code is present at
  amdgpu_vpe.c:691-710.
- **6.2** Record: `git apply --check` succeeds; the hunk applies at an
  offset of −5 lines with no conflicts.
- **6.3** Record: there is no other fix for this in the tree.

## Phase 7: Subsystem
- **7.1** Record: amdgpu VPE, the video processing engine on recent AMD
  APUs and dGPUs. Criticality is IMPORTANT/driver-specific.
- **7.2** Record: the file is actively developed (new VPE IP versions,
  ring reset support).

## Phase 8: Impact and risk
- **8.1** Record: affects users of AMD hardware with VPE running with
  DPM off: `amdgpu.dpm=0`, SR-IOV VFs, or SMU init or FLR failure paths.
- **8.2** Record: in those configurations the trigger is deterministic.
  It fires on boot and resume, and a local user submitting VPE work can
  trigger it again.
- **8.3** Record: repeated `dev_WARN` splats with stack traces, a
  TAINT_WARN taint, error log spam, and a panic on `panic_on_warn`
  systems. Severity is MEDIUM, or HIGH for `panic_on_warn` deployments.
- **8.4** Record: the benefit is moderate and the risk is very low (3
  lines, only the DPM-off path, the skipped call failed anyway). The
  ratio favours backporting.

## Phase 9: Synthesis
- **For:**
  - It removes a real, reachable WARN storm.
  - It is trivially correct and matches the existing VCN pattern.
  - It was reviewed by AMD and merged by the maintainer.
  - It applies cleanly and has no dependencies.
  - The buggy code has been here since v6.8.
- **Against:** the trigger needs a non-default or virtualised
  configuration, and the commit message is terse.
- **Unresolved:** the mailing-list discussion and the exact trigger the
  author hit.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (WARN plus failed SMU call on every powergate).
  3. Important: PASS, marginally (WARN/panic_on_warn).
  4. Small: PASS (+3/−1).
  5. No new features: PASS.
  6. Applies to this tree: PASS.
- **Exception category:** none.

The fix is a 3-line guard that stops `dev_WARN` splats from the SMU
every time VPE is power-gated or ungated while DPM is disabled. It is
obviously correct, carries almost no risk, and applies cleanly to 7.3.y.

## Verification
- [Phase 1] Parsed tags: Reviewed-by Frank Min, maintainer SoB Alex
  Deucher; no Reported-by, Link or Fixes.
- [Phase 2] Diff: early return added in `vpe_set_powergating_state()`;
  confirmed the SMU `dev_WARN` + `-EOPNOTSUPP` at amdgpu_smu.c:400-404
  and the `pwr_state` not being updated on error at amdgpu_dpm.c:115.
- [Phase 3] git blame: block from 5f82a0c90ccaf0 (amd-drm-next-6.8);
  `dev_WARN` from 85c1b9bd13b0b2 (5.17 cycle); both in tree.
- [Phase 3] `git log` after c80aa8172d942 on amdgpu_vpe.c: no follow-
  ups; v7.3..HEAD: no changes.
- [Phase 4] b4 dig (-c, -a) and lei: lore server errors or irrelevant
  results. UNVERIFIED.
- [Phase 5] grep: five call sites of VPE powergating confirmed (hw_init,
  hw_fini, idle work, begin_use, ring_reset); confirmed `dpm_enabled`
  stays false with `amdgpu.dpm=0` (smu_hw_init) and on SR-IOV FLR
  (amdgpu_dpm.c:185).
- [Phase 5] VCN sibling guard confirmed at vcn_v2_0.c:1014.
- [Phase 6] `git describe`: v7.3.6; `git apply --check` succeeded at
  offset −5.
- UNVERIFIED: which configuration the author actually hit (the SR-IOV
  guess is based on the author's commit history).

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
index 2b45010b7ebed..6eccae9271eb2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
@@ -694,8 +694,10 @@ static int vpe_set_powergating_state(struct amdgpu_ip_block *ip_block,
 	struct amdgpu_device *adev = ip_block->adev;
 	struct amdgpu_vpe *vpe = &adev->vpe;
 
-	if (!adev->pm.dpm_enabled)
+	if (!adev->pm.dpm_enabled) {
 		dev_err(adev->dev, "Without PM, cannot support powergating\n");
+		return 0;
+	}
 
 	dev_dbg(adev->dev, "%s: %s!\n", __func__, (state == AMD_PG_STATE_GATE) ? "GATE":"UNGATE");
 
-- 
2.53.0

