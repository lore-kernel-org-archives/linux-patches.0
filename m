Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875199;
	b=YciY/dIxQCedvkaNWFq3OpKeo6UnanyJFMNm0liKbtDGWbYuXQovYeD9qTwMuFq3W3xd
	 vn/fCeFGyrhXngJGnUZn+D8RVxXaNFznX/9Y55O8+PHmU2INdagdu/a/1bs5yBFuvni54
	 8uMUh3M1I4uJRbfYbyW0uHSSJE5hKU68SShWQVWOFhW7mm65Gx4wMn1odtc8JTlJdTWWg
	 ITbIklGUBnOJvQxlJEiu5s0VQD2Q757IH9+Yuua/JvBov+HBbLQ0iylCujWej3Agd1a5j
	 gBxDJxjWP48dI9zdQ8SBWYuyOpXaMeyRSY3jJbmUAZ4d+gHyVIEgCndhf3FF9uYfhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5zIK9zlULapt9Po3asTxfEXF/GyZqnYbsf0FobyzudE=;
	b=eNW259Fm8sDb61wGZAKtdRmaOVBU0zNuVdwMI2hGMxMzKrTpCq0FV5q12SHHI7d39+B4
	 gP0AHQQvqBhmzivo1Gwy96O+4/91AnkgVWh+872LUDo+M0Qhwg6JevPYW+nqNz5P1EptV
	 +uBUJp9IipSZ3tBThOV2rTW3jJkMluSNo9M+dOsrRIasdFCPjBT7HvWBZ7SQIC2+UXbFR
	 oD9DSdv2H3i9cvwFxl8xLFGsbpYO5aAdWzsa+Av05U842+VGge7vwPkI1S5vzvRDs8P7g
	 yFVeUsJxUFbXuc0ScaQeYIz81vvX1+xmZAHvvWRjggIVfJCnFkkhv+NjH5WtWssUoxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NG9sLD/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBF7618B56A;
	Mon, 21 Dec 2026 17:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG9sLD/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F2C1F00AC4;
	Mon, 21 Dec 2026 17:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875198;
	bh=5zIK9zlULapt9Po3asTxfEXF/GyZqnYbsf0FobyzudE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NG9sLD/nZtRJQVHBgtbUW3icMOUCVCKo+3640+sNlnN0if7k0UA6cZCjv0G7IabRf
	 V7PJDWUlUDqKCQ348BDhdq8r/fKwAfEdA7/oaY8gNYcewr5Ll/7tbwF/j+eyGLNX+Q
	 exkoIhWSuAKzi38h8xK0X8OHQcRDn4rr1BcM2V9SS1Jvg+nxePBp4FpPIKzzJ6rrqo
	 v9i/YiYMBhEl04d9F3DzPgragvlwgdNil9lVwEdB1DQgyXB73ikjE46e6iCh64m1YV
	 WgsigJOY1VJ93IaYdyh8r/ahXGbIfjHoo2+SPC5oIruTf8TKWjadJaL9gQ2ZWG4xtV
	 KbwSzTIPhir/w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: YuBiao Wang <YuBiao.Wang@amd.com>,
	Jane Jian <Jane.Jian@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: skip MGCG programming on a VF for gfx v12_1
Date: Mon, 21 Dec 2026 12:06:50 -0500
Message-ID: <20261221171316.1184659-1095-sashal@kernel.org>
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

[ Upstream commit 2d8a8ae673070edfcd79e6a9b92f0067c57cf7b8 ]

MGCG registers are PF-only. Skip programming them under SR-IOV.

Signed-off-by: Jane Jian <Jane.Jian@amd.com>
Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "drm/amdgpu: skip MGCG programming on a VF for gfx v12_1" go
into 7.3.y?

**Recommendation: yes.** This is a fix for a regression that stable
itself introduced in 7.3.6. In that release, upstream 67f7737a13de
("drm/amdgpu: Add workaround to enable GCv12.1 MGCG") went into 7.3.y as
733c0e0b755f4, a Stable-dep of 52a484f3ef5b. That workaround programs a
register on every XCC each time the compute engine is brought up (driver
init, resume and partition switch). It does this even on an SR-IOV VF,
which does not own that register. This commit is the upstream fix
(2d8a8ae67307, in v7.4-rc1). It is 7 lines, has no effect on bare metal
or the host's own (PF) driver, and applies cleanly to v7.3.6.

## Phase 1: commit message
- **1.1 Subject:** drm/amdgpu (gfx_v12_1), verb "skip". It is a
  correctness fix: stop touching PF-only registers from a VF.
- **1.2 Tags:**
  - Signed-off-by: Jane Jian, YuBiao Wang (author), Alex Deucher (amdgpu
    maintainer).
  - Reviewed-by: Lijo Lazar. He wrote the MGCG workaround this commit
    corrects.
  - No Reported-by, Tested-by, Link or Fixes tag.
- **1.3 Body:** "MGCG registers are PF-only. Skip programming them under
  SR-IOV." The bug is a VF reading and writing `RLC_CGTT_MGCG_OVERRIDE`,
  a device-wide register that belongs to the PF. The message does not
  describe a symptom.
- **1.4 Hidden fix?** Yes. The message is short, but in effect it
  corrects 67f7737a13de, which added `force=true` MGCG calls with no SR-
  IOV guard.

## Phase 2: diff
- **2.1 Scope:** one file, `gfx_v12_1.c`, +7/-4, in one function,
  `gfx_v12_1_xcc_cp_resume()`. A surgical change.
- **2.2 Before and after:** both calls to
  `gfx_v12_1_xcc_update_medium_grain_clock_gating(..., force=true)`
  (disable before CP init, enable after the ring tests) are now wrapped
  in `if (!amdgpu_sriov_vf(adev))`.
  - On bare metal and on the PF, behaviour is unchanged.
  - On a VF, the calls are skipped.
- **2.3 Bug category:** logic and hardware-ownership fix. With
  `force=true`, the function ignores `cg_flags`. It does a read-modify-
  write of `RLC_CGTT_MGCG_OVERRIDE` with no VF check. Every other clock-
  gating path is already off on a VF:
  `gfx_v12_1_set_clockgating_state()` returns 0 at once when
  `amdgpu_sriov_vf()` is true (gfx_v12_1.c:3628). The fix brings the
  forced path back in line with that.
- **2.4 Quality:** obviously correct. Regression risk is minimal because
  only the VF path changes, and it now matches what the VF already does
  for clock gating everywhere else.

## Phase 3: git history
- **3.1 Blame:** both changed call sites (lines 2820 and 2855) come from
  733c0e0b755f4, the 7.3.y backport of 67f7737a13de.
  - 67f7737a13de is not in v7.3, and neither is 733c0e0b755f4.
  - 733c0e0b755f4 is in v7.3.6 but not in v7.3.5. The bug therefore
    first shipped in 7.3.6.
- **3.2 Fixes target:** there is no Fixes tag, but in substance the
  target is 67f7737a13de. That commit added the forced calls to
  cp_resume and the `force` parameter. Its 7.3.y copy is in this tree.
- **3.3 File history:** v7.3..HEAD touched gfx_v12_1.c with
  e5955de65bf1b, 733c0e0b755f4 and bb6638ff33836, all Stable-deps or
  fixes. There is a sibling upstream fix, 11d96a7673f06 ("skip PF-only
  programming on the VF"). It covers other registers, is not in this
  tree and is not a prerequisite.
- **3.4 Author:** YuBiao Wang (AMD) does regular SR-IOV/VFi work on gfx
  12.1, for example 89749f1d9e077 and 2ff39b798b8c3.
- **3.5 Dependencies:** none. The fix only uses `amdgpu_sriov_vf()` and
  the 4-argument MGCG helper, and both exist in this tree.

## Phase 4: mailing list
- **4.1** `b4 dig` found a single revision, v1, posted 2026-09-24 as
  <20260924070141.2150726-1-YuBiao.Wang@amd.com>. The applied version
  matches it. The only reply is Lijo Lazar's Reviewed-by, on 2026-09-29.
  There were no objections, NAKs or stable nominations.
- **4.2** It went to amd-gfx, with Cc to Alex Deucher, Hawking Zhang,
  Lijo Lazar and Jane Jian, which is the right set of maintainers.
- **4.3** There is no bug report, Reported-by or Link.
- **4.4** It is a standalone patch, not part of a series.
- **4.5** A lore search shows the commit only in Dave Airlie's "drm for
  7.4-rc1" pull. The 7.3.6 announcement and both 7.3.6 review postings
  list the MGCG workaround, but none of them mentions this fix. No
  stable discussion of it turned up.

## Phase 5: semantic analysis
- **5.1** The only function changed is `gfx_v12_1_xcc_cp_resume()`.
- **5.2 Callers:**
  - `gfx_v12_1_cp_resume()` (line 2899), called from hw_init and resume
    (line 3136).
  - The XCC instance resume path (line 4456), used when the compute
    partition changes.
  - So every VF driver load, resume and partition switch, on every XCC,
    reaches the forced MGCG read-modify-write.
- **5.3 Callees:** `RREG32_SOC15`/`WREG32_SOC15` call
  `adev->gfx.rlc.reg_funcs`, which on a VF are the SR-IOV functions:
  `amdgpu_sriov_rreg`/`amdgpu_sriov_wreg`. When indirect GC access is in
  use, those go through `amdgpu_virt_rlcg_reg_rw()`, which for GC ≥ 12.1
  calls `amdgpu_virt_rlcg_vfi_reg_rw()`.
  - A rejected access there prints `dev_err` messages ("VFi invalid
    address" or similar, plus a dump line).
  - It can spin up to 100×10 µs per access.
  - A failed read returns 0. The disable path then ORs in the override
    masks, sees the value differ and issues a write, which also fails.
- **5.4 Reachability:** any SR-IOV guest on GC 12.1 hits this during
  normal init. No special trigger is needed.
- **5.5 Similar patterns:** `set_clockgating_state` and the RLC resume
  path already skip on a VF. Upstream fixed other PF-only accesses in
  the sibling commit 11d96a7673f06.

## Phase 6: this tree (v7.3.6)
- **6.1** The buggy code is present, but only since 7.3.6.
- **6.2** `git apply --check` is clean. `patch --dry-run` applies both
  hunks at offsets of +384 and +396 lines. The surrounding KIQ code in
  this tree differs from upstream, but the changed lines and their 3
  lines of context are identical.
- **6.3** No other fix for this is in the tree.

## Phase 7: subsystem
- **7.1** AMDGPU GC 12.1 driver, under SR-IOV only. Peripheral in reach
  (datacenter GPU virtualization), but these are production cloud
  guests.
- **7.2** Very active, with several gfx 12.1 Stable-deps already flowing
  into 7.3.y.

## Phase 8: impact and risk
- **8.1 Who is affected:** SR-IOV guests on GC 12.1 parts running 7.3.6
  or later.
- **8.2 Trigger:** every driver load, resume and partition switch in the
  guest. It is deterministic, not a race.
- **8.3 Failure mode:** in a guest, these register accesses fail on
  every bring-up.
  - At minimum this means error lines in dmesg and polling delays.
  - If the host's firewall does not block the write, a guest would be
    changing a device-wide clock-gating setting that belongs to the host
    driver. That is the ownership violation the commit message names.
  - I did not confirm the exact hardware outcome. My severity estimate
    is MEDIUM, and the decisive point is that this is a regression
    introduced by stable.
- **8.4 Risk and benefit:** the benefit is undoing a 7.3.6 regression
  for VF users. The risk is very low: 7 lines, VF-only, matching the
  existing VF policy.

## Phase 9: synthesis
**For:**
- It fixes behaviour that stable itself introduced in 7.3.6, by
  backporting 67f7737a13de as a Stable-dep. The fix is that commit's
  upstream correction.
- It is reviewed by the author of the workaround.
- It is tiny, applies cleanly, has no dependencies, and leaves bare-
  metal and PF behaviour alone.

**Against:**
- There is no concrete crash report, and the message states no symptom.

**Unresolved:**
- Exactly how the hardware or host reacts when a VF accesses a PF-only
  register.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS: trivial guard, reviewed
upstream, in mainline since v7.4-rc1 |
| 2 | Fixes a real bug | PASS: VF touches a PF-only register on every
bring-up, introduced into 7.3.y by a Stable-dep |
| 3 | Important issue | PASS, as a regression introduced by stable;
standalone severity is moderate |
| 4 | Small and contained | PASS: +7/-4 lines in one function |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS: applies cleanly |

**Exception category:** none applies. It qualifies as an ordinary bug
fix and as a fix for a regression that stable introduced.

## Verification
- [Phase 1] Read the commit message of 2d8a8ae67307 in linux-
  next/master. Tags: two SoBs plus the maintainer's SoB, and Lijo
  Lazar's Reviewed-by. No Fixes, Reported-by or Link.
- [Phase 2] Read the diff: two guarded calls in
  `gfx_v12_1_xcc_cp_resume()`. Read the MGCG helper at gfx_v12_1.c:3496;
  `force=true` bypasses the `cg_flags` check.
- [Phase 2] Confirmed `gfx_v12_1_set_clockgating_state()` returns early
  on a VF (gfx_v12_1.c:3628).
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] `git blame` on lines 2820 and 2855 gives 733c0e0b755f4,
  which carries "Upstream commit 67f7737a13de" and is a Stable-dep of
  52a484f3ef5b.
- [Phase 3] `git merge-base --is-ancestor`: 67f7737a13de is not in v7.3.
  733c0e0b755f4 is not in v7.3.1 through v7.3.5, so it is new in 7.3.6.
  2d8a8ae67307 is in v7.4-rc1.
- [Phase 3] `git show 733c0e0b755f4`: it adds the forced calls in
  cp_resume with no SR-IOV guard.
- [Phase 3] Found 11d96a7673f06 (sibling VF fix). It is not in this tree
  and not required.
- [Phase 4] `b4 dig -a` found a single v1 patch. Read the `b4 dig -m`
  thread: one reply, a Reviewed-by from Lijo Lazar, no stable
  discussion.
- [Phase 4] `lei` lore search: the fix appears only in the drm 7.4-rc1
  pull. The 7.3.6 announcement and review postings list the MGCG
  workaround.
- [Phase 5] Callers: lines 2899/3136 (hw_init and resume) and 4456 (XCC
  resume).
- [Phase 5] Read `amdgpu_sriov_wreg`/`amdgpu_sriov_rreg` and
  `amdgpu_virt_rlcg_vfi_reg_rw`: error logging on rejected access, a
  100×10 µs poll, and 0 returned on a failed read.
- [Phase 6] `git apply --check` is clean. `patch --dry-run` applies both
  hunks with offsets only.
- UNVERIFIED: the actual hardware or host response to a VF writing
  `RLC_CGTT_MGCG_OVERRIDE` (silently dropped, VFi error, or a host-side
  policy action), and whether this host uses indirect or direct GC
  register access.

**YES**

 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index d10933d4de566..17b92a8316e66 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2777,8 +2777,10 @@ static int gfx_v12_1_xcc_cp_resume(struct amdgpu_device *adev, uint16_t xcc_mask
 				return r;
 		}
 
-		gfx_v12_1_xcc_update_medium_grain_clock_gating(adev, false,
-							       xcc_id, true);
+		/* MGCG is device wide and owned by the PF */
+		if (!amdgpu_sriov_vf(adev))
+			gfx_v12_1_xcc_update_medium_grain_clock_gating(adev, false,
+								       xcc_id, true);
 		/* GFX CGCG and LS is disabled by rlc fw */
 		gfx_v12_1_xcc_enable_gui_idle_interrupt(adev, false, xcc_id);
 
@@ -2812,8 +2814,9 @@ static int gfx_v12_1_xcc_cp_resume(struct amdgpu_device *adev, uint16_t xcc_mask
 			if (r)
 				return r;
 		}
-		gfx_v12_1_xcc_update_medium_grain_clock_gating(adev, true,
-							       xcc_id, true);
+		if (!amdgpu_sriov_vf(adev))
+			gfx_v12_1_xcc_update_medium_grain_clock_gating(adev, true,
+								       xcc_id, true);
 	}
 
 	return 0;
-- 
2.53.0

