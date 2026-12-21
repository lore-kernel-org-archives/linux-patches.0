Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875316;
	b=nSiZkgCuQRpdiUb6P3LLqmtQAzA7ssrJvJT0FFW48Kvl16jiw8aEU8+e01FDX/OFzq7h
	 OZDHZ21DTNOG0KzDfNGLgx6/7sMhWsu7ZtmNKC51hhFBq0kLYinEN+wTl/QFMFR+U5SS7
	 5wTFbVCHtFkyIXnut16apTrvDyEubhelfWJLz17VxMbyYU+UGezGGYu3tSAENb95kZ8Uu
	 hwvyr1JYQxZ3fS2q68sjDtwRrIzgZRR81Im9gwEkHI8vkCMUKJisx+edygQ7zGc8n5NfW
	 QIGPIA+VaPIgbCF0gf67g6F6WXy2lwNu/f5CdGLxkTWBx/CfHTqtNwfxD5IMH3pbX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KRn7R1EUO/hG4R5WH0SU7tqw8Xlj9UXVYdHr+YfEH34=;
	b=iMVFitAag0IXdR1X4ZwsUhjGoyjV9uYET/AsFj3TcDR1W94TjYOGQeQs1iX8kL9Ml9rg
	 cBQlrr0DvgIMidnEtNN3diuw5XZpCHzUdw7hOseV7bdUG6QsIbOXwxNLTy6OwSz4Oi3bw
	 qe7oQpzCWfiQ55hPLouHPfyfloB7wDS7kzeRqQr2Gvg7o/8AQygd8WjGESSSutc388vh9
	 RQvE6hyTCUKQFbJp2hWK3mlBX7T3SpsX5dB/aw+wfiFD1tjb0qVnKnj9gLUgpIqSxkyGT
	 brPN+w86Qq1sjWeubkYGyUI9x5HpyMzygf6sW7A2Sm+r/fzrKV85YpJSjv8zBw6pTjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIEJ45mK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD24D608D4B3;
	Mon, 21 Dec 2026 17:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIEJ45mK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E5D81F000DA;
	Mon, 21 Dec 2026 17:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875316;
	bh=KRn7R1EUO/hG4R5WH0SU7tqw8Xlj9UXVYdHr+YfEH34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SIEJ45mKlqCNq7UH8b4IuZG6XOBu0MaAvmzZVrM9lPp5Uedk3VEaxB5/1XxWbNCkH
	 HaEoI56FEIGlTsK2bF8I+EEVLPxJNMHL4rIRj58/Vbo1t04UEha7yaeKSvNtGZcUWy
	 pHUtsU4FrmOs/SeT8sg3tuNgA0Ahp/aPsotP+elNOYjsoz35z5BsD1mix5ic2nOnFV
	 c4WTq0S5RMNvugx2jfei8rf/q1kUnPIjs6B6CWS/4esbv0b49stemrxO2y61Mr7KsH
	 uwdiTIvJ/erqvNvaiGYpI+3rVVSA7G1tThwWl2NPsg71Wep6yIzfSP9iSWw9JFTAML
	 gSprsp4hQ+j1A==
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
Subject: [PATCH AUTOSEL 7.3-6.1] drm/amdgpu: skip xgmi operations for non-xgmi multi-node configs
Date: Mon, 21 Dec 2026 12:07:48 -0500
Message-ID: <20261221171316.1184659-1153-sashal@kernel.org>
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

[ Upstream commit 5e23e92af28e8e4f0ac6c916199fd14a89731fc3 ]

On multi-node configurations without XGMI interconnect (e.g. A+A),
num_physical_nodes can be greater than 1 even though XGMI is not supported.

Signed-off-by: Le Ma <le.ma@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out v7.3.6 tree. On
multi-node A+A systems the driver treats a non-XGMI GPU as an XGMI hive
and aborts initialization with `-ENOENT`.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/amdgpu] [skip] [do not run XGMI hive setup when
`num_physical_nodes > 1` but XGMI is not supported]

**Step 1.2**
Record: Tags present:
- Signed-off-by: Le Ma <le.ma@amd.com> (author)
- Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. That
  absence is expected for this review.

**Step 1.3**
Record: [On multi-node configs without an XGMI interconnect, for example
A+A, `num_physical_nodes` can be greater than 1 while XGMI is
unsupported.] [The message does not include a stack trace or an explicit
symptom.] [No version range.] [Root cause stated by the author: the node
count is not a sufficient test for XGMI.]

**Step 1.4**
Record: This is a real bug fix written as a guard. "Skip" means the
existing `num_physical_nodes > 1` tests run XGMI hive setup on hardware
that has no XGMI hive.

## Phase 2: Diff analysis

**Step 2.1**
Record: [drivers/gpu/drm/amd/amdgpu/amdgpu_device.c, +4/−3] [Functions:
`amdgpu_device_ip_init`, `amdgpu_device_ip_late_init`,
`amdgpu_device_ip_fini`] [Single-file surgical fix]

**Step 2.2**
Record:
- `amdgpu_device_ip_init`: before, `num_physical_nodes > 1` calls
  `amdgpu_xgmi_add_device()` and, on success, replaces the device reset
  domain with the hive domain. After, that block also requires
  `adev->gmc.xgmi.supported`. Normal init path.
- `amdgpu_device_ip_late_init`: before, the same node-count test locks
  `mgpu_info.mutex` and calls `amdgpu_xgmi_set_pstate()` once
  `mgpu_info.num_dgpu` matches the node count. After, it also requires
  `xgmi.supported`. Late init path.
- `amdgpu_device_ip_fini`: before, the node-count test calls
  `amdgpu_xgmi_remove_device()`. After, it also requires
  `xgmi.supported`. Teardown path.

**Step 2.3**
Record: [Logic / correctness] [`amdgpu_xgmi_add_device()` returns 0
immediately when `!xgmi.supported` and never sets `hive_id`. The caller
treats 0 as success, then `amdgpu_get_xgmi_hive()` returns NULL because
`hive_id` is 0, `WARN_ON(!hive)` fires, and init returns `-ENOENT`.
`adev` is allocated with `kzalloc` inside `__devm_drm_dev_alloc()`, so
`hive_id` starts at 0. The added `xgmi.supported` test keeps that block
off the non-XGMI path.]

The other two sites match that gate. `amdgpu_xgmi_remove_device()`
already returns `-EINVAL` when XGMI is unsupported, and
`amdgpu_xgmi_set_pstate()` returns 0 when there is no hive. Those two
changes keep add and remove paired; the probe failure is in
`amdgpu_device_ip_init`.

**Step 2.4**
Record: [Obviously correct and minimal. Real XGMI still takes the old
path because `gmc_v9_0_early_init()` sets `xgmi.supported` for the XGMI
ASICs. The only behavior change is skipping hive setup that cannot
succeed.] [Regression risk is low: the new condition is a subset of the
old one, and `xgmi.supported = true` appears only in `gmc_v9_0.c`.]

## Phase 3: Git history

**Step 3.1**
Record: [The three conditions predate A+A. `amdgpu_device_ip_init` check
from a4c63cafa58b4b (Andrey Grodzovsky, 2021); late-init pstate block
from 60599a03638a61 (Evan Quan, 2019); fini from e9669fb7826270 (Andrey
Grodzovsky, 2021).] [The false positive is newer: `be3f235bb61b71`
(Hawking Zhang, committed 2026-03-17, in this tree) calls
`mmhub.funcs->get_xgmi_info()` whenever `connected_to_cpu` is set,
outside the `xgmi.supported` branch. `mmhub_v4_2_0_get_xgmi_info()` then
sets `num_physical_nodes = max_region + 1` for A+A.
`gmc_v12_0_early_init()` sets `connected_to_cpu` and does not set
`xgmi.supported`.]

**Step 3.2**
Record: No Fixes: tag. The introducing change present in this tree is
`be3f235bb61b71`, together with `20fe5d020fe5a` (mmhub v4.2
`get_xgmi_info`) and `ae19135340f65` (gmc12 host-GPU interconnect
query). All three are ancestors of HEAD.

**Step 3.3**
Record: [Recent `amdgpu_device.c` history is unrelated reset, PM, and
SR-IOV work. Nothing in this tree already adds `xgmi.supported` to these
three tests.] [Standalone. The mailing-list copy was numbered 6/7, and
the other subjects are partition mode, KFD coherency, and XCC indexing,
with no dependency on this diff.]

**Step 3.4**
Record: [Le Ma is a long-time amdgpu contributor (Aldebaran, Arcturus,
gfx950 in this file). Hawking Zhang, who added the mmhub A+A query,
reviewed it. Alex Deucher applied it.] [No related follow-up on this
file in this tree.]

**Step 3.5**
Record: [No prerequisite commit. `xgmi.supported` and
`num_physical_nodes` both exist here. `amdgpu_xgmi_add_device()`,
`amdgpu_xgmi_remove_device()`, and `amdgpu_xgmi_set_pstate()` are
unchanged by the patch. It applies on its own.]

## Phase 4: Mailing list

**Step 4.1**
Record: [https://lists.freedesktop.org/archives/amd-
gfx/2026-August/151113.html, sent by Alex Deucher on 2026-08-21 as
`[PATCH 6/7]`, From: Le Ma. The body matches the commit under review.]
[One revision on the list; the index shows no replies under that
message. No NAK. Reviewed-by was already on the submission. It was
included in the amd-drm-next-7.4 pull on 2026-09-10.] [No stable
nomination in the thread.]

`b4 dig` was not usable: the commit is not in this checkout, so there is
no local SHA, and lore.kernel.org returned an Anubis challenge.

**Step 4.2**
Record: [Sent to amd-gfx. Maintainer sign-off is Alex Deucher. Reviewer
is Hawking Zhang, author of the A+A mmhub query.]

**Step 4.3**
Record: [No bugzilla, syzbot, or Reported-by link. The failure mode is
established from the code, not from an external report.]

**Step 4.4**
Record: [The 7-patch batch is independent amdgpu fixes sharing a send.
This patch's diff does not touch partition, KFD, or XCC code.]

**Step 4.5**
Record: [Stable-list search was not completed; lore is behind Anubis. No
stable discussion was found on the amd-gfx thread. That is not used as a
reason to reject.]

## Phase 5: Code semantics

**Step 5.1**
Record: [`amdgpu_device_ip_init`, `amdgpu_device_ip_late_init`,
`amdgpu_device_ip_fini`. Callees that matter: `amdgpu_xgmi_add_device`,
`amdgpu_get_xgmi_hive`, `amdgpu_xgmi_set_pstate`,
`amdgpu_xgmi_remove_device`.]

**Step 5.2**
Record: [`amdgpu_device_ip_init` is called from `amdgpu_device_init()`
during PCI probe (`amdgpu_drv.c` uses `devm_drm_dev_alloc()`). Failure
logs `amdgpu_device_ip_init failed` and jumps to `release_ras_con`, so
the GPU never sets `accel_working`. `ip_late_init` runs only after that
succeeds. `ip_fini` runs on teardown.]

**Step 5.3**
Record: [`amdgpu_xgmi_add_device()` returns 0 at the `!supported` check
before any hive or PSP call. `amdgpu_get_xgmi_hive()` returns NULL when
`hive_id` is 0. `amdgpu_xgmi_remove_device()` returns `-EINVAL` when
unsupported. `amdgpu_xgmi_set_pstate()` returns 0 when `get_xgmi_hive()`
fails.]

**Step 5.4**
Record: [PCI probe → `amdgpu_device_init` → early init (sets
`connected_to_cpu` on gmc12, sets `supported` only on gmc9 XGMI) →
`mmhub_v4_2_0_get_xgmi_info()` fills `num_physical_nodes` for A+A →
`amdgpu_device_ip_init` hits the unguarded test. Reachable on every boot
of that hardware. Not a userspace syscall trigger.]

**Step 5.5**
Record: [Other `num_physical_nodes > 1` tests remain in reset and PSP
paths. PSP initialize/terminate already no-op or only log when the XGMI
TA is absent. `amdgpu_device_recovery_prepare()` also requires a hive
pointer, which stays NULL. The legacy full-reset fallback can still
queue `xgmi_reset_work` from the node count alone; that work warns and
returns if the hive is missing. That residual path is outside this
patch. It does not change the probe fix.]

## Phase 6: This tree

**Step 6.1**
Record: [Yes. `git describe HEAD` is `v7.3.6` (VERSION 7, PATCHLEVEL 3,
SUBLEVEL 6). The three unguarded tests are at `amdgpu_device.c` lines
2502, 2791, and 2954. `git grep` found no `num_physical_nodes > 1 &&` in
this file. The A+A query that creates the false positive is already in
HEAD.]

**Step 6.2**
Record: [Clean apply for the three changed conditions. The August patch
context around those `if` statements matches this file. Expected
difficulty: clean apply, or a trivial line-offset fuzz.]

**Step 6.3**
Record: [No earlier fix for this bug in this tree. `git log --grep='non-
xgmi' -- drivers/gpu/drm/amd/amdgpu/` is empty.]

## Phase 7: Subsystem

**Step 7.1**
Record: [DRM amdgpu, GPU driver] [IMPORTANT for users of that hardware;
peripheral relative to the whole kernel]

**Step 7.2**
Record: [Actively developed. The A+A mmhub/gmc12 path landed in this
tree in March 2026, and the fix went to drm-next for 7.4 in September
2026.]

## Phase 8: Impact and risk

**Step 8.1**
Record: [Driver-specific and platform-specific: multi-node AMD A+A where
`connected_to_cpu` is true, `xgmi.supported` stays false, and the mmhub
register reports `PF_MAX_REGION >= 1` so `num_physical_nodes > 1`.
Single-node A+A (`max_region == 0` → `num_physical_nodes == 1`) does not
enter the block. Real XGMI hives keep `supported == true`.]

**Step 8.2**
Record: [Every probe on that hardware. Not triggerable by an
unprivileged user as a separate action; the machine fails to bring the
GPU up during driver init.]

**Step 8.3**
Record: [`WARN_ON` plus `amdgpu_device_ip_init` returning `-ENOENT`, so
the GPU does not initialize. Severity HIGH for those systems.]

**Step 8.4**
Record: [Benefit: those GPUs initialize instead of failing probe. Risk:
very low, three boolean conjunctions, no API or behavior change on
actual XGMI. Benefit outweighs risk.]

## Phase 9: Synthesis

**Step 9.1**
For: probe failure with a concrete mechanism verified in this tree; the
code that sets `num_physical_nodes` without `xgmi.supported` is already
here; the fix is three lines; maintainer sign-off and review by the
author of the A+A query; real XGMI behavior is unchanged.

Against: platform-specific rather than universal; no public bug report;
a few other `num_physical_nodes > 1` sites are left alone, including a
legacy reset fallback.

Unresolved: stable-list discussion (lore blocked). Whether
`PF_MAX_REGION` is greater than 0 on every A+A board is taken from the
author's description plus the mmhub code that copies that register; the
failure if it is greater than 0 is verified.

**Step 9.2**
1. Obviously correct and tested? PASS. The early return in
   `amdgpu_xgmi_add_device()` makes the old success check wrong;
   reviewed by Hawking Zhang and applied by Alex Deucher. No separate
   Tested-by.
2. Fixes a real bug that affects users? PASS. A+A multi-node probe fails
   in this tree.
3. Important issue? PASS. Device init failure, severity HIGH for that
   hardware.
4. Small and contained? PASS. One file, three conditions.
5. No new features or APIs? PASS.
6. Can apply to the local tree? PASS. The buggy lines are present and
   unchanged.

**Step 9.3**
Record: [Not a device-ID, quirk-table, DT, build, or documentation
exception. It qualifies as a normal bug fix.]

**Step 9.4**
The v7.3.6 driver already queries mmhub for A+A node count without
marking XGMI supported. Init then treats "add device returned 0" as a
hive, warns, and fails the GPU. Guarding the three XGMI operations with
`xgmi.supported` is the correct, contained fix and does not change
Vega20, Arcturus, Aldebaran, or other gmc9 XGMI hives.

## Verification

- [Phase 1] Parsed the supplied message: subsystem drm/amdgpu, action
  "skip", tags are Le Ma SOB, Hawking Zhang Reviewed-by, Alex Deucher
  SOB. No Fixes, Reported-by, Link, or Cc: stable.
- [Phase 2] Read `amdgpu_device_ip_init` (2502), `ip_late_init` (2791),
  and `ip_fini` (2954). All three test only `num_physical_nodes > 1`.
- [Phase 2] `amdgpu_xgmi_add_device()` returns 0 when `!xgmi.supported`
  before setting `hive_id` (`amdgpu_xgmi.c` 934–935). `hive_id` is
  assigned only later in that function (945 and 959).
- [Phase 2] `amdgpu_get_xgmi_hive()` returns NULL when `!hive_id`
  (629–635). The init caller then hits `WARN_ON(!hive)` and returns
  `-ENOENT`.
- [Phase 2] `__devm_drm_dev_alloc()` uses `kzalloc` (`drm_drv.c` 838).
  Probe uses it (`amdgpu_drv.c` 2433), so `hive_id` starts at 0.
- [Phase 2] `amdgpu_xgmi_remove_device()` returns `-EINVAL` when
  unsupported (1079–1080). `amdgpu_xgmi_set_pstate()` returns 0 when the
  hive lookup fails (735–737).
- [Phase 2] `xgmi.supported = true` occurs only in `gmc_v9_0.c` (1573,
  1576). `gmc_v12_0_early_init()` sets `connected_to_cpu` only.
- [Phase 3] `git blame` on the three sites: introduced 2019–2021. `git
  merge-base --is-ancestor` confirms `be3f235bb61b71`, `20fe5d020fe5a`,
  and `ae19135340f65` are in HEAD.
- [Phase 3] `git show be3f235bb61b71`: mmhub `get_xgmi_info()` runs on
  `connected_to_cpu` even when `xgmi.supported` is false.
  `mmhub_v4_2_0_get_xgmi_info()` sets `num_physical_nodes = max_region +
  1` and is limited to A+A.
- [Phase 3] `git log --grep='non-xgmi' -- drivers/gpu/drm/amd/amdgpu/`
  returned nothing. `git grep 'num_physical_nodes > 1 &&'` in
  `amdgpu_device.c` returned nothing.
- [Phase 4] Fetched https://lists.freedesktop.org/archives/amd-
  gfx/2026-August/151113.html. Patch 6/7, same diff, Reviewed-by already
  present, no replies. Neighboring subjects are unrelated. drm-next-7.4
  pull (2026-09-10) lists this commit under Le Ma.
- [Phase 4] `b4 dig` not run: no local SHA. lore.kernel.org fetch hit
  Anubis. Stable-list discussion: UNVERIFIED.
- [Phase 5] `amdgpu_device_ip_init()` is called from
  `amdgpu_device_init()` at line 4120; failure logs and goes to
  `release_ras_con` before `accel_working` is set.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile
  VERSION/PATCHLEVEL/SUBLEVEL are 7/3/6. Buggy code is in this tree; the
  fix is not.
- [Phase 8] Failure mode verified as WARN plus `-ENOENT` during probe,
  not inferred from the commit text alone.
- UNVERIFIED: no public reproducer or user report beyond the maintainer
  description that A+A sets `num_physical_nodes > 1`. The code path if
  that register value is greater than 0 is verified.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 499597d01b6c7..0543941ce28ac 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -2515,7 +2515,8 @@ static int amdgpu_device_ip_init(struct amdgpu_device *adev)
 	/**
 	 * In case of XGMI grab extra reference for reset domain for this device
 	 */
-	if (adev->gmc.xgmi.num_physical_nodes > 1) {
+	if (adev->gmc.xgmi.num_physical_nodes > 1 &&
+	    adev->gmc.xgmi.supported) {
 		if (amdgpu_xgmi_add_device(adev) == 0) {
 			if (!amdgpu_sriov_vf(adev)) {
 				struct amdgpu_hive_info *hive = amdgpu_get_xgmi_hive(adev);
@@ -2804,7 +2805,7 @@ static int amdgpu_device_ip_late_init(struct amdgpu_device *adev)
 	     adev->asic_type == CHIP_ALDEBARAN))
 		amdgpu_dpm_handle_passthrough_sbr(adev, true);
 
-	if (adev->gmc.xgmi.num_physical_nodes > 1) {
+	if (adev->gmc.xgmi.num_physical_nodes > 1 && adev->gmc.xgmi.supported) {
 		mutex_lock(&mgpu_info.mutex);
 
 		/*
@@ -2967,7 +2968,7 @@ static int amdgpu_device_ip_fini(struct amdgpu_device *adev)
 	if (amdgpu_sriov_vf(adev) && adev->virt.ras_init_done)
 		amdgpu_virt_release_ras_err_handler_data(adev);
 
-	if (adev->gmc.xgmi.num_physical_nodes > 1)
+	if (adev->gmc.xgmi.num_physical_nodes > 1 && adev->gmc.xgmi.supported)
 		amdgpu_xgmi_remove_device(adev);
 
 	amdgpu_amdkfd_device_fini_sw(adev);
-- 
2.53.0

