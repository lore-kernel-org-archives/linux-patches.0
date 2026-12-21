Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874796;
	b=mKYqT/3r5n0+PdMlq6kivKZ6UlIQHnvoB1X/dIqAJZec0Z/AhSJLb9IglsM5U8dpoOj9
	 lcaCs3SfFTCF4kQRGx+0TJUl7rkkAyp59Rc1NyQMf74JlN2h2GfdaArh6FjaFzJopw/l8
	 XlBaIaga3FGL1wrLxu3oHYvJh06wAMVBLH0RINvGCy3gOmrzdoMnMcXd+vR7JgdZNpKvV
	 1LMf8Am+0TpmGx5KwsEDsJmAsiJDVSul0rN3qguiBDphLH/Cu3R77f4FGxmBjirl2H5Om
	 JoR+5gXoog7/NGQXtBL+ZznSsD28/0kxouEnib4Cn1RWnVKKWwv4HcNilY2QBGqsIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=tkXUCQ0lDn9h8o0HbnrsIorU28v9T0H7UsUlNKX8PRI=;
	b=pPAkjkXvzyt8QkZyQ1/8H1cODd8B7wdKL2R7yfeoJOIwFZQE174Mo75UB5obGHUTlfNs
	 RP7xL6j3Cbjp0E8+sUDmrh+e3oyH3ZFF7hoMqQMCiscYmSiOGpfcHD1UtB9hOZd+k5NW8
	 qwkSU2TQ4+Ixqd+MWnhU4tcpduyVtQ4B+oNm0tyMbHoJibovlbj/NqiDGFio3v5cXggvU
	 ScBCtqQpIL7Zox5Yx9CpRbDNZAUgGR9oAc3Lm9WgtzRGB1TnTNY3eMy+hEMACx0vWHpz1
	 03Ch+ht9MV9IKG3gNSrmsuUe4Q7zSFpdnHuVeEB3Ntcn5dvigG66U9UzB6s0UG+dnEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHG3VORL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82C2606F67E;
	Mon, 21 Dec 2026 17:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHG3VORL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721711F000D9;
	Mon, 21 Dec 2026 17:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874796;
	bh=tkXUCQ0lDn9h8o0HbnrsIorU28v9T0H7UsUlNKX8PRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cHG3VORLWnTuFTtAaUeBI5iuzpV35HW9PajSUbL0lbGZd+gB6baMYudLcIKqQERwO
	 x+/A/uYuEfcKrFpvEOITIyWpSiRcH5Yq141Y9v1fEIke3tgcrb6X4zfFd1OoOnT9pm
	 roJSYtv0byCeMidvY/ZufBGcv1Htm5vV0fW8H01ZtlGB03JzmuSc5vuZWrNFFES+2i
	 IwR8tNE1LwqIfc2Dbu9KT3Jad6wkw6X5m1Pblmu/THw9UujCr+VuQq8wQW5LDCQz7H
	 qnb9dzUkx5PRZLxfM2Ks99ZcS65C3i9W45t1ht2sqk5SFP+lwWWcjC9qLvmvsQQOXt
	 veR4p7z1DIDkw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Respect noretry flag for retry faults on GFX12.1
Date: Mon, 21 Dec 2026 12:03:00 -0500
Message-ID: <20261221171316.1184659-865-sashal@kernel.org>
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

From: Timur Kristóf <timur.kristof@gmail.com>

[ Upstream commit 169dfc920c282675c3f9a43f60bbff4d94a668d2 ]

When retry faults are disabled (amdgpu.noretry=1),
we should program the RETRY_PERMISSION_OR_INVALID_PAGE_FAULT
bit to zero.

Note that retry faults are enabled by default on GFX12.1
so this just fixes the case when they are explicitly disabled.

Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The GFX12.1 hub programs retry faults on even when the driver has turned
them off. That one-line correction belongs in this 7.3.6 tree.

## Phase 1: Commit message forensics

**Step 1.1:** [drm/amdgpu] [Respect] one-line summary: honor
`amdgpu.noretry` when programming GFX12.1 retry faults. The verb is not
“fix,” but the body is a hardware-programming correction.

**Step 1.2:** Tags present:
- Signed-off-by: Timur Kristóf <timur.kristof@gmail.com> (author)
- Reviewed-by: Christian König <christian.koenig@amd.com> (amdgpu VM
  maintainer)
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of
  Fixes/Cc stable is expected for this review and is not a negative
  signal.

**Step 1.3:** When `amdgpu.noretry=1`,
`GCVM_CONTEXT1_CNTL.RETRY_PERMISSION_OR_INVALID_PAGE_FAULT` must be 0.
The author says retry faults are on by default on GFX12.1, so the patch
only changes the explicitly disabled case. No stack trace, crash log, or
affected-version list. Root cause, as stated: the bit is hardcoded on
and ignores the flag.

**Step 1.4:** This is a bug fix, not a hidden cleanup. It restores a
policy the rest of amdgpu already applies.

## Phase 2: Diff analysis

**Step 2.1:** `drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c`, +1/−1,
function `gfxhub_v12_1_xcc_setup_vmid_config`. Single-file surgical
change.

**Step 2.2:** Before, every VMID 0–14 context wrote
`RETRY_PERMISSION_OR_INVALID_PAGE_FAULT` as 1 during GFXHUB GART setup.
After, the field is `!adev->gmc.noretry`. Default retry-on (`gmc.noretry
== 0`) still writes 1. Retry-off writes 0. Init path only, not an error
path.

**Step 2.3:** Logic/correctness fix for hardware programming. Same
expression already used by `gfxhub_v12_0.c`, `mmhub_v4_1_0.c`,
`mmhub_v4_2_0.c`, and the older hubs. The comment on the line says this
field is how the driver sends a no-retry XNACK to suppress a VM fault
storm.

**Step 2.4:** Obviously correct and minimal. `gmc.noretry` is the
resolved 0/1 policy, not the raw module parameter (which can be −1 for
“auto”). No new API, no lock, no data-structure change. Behavior is
unchanged whenever noretry is already 0.

## Phase 3: Git history

**Step 3.1:** `git blame` shows the hardcoded `1` comes from
`6f894c92490be` (“drm/amdgpu: Enable retry faults for GFX 12.1”, Mukul
Joshi, authored 2025-03-26, committed 2025-12-10). That commit replaced
`!amdgpu_noretry` with `1`. The surrounding setup was added in
`e87bfaf55e731` (“drm/amdgpu: Add gfxhub v12_1 support”, Hawking Zhang,
2025-02-24). Both commits are in this tree.

**Step 3.2:** No Fixes: tag. The introducing change is `6f894c92490be`,
and it is in this checkout. Using the raw module parameter was already
wrong (`amdgpu_noretry` defaults to −1, and `!(-1)` is 0), which is why
later hubs use `adev->gmc.noretry`. Hardcoding 1 fixed the default-on
case and dropped the off case.

**Step 3.3:** Recent `gfxhub_v12_1.c` history is GFX12.1 bring-up
(aperture, XCC id, PDE invalidation, crash-on-fault bits). Nothing else
adjusts this field. `bfeb7b28e9f8c` (“Set default xnack mode for
gfx_v12.1 A0/B0”) only changes the default in
`amdgpu_gmc_noretry_set()`: A0 xnack off, B0 xnack on. It does not touch
the hub register.

**Step 3.4:** Timur Kristóf has many amdgpu fixes in this tree (mostly
older GFX). Christian König reviewed this one; Alex Deucher applied it.
Not a maintainer-authored patch, but maintainer-reviewed.

**Step 3.5:** No prerequisite commit. `adev->gmc.noretry` already exists
(`amdgpu_gmc.h`) and is set in `amdgpu_gmc_noretry_set()` at
`amdgpu_device.c:3988`, before `amdgpu_device_ip_init()` at line 4120,
which runs GFX `hw_init`. The patch stands alone.

## Phase 4: Mailing list

**Step 4.1:** The commit is not in this tree, so `b4 dig -c <sha>`
cannot be run. List archive matches:

- May 2026 series “Improve retry fault handling (v2)”:
  https://lists.freedesktop.org/archives/amd-gfx/2026-May/145213.html.
  An earlier patch with this subject only changed
  `ENABLE_RETRY_FAULT_INTERRUPT`.
- June 2026: Tvrtko Ursulin pointed at `6f894c92490b` and asked whether
  `RETRY_PERMISSION_OR_INVALID_PAGE_FAULT` should follow noretry too.
  The author replied that they do not have a GFX12.1 GPU and did not
  want to change that bit without being sure:
  https://lists.freedesktop.org/archives/amd-gfx/2026-June/146805.html.
- July 2026 [PATCH 01/14] changed both the interrupt enable and this
  bit, in gfxhub and mmhub. Christian König replied Reviewed-by:
  https://lists.freedesktop.org/archives/amd-gfx/2026-July/147890.html
  and https://lists.freedesktop.org/archives/amd-
  gfx/2026-July/147911.html.
- The candidate diff is the later, narrower form (v4, 2026-08-28, patch
  1/11 of “improve retry fault handling”). Same index (`15d2a8ec55a6` →
  `7fa451b373fc`), same one-line change, same Reviewed-by. The v4 cover
  says Alex and Christian asked that `ENABLE_RETRY_FAULT_INTERRUPT` stay
  1, not follow noretry. This commit does only the context bit they
  accepted.

No NAK on the committed one-line form. No stable nomination found.

**Step 4.2:** Reviewed by Christian König; applied by Alex Deucher.
Tvrtko Ursulin raised the exact bit on the earlier revision.

**Step 4.3:** No Reported-by, bugzilla, or syzbot report. The bug was
found by reading `6f894c92490be` against the other hubs.

**Step 4.4:** It was sent as patch 1/11. The rest of that series turns
on retry-fault interrupts and the retry CAM so `noretry=0` does not hang
Navi 3/4. Those patches are not required for this register write. In
this tree, MMHUB context1 already uses `!adev->gmc.noretry`. Leaving
`ENABLE_RETRY_FAULT_INTERRUPT` at 1 matches the v4 maintainer request.

**Step 4.5:** lore.kernel.org returned 403 for a direct search. No
stable-list discussion was found in the amd-gfx threads above.

## Phase 5: Code semantic analysis

**Step 5.1:** Modified function: `gfxhub_v12_1_xcc_setup_vmid_config`.

**Step 5.2:** Call chain, all in this tree:
- `gfxhub_v12_1_xcc_setup_vmid_config` ← `gfxhub_v12_1_xcc_gart_enable`
- that is called from `gfxhub_v12_1_gart_enable` (`.gart_enable` on
  `gfxhub_v12_1_funcs`) and from `gfxhub_v12_1_xcp_resume` for non-VF
  XCP resume
- `gfx_v12_1_gfxhub_enable` calls `adev->gfxhub.funcs->gart_enable`
- `gfx_v12_1_hw_init` calls `gfx_v12_1_gfxhub_enable`
  (`gfx_v12_1.c:3115`)

Reached on every GFX 12.1.0 init and on XCP resume. Not a syscall hot
path. `gmc_v12_0_set_gfxhub_funcs` selects this hub only for
`IP_VERSION(12, 1, 0)`.

**Step 5.3:** The function RMWs `GCVM_CONTEXT1_CNTL` and writes page-
table bounds. No allocation, no lock.

**Step 5.4:** Reachable for every GFX12.1 device the driver binds. An
unprivileged user does not toggle it at runtime; `amdgpu.noretry` is a
load-time module parameter, and the per-ASIC default is applied in
`amdgpu_gmc_noretry_set`. In this tree that default is retry off for
every GC 12.1.0 except B0 (`rev_id & 0xf == 0x1`), where `bfeb7b28e9f8c`
forces retry on. So on A0 and any non-B0 stepping the buggy value is the
default, not only an explicit override. The commit message’s “explicitly
disabled” note matches B0, which is the stepping that commit treats as
xnack-on.

**Step 5.5:** Every other gfxhub and mmhub in this tree already uses
`!adev->gmc.noretry` for context1.
`gfx_v12_1_xcc_xnack_set_chicken_bits` also honors `adev->gmc.noretry`
for the SQ/TCP xnack chicken bit. MMHUB v4.1 and v4.2 context1 already
do. Only GFXHUB v12.1 context1 is stuck at 1.
`amdgpu_sriov_xnack_support` forces noretry only for a GFX 9.4.2 VF, so
it does not change the GFX12.1 case.

## Phase 6: This tree

**Step 6.1:** Local tree is v7.3.6 (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`, `git describe` → `v7.3.6`). The buggy assignment is still
at `gfxhub_v12_1.c:448-450`. The hub, `gmc.noretry`, and the B0 default
all exist here. The bug was introduced in this tree by `6f894c92490be`.

**Step 6.2:** The hunk context matches the file exactly (page-table
block size, the no-retry comment, then the field). Clean apply. No
conflicting local edit.

**Step 6.3:** `git log --grep='Respect noretry' --
drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c` is empty. No earlier fix for
this bit is present.

## Phase 7: Subsystem

**Step 7.1:** DRM amdgpu, GFXHUB VM setup. Driver-specific, but it is
the GPU memory subsystem for GFX12.1: page-fault and retry behavior.
Criticality: IMPORTANT for users of that GPU, PERIPHERAL relative to the
whole kernel.

**Step 7.2:** `gfxhub_v12_1.c` is actively developed (bring-up commits
through this tree). The bug has been present since the “enable retry
faults” commit that is already in 7.3.6.

## Phase 8: Impact and risk

**Step 8.1:** GFX 12.1.0 GPUs only. Other ASICs already program this bit
from `gmc.noretry`.

**Step 8.2:** Programmed once per GFX init and on XCP resume. Trigger is
`gmc.noretry == 1`: module parameter `amdgpu.noretry=1`, or the driver’s
own default on any GFX12.1 revision other than B0. Not an unprivileged
runtime trigger. On B0 with the default (retry on), the new value is
still 1, so those users see no change.

**Step 8.3:** With the bit stuck at 1, permission and invalid-page
faults keep being retried while the SQ chicken bit has already turned
xnack off. The driver comment describes the 0 setting as the way to
suppress a VM fault storm. That class of mismatch is a GPU hang or a
retry-interrupt storm, which is why `noretry` exists (`amdgpu_drv.c`:
“Disable retry faults”). Severity HIGH on the affected configuration,
not a default-B0 failure. No evidence in the message of a specific oops
or CVE.

**Step 8.4:** Benefit is high for the broken configuration and zero for
the B0 default. Risk is very low: one field, same expression as every
sibling hub, maintainer-reviewed, default B0 encoding unchanged.

## Phase 9: Synthesis

**For:** Real register-programming bug introduced in this tree;
disagrees with MMHUB, with the SQ xnack chicken bit, and with the per-
ASIC noretry default on non-B0; fault-storm/hang class failure; one
line; clean apply; Reviewed-by Christian König; no dependency on the
rest of the retry-CAM series.

**Against:** No user report or syzbot crash; the author could not test
GFX12.1 when the bit was first suggested; the B0 default path does not
change; population is one GPU generation.

**Unresolved:** Exact upstream SHA (commit is not in this checkout).
Whether production GFX12.1 is only B0. That does not weaken the fix:
non-B0 defaults are wrong today, and `amdgpu.noretry=1` is wrong on
every stepping.

**Stable rules:**
1. Obviously correct and tested? PASS — same pattern as the other hubs,
   VM maintainer Reviewed-by. Hardware test by the author was not shown.
2. Fixes a real bug that affects users? PASS — noretry is ignored, so
   the no-retry XNACK is never sent.
3. Important? PASS — VM fault storms and GPU hangs are the failure this
   bit is documented to prevent. Not a universal crash.
4. Small and contained? PASS — one line, one function.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS — context matches `gfxhub_v12_1.c` in
   v7.3.6.

**Exception category:** None of the automatic ones (not a device ID, DT,
or build fix). It still qualifies as a small hardware-correctness fix.

Default B0 behavior stays retry-on. Anywhere this tree asked for no-
retry, the GFX hub now follows that, which is what stops the fault
storm.

**YES**

Verification:
- [Phase 1] Parsed subject and body from the candidate; tags are Timur
  Kristóf SOB, Christian König Reviewed-by, Alex Deucher SOB; no
  Fixes/Reported-by/Cc stable
- [Phase 2] Diff is one field in `gfxhub_v12_1_xcc_setup_vmid_config`:
  `1` → `!adev->gmc.noretry`
- [Phase 2] Sibling hubs (`gfxhub_v12_0.c:329`, `mmhub_v4_1_0.c:337`,
  `mmhub_v4_2_0.c:522`) already use `!adev->gmc.noretry`; this file
  still has `1` at line 450
- [Phase 3] `git blame -L 440,455`: hardcoded `1` from `6f894c92490be`;
  `git show` of that commit confirms it replaced `!amdgpu_noretry`
- [Phase 3] `git show bfeb7b28e9f8c`: B0 (`rev_id & 0xf == 0x1`) sets
  `noretry_default = false`; other GFX12.1 keep the `gc_ver >= 10.1.0`
  default of noretry on
- [Phase 3] `amdgpu_gmc_noretry_set` at `amdgpu_gmc.c:1000-1019` and
  call site `amdgpu_device.c:3988`, before `amdgpu_device_ip_init` at
  line 4120
- [Phase 3] `git log --grep='Respect noretry'` on the amdgpu path: no
  match in this tree
- [Phase 4] Fetched May, June, and July amd-gfx threads; July 01/14 has
  Christian König Reviewed-by; June thread has the author saying they
  have no GFX12.1 board
- [Phase 4] v4 (2026-08-28) patch text matches this diff, including
  index `15d2a8ec55a6`→`7fa451b373fc`; v4 cover says interrupt-enable
  stays 1 by maintainer request
- [Phase 4] lore.kernel.org search URL returned 403; `b4 dig` not run
  (no local SHA)
- [Phase 5] Callers: `gfxhub_v12_1_xcc_gart_enable` ←
  `gfx_v12_1_gfxhub_enable` ← `gfx_v12_1_hw_init:3115`; also
  `gfxhub_v12_1_xcp_resume`
- [Phase 5] Hub selected only for `IP_VERSION(12, 1, 0)` in
  `gmc_v12_0_set_gfxhub_funcs`
- [Phase 5] `gfx_v12_1_xcc_xnack_set_chicken_bits` honors
  `adev->gmc.noretry`; `ENABLE_RETRY_FAULT_INTERRUPT` stays hardcoded
  `0x1` in gfxhub v12.1 and mmhub v4.2
- [Phase 5] `amdgpu_sriov_xnack_support` forces noretry off only for GFX
  9.4.2 VFs
- [Phase 6] `git describe HEAD` = v7.3.6; Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6; buggy lines present
- [Phase 8] Failure mode is inferred from the in-tree comment (“suppress
  VM fault storm”) and the SQ/hub mismatch, not from a captured oops
- UNVERIFIED: upstream commit SHA; whether shipping GFX12.1 is B0-only;
  no first-hand confirmation the author reproduced a hang on GFX12.1

 drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c
index acb1daf922457..7d959bf911919 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c
@@ -450,7 +450,7 @@ static void gfxhub_v12_1_xcc_setup_vmid_config(struct amdgpu_device *adev,
 			/* Send no-retry XNACK on fault to suppress VM fault storm */
 			tmp = REG_SET_FIELD(tmp, GCVM_CONTEXT1_CNTL,
 					    RETRY_PERMISSION_OR_INVALID_PAGE_FAULT,
-					    1);
+					    !adev->gmc.noretry);
 			WREG32_SOC15_OFFSET(GC, GET_INST(GC, j), regGCVM_CONTEXT1_CNTL,
 					    i * hub->ctx_distance, tmp);
 			WREG32_SOC15_OFFSET(GC, GET_INST(GC, j),
-- 
2.53.0

