Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874956;
	b=Fz7yq8GFyZMHNIa4kmcO8VBF4NbVrYsuNdvDgcRTIjlrzYTnwQoIhtX79QsP0qSJO1xY
	 CdUP+FHTJ//gK2ZvV0CmBeWwHIEcB5OUCSiXhDLi0Cmev6F/8PAOTAvNQOVU4IZxEtYR4
	 ujzYX4N9F5D64Iy1cEu5CN6+1L7vJXngYE1z1iKHKvHIJW9Y5bGRHbbqZXdBctwzVhJT4
	 ezzvpZmhuK+7U48Yl3AnioXXWLXZpUV8VWC9rsVRVvyLMj7GwbzQPAePujtWiJOxiesf2
	 3uleX+sCvd3voklkrUUxvLJW0UOTqMZKTT/PXTp/L/zfoQ6fLK3a9s8O6ldjtC1tXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ya9lCqbKJ0SEvh6NxygoCZTM35YHFslLHl6TNxCFnVs=;
	b=UXyLfSH/yyrNTGw9+Uydn+NbnKw/jvzakYvKSTGQWZXTBTiSqKWbINLqK5gD8PG9g7UA
	 EVVCE9uZwcreiU4ZI0yAiKHSlBg08sLU5cA1fEgWwqyPAhr5CtG7ZbUwbL2LOL11/o6yz
	 oUofIZuST/LQtvj8K36IKvQHyf0qVq25mzo71H2e7up4MSigrIpuGRHpFnHAHz1f9n6Bz
	 3agQAMekKw+wBQkdMZ2SOcGbaXJLEvEND0v1cnJyYVAOEXkm51eZrZNuhe5Of70A1BHDa
	 c2xW0pA+fntW27fDap93sQYlICtds1EGenSLRf1YHpFMHCmjshMciedZJjfSmoeX39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns9t0opT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D072E61673D4;
	Mon, 21 Dec 2026 17:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns9t0opT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B9E1F000DE;
	Mon, 21 Dec 2026 17:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874956;
	bh=ya9lCqbKJ0SEvh6NxygoCZTM35YHFslLHl6TNxCFnVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ns9t0opTAr3AStz/9FsoumW9q3b4I8zV/UMS0IduawwU37iIlpgqOqqmECqISrUS7
	 Zf/SjgOh1k1kifKsu2Evi8SsGvWmhhrrwe55tUHg7e/dCizDhcMu0JhzHmBgwTBleg
	 of9Pt8+hT6DSXGXRAeD3qdesQs/1/mKBqXmsX6oYezDQYJboMMxPBgdf2ET6Pd7iNw
	 Irkvufun9jyYXH9ZBtXWgC+AEd+UbGavpjzYCfNdhrDGWRevtMXTOjqvCKRrmE0PHi
	 swPkjkDOXMOPsFcGKgmRjV1WWwJzi252weTZlEtKJV5xUW8dFGhrCxqoumhX6YYy7K
	 gqTA5cBiALP8g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Horatio Zhang <hongkun.zhang@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: skip IMU microcode request for GC 12.1
Date: Mon, 21 Dec 2026 12:04:34 -0500
Message-ID: <20261221171316.1184659-959-sashal@kernel.org>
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

From: Horatio Zhang <hongkun.zhang@amd.com>

[ Upstream commit 90e6b21e737d9c00b5df97e1a75aa53694276aea ]

vBIOS has the support of IMU firmware. Requesting it now fails and
aborts GPU init:

  amdgpu 0001:01:00.0: early_init of IP block <gfx_v12_1> failed -19
  amdgpu 0001:01:00.0: Fatal error during GPU init

v2: drop the MODULE_FIRMWARE declaration.

Signed-off-by: Horatio Zhang <hongkun.zhang@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is v7.3.6. This commit fixes a fatal amdgpu init failure
on GC 12.1 hardware that this tree already supports, and the change
applies cleanly here.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1**
Record: [drm/amdgpu] [skip] [do not request a separate IMU microcode
file for GC 12.1]. The verb is “skip”; the intent is to stop a firmware
request that aborts GPU init.

**Step 1.2**
Record: Tags present:
- Signed-off-by: Horatio Zhang <hongkun.zhang@amd.com> (author)
- Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
- Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of
  those tags is expected for this review and is not a negative signal.
- Body note: “v2: drop the MODULE_FIRMWARE declaration.”

**Step 1.3**
Record: On a real device (`0001:01:00.0`), requesting IMU firmware fails
and `gfx_v12_1` early init returns -19 (`-ENODEV`).
`amdgpu_driver_load_kms()` then logs “Fatal error during GPU init”. The
author states vBIOS already contains the IMU firmware, so the separate
`amdgpu/gc_12_1_0_imu.bin` request is wrong on the production path. No
kernel version range is named.

**Step 1.4**
Record: This is an explicit bug fix, not a disguised cleanup. v2 only
removes a firmware-module declaration that advertised a file the driver
should not request.

## PHASE 2: DIFF ANALYSIS

**Step 2.1**
Record: Two files, +2/−3.
- `drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c`: one condition in
  `gfx_v12_1_init_microcode()`
- `drivers/gpu/drm/amd/amdgpu/imu_v12_1.c`: delete
  `MODULE_FIRMWARE("amdgpu/gc_12_1_0_imu.bin")`
Scope: single-subsystem, surgical.

The committed patch (90e6b21e737d) is:

```diff
        if (adev->gfx.imu.funcs) {
- if (adev->gfx.imu.funcs->init_microcode) {
+               if (adev->gfx.imu.funcs->init_microcode &&
+                   adev->firmware.load_type != AMDGPU_FW_LOAD_PSP) {
                        err = adev->gfx.imu.funcs->init_microcode(adev);
```

plus removal of the `MODULE_FIRMWARE` line.

**Step 2.2**
Record:
- Hunk 1 (normal probe path inside `gfx_v12_1_init_microcode`): before,
  any non-NULL `init_microcode` hook was called. After, that hook runs
  only when firmware load type is not PSP. PSP is the default for this
  ASIC class (`amdgpu_fw_load_type` defaults to -1, and
  `amdgpu_ucode_get_load_type()` maps that to `AMDGPU_FW_LOAD_PSP`).
- Hunk 2: the module no longer declares `amdgpu/gc_12_1_0_imu.bin` to
  userspace/initramfs tooling. `imu_v12_1_init_microcode()` still calls
  `amdgpu_ucode_request()` for the non-PSP paths (direct and RLC
  backdoor), which are the paths that actually program IMU RAM from that
  blob.

**Step 2.3**
Record: Logic/correctness fix. `imu_v12_1_init_microcode()` requests
`amdgpu/%s_imu.bin` with `AMDGPU_UCODE_REQUIRED`.
`amdgpu_ucode_request()` turns a missing file into `-ENODEV`. That error
is returned from `gfx_v12_1_init_microcode()`, so
`gfx_v12_1_early_init()` fails. In `amdgpu_device.c`, a non-`-ENOENT`
early-init error sets `total = false` and the function returns
`-ENODEV`, which `amdgpu_driver_load_kms()` reports as a fatal GPU init
error.

On the PSP path, `gfx_v12_1_hw_init()` does not call
`imu.funcs->load_microcode`. That call exists only for
`AMDGPU_FW_LOAD_DIRECT` and, via
`gfx_v12_1_rlc_backdoor_autoload_enable()`, for
`AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO`. Skipping `init_microcode` on PSP
therefore leaves `adev->gfx.imu_fw` NULL on a path that never
dereferences it. PSP’s `fw_load_skip_check()` skips ucode slots whose
`fw` pointer is NULL, so IMU_I/IMU_D are not uploaded from a missing
file. vBIOS supplies that firmware instead.

**Step 2.4**
Record: Obviously correct and minimal. Direct and backdoor loading still
request and program the blob. The PSP path, which is what fails in the
log, stops treating a vBIOS-resident image as a required linux-firmware
file. Regression risk is low: no new lock, no API change, and the error
path that currently kills init is the path being bypassed.

## PHASE 3: GIT HISTORY

**Step 3.1**
Record: `git blame` on `gfx_v12_1.c` lines 567–580 and `imu_v12_1.c`
lines 35–55 attributes the request to `a0f8297068cf5` (“drm/amdgpu: add
imu support for gc 12_1”, Likun Gao, committed 2025-12-08). The
surrounding gfx microcode init came from `ad5f1ee0a9b03` (“drm/amdgpu:
Add initial support for gfx v12_1”, same day). Both are ancestors of
HEAD.

**Step 3.2**
Record: No Fixes: tag. The introducing commit is `a0f8297068cf5`, and
`git merge-base --is-ancestor` confirms it is in this tree. The fix
itself, `90e6b21e737d9c00b5df97e1a75aa53694276aea` (Horatio Zhang,
2026-08-31, committed by Alex Deucher 2026-09-02), is not an ancestor of
HEAD.

**Step 3.3**
Record: Recent history of these files is other GC 12.1 work
(clockgating, IP dump, partition switch). None of it changes the
unconditional IMU request. Standalone patch, not “patch X/Y”.

**Step 3.4**
Record: Horatio Zhang has other amdgpu fixes in this tree (RAS poison
IRQs, a NULL deref in VRAM recovery). This IMU change was reviewed by
Hawking Zhang and Lijo Lazar and committed by Alex Deucher.

**Step 3.5**
Record: No prerequisite commit. `gfx_v12_1_imu_funcs.init_microcode`,
`AMDGPU_FW_LOAD_PSP`, and the `MODULE_FIRMWARE` line all exist here. The
fix stands alone.

## PHASE 4: MAILING LIST

**Step 4.1**
Record: `b4 dig -c 90e6b21e737d` found the series.
- v1:
  https://patch.msgid.link/20260831090909.30544-1-hongkun.zhang@amd.com
  (2026-08-31)
- v2 (applied):
  https://patch.msgid.link/20260831133144.65852-1-hongkun.zhang@amd.com
  (2026-08-31)

v2 is what landed. The only stated change from v1 is dropping
`MODULE_FIRMWARE`. Lijo Lazar replied to v2 with `Reviewed-by` and no
objections. Hawking Zhang’s Reviewed-by was already on the v2
submission. No NAK. No stable nomination in the thread. The patch was
included in Alex Deucher’s amd-drm-next-7.4 pull (2026-09-10).

**Step 4.2**
Record: v2 recipients were amd-gfx, Hawking Zhang, and Shiwu Zhang. Lijo
Lazar reviewed it on-list. Alex Deucher applied it.

**Step 4.3**
Record: No separate bugzilla or syzbot report. The commit itself quotes
the failure from device `0001:01:00.0`: early_init of `gfx_v12_1` failed
-19, then fatal GPU init. That matches `amdgpu_ucode_request()`
returning `-ENODEV` and `amdgpu_device.c` / `amdgpu_kms.c`.

**Step 4.4**
Record: Single-patch series. The other Horatio Zhang commits in the 7.4
pull (soc rev_id, 255 KFD queues) are unrelated and are not required for
this fix.

**Step 4.5**
Record: No stable-list discussion of this fix turned up. That is
expected; it does not argue against backporting.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1**
Record: Modified function: `gfx_v12_1_init_microcode()`. Declaration
removed: `MODULE_FIRMWARE("amdgpu/gc_12_1_0_imu.bin")`. The callee that
fails is `imu_v12_1_init_microcode()`.

**Step 5.2**
Record: `gfx_v12_1_init_microcode()` is called only from
`gfx_v12_1_early_init()` (`gfx_v12_1.c:3290`). `gfx_v12_1_early_init` is
the IP block’s `.early_init`, invoked from the IP early-init loop in
`amdgpu_device.c` during `amdgpu_driver_load_kms()` →
`amdgpu_device_init()`. That is device probe, every boot.
`imu_v12_1_init_microcode` is reached through `gfx_v12_1_imu_funcs`,
installed by `gfx_v12_1_set_imu_funcs()` for non-SR-IOV functions.

**Step 5.3**
Record: `imu_v12_1_init_microcode()` calls `amdgpu_ucode_request(...,
AMDGPU_UCODE_REQUIRED, "amdgpu/%s_imu.bin")`. On success and PSP load it
would also register `AMDGPU_UCODE_ID_IMU_I` and `AMDGPU_UCODE_ID_IMU_D`.
On failure it logs and returns the error. `imu_v12_1_load_microcode()`
returns `-EINVAL` if `imu_fw` is NULL, but `gfx_v12_1_hw_init()` calls
it only for direct load, and the backdoor path calls it only for
`AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO`.

**Step 5.4**
Record: Probe path: userspace opens the DRM device / the driver binds
the PCI GPU → `amdgpu_driver_load_kms` → `amdgpu_device_init` →
`gfx_v12_1_early_init` → `gfx_v12_1_init_microcode` →
`imu_v12_1_init_microcode` → `request_firmware`. Default `fw_load_type`
(-1) selects PSP, so every normal GC 12.1 boot hits the failing request.
An unprivileged user does not invoke it through a syscall; the device
simply fails to initialize.

**Step 5.5**
Record: GC 12.0 and GC 11 still request a real `*_imu.bin` and keep
their `MODULE_FIRMWARE` lines. Those files are part of linux-firmware.
GC 12.1 is the case where vBIOS owns the image. PSP already has a
related skip for MP0 15.0.8 (“IMU ucode is part of IFWI”), which skips
upload of an already-loaded blob; it does not stop the required
`request_firmware` that fails here.

## PHASE 6: THIS TREE

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). Both files exist. The buggy condition is still at
`gfx_v12_1.c:573-575`, and `MODULE_FIRMWARE("amdgpu/gc_12_1_0_imu.bin")`
is still at `imu_v12_1.c:35`. IP discovery registers
`gfx_v12_1_ip_block` for `IP_VERSION(12, 1, 0)`. The bug has been in the
tree since the December 2025 IMU enablement, which is contained in
7.3.y.

**Step 6.2**
Record: Clean apply. The v2 hunk context (`adev->gfx.mec2_fw = NULL`
plus the `init_microcode` if) matches this tree exactly. Line numbers
differ (upstream hunk at 582, local code at 574) because of unrelated
earlier lines, not because the changed code diverged.

**Step 6.3**
Record: `git log --grep="IMU" -- gfx_v12_1.c imu_v12_1.c` shows only the
original enablement and a partition-switch commit. No alternate fix is
present. `git merge-base --is-ancestor 90e6b21e737d HEAD` fails.

## PHASE 7: SUBSYSTEM

**Step 7.1**
Record: DRM amdgpu. Criticality IMPORTANT: a production GPU driver. The
failure is limited to GC 12.1 devices, which this tree already binds.

**Step 7.2**
Record: The GC 12.1 files are actively maintained in this tree
(clockgating, IP dump, partition switch, golden settings). The IMU
request itself has been unchanged since it was added.

## PHASE 8: IMPACT AND RISK

**Step 8.1**
Record: Driver-specific and hardware-specific. Users of AMD GPUs whose
discovery IP is GC 12.1.0. SR-IOV VFs do not install `imu.funcs`, so
they do not take this path. Bare-metal and PF loads do.

**Step 8.2**
Record: Trigger is every driver probe when `fw_load_type` is the default
(-1 → PSP). That is the normal boot path, not an error-injection or
debug path. Forcing direct (0) or RLC backdoor (3) still requests the
file, which those paths need.

**Step 8.3**
Record: Failure mode is fatal GPU initialization: the device does not
come up (`early_init ... failed -19`, then “Fatal error during GPU
init”). Severity HIGH for owners of this GPU. It is a failed probe, not
a kernel panic.

**Step 8.4**
Record: Benefit is high: supported hardware initializes instead of
failing at probe. Risk is very low: two files, five lines, no new API,
PSP path no longer depends on a file vBIOS already provides, and the
paths that program IMU from a file are unchanged.

## PHASE 9: SYNTHESIS

**Step 9.1**
For: real probe failure with a captured log; `-ENODEV` matches
`amdgpu_ucode_request()`; default load type is PSP; PSP init does not
use `imu_fw`; introducing commit is in v7.3.6; fix is three lines,
reviewed by Hawking Zhang and Lijo Lazar, applied by Alex Deucher; v2 is
the latest revision and applies cleanly.

Against: none that hold. It does not add a driver, an API, or a feature.
It does not depend on other 7.4 commits.

Unresolved: the full v1 review mail was not saved; the commit message
and v2 thread already state that v2’s change was dropping
`MODULE_FIRMWARE`. No stable-list thread was found.

**Step 9.2**
1. Obviously correct and tested? PASS. Vendor log, two reviewers,
   maintainer commit, and the PSP vs direct/backdoor split matches
   `gfx_v12_1_hw_init()`.
2. Fixes a real bug that affects users? PASS. GC 12.1 probe fails on the
   default firmware path.
3. Important issue? PASS. The GPU does not initialize.
4. Small and contained? PASS. +2/−3 in two files, one function.
5. No new features or APIs? PASS. Removes a bad required request and its
   module firmware tag.
6. Can apply to this tree? PASS. Context matches v7.3.6.

**Step 9.3**
Record: Not a device-ID, quirk-table, DT, build, or documentation
exception. It qualifies as an ordinary bug fix.

**Step 9.4**
v7.3.6 already contains GC 12.1 IMU support and still requires
`amdgpu/gc_12_1_0_imu.bin` during early init. On the default PSP load
path that file is not how this GPU gets IMU firmware, the request
returns `-ENODEV`, and the driver aborts with a fatal init error.
Skipping the request only for PSP, and dropping the matching
`MODULE_FIRMWARE` line, is the fix that landed upstream. Direct and
backdoor loads still load the blob. The patch is small, reviewed, and
applies to this tree.

Verification:
- [Phase 1] Commit message: vBIOS has IMU firmware; log shows
  `early_init of IP block <gfx_v12_1> failed -19` and `Fatal error
  during GPU init`; v2 drops `MODULE_FIRMWARE`. Tags: SOB Horatio Zhang,
  Reviewed-by Hawking Zhang and Lijo Lazar, SOB Alex Deucher.
- [Phase 2] Upstream patch 90e6b21e737d is +2/−3. Condition added in
  `gfx_v12_1_init_microcode`;
  `MODULE_FIRMWARE("amdgpu/gc_12_1_0_imu.bin")` removed.
- [Phase 2] `amdgpu_ucode_request()` returns `-ENODEV` when
  `request_firmware` fails for `AMDGPU_UCODE_REQUIRED`
  (`amdgpu_ucode.c`).
- [Phase 2] `gfx_v12_1_hw_init()` calls `load_microcode` only for
  `AMDGPU_FW_LOAD_DIRECT` and, through backdoor autoload,
  `AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO`. PSP waits for RLC autoload and
  does not call it.
- [Phase 2] `fw_load_skip_check()` returns true when `!ucode->fw`.
- [Phase 3] `git blame`: request introduced by `a0f8297068cf5`
  (2025-12-08). `git merge-base --is-ancestor a0f8297068cf5 HEAD`
  succeeded. Same check for `90e6b21e737d` failed.
- [Phase 3] `git log --grep=IMU` on the two files: no later fix of this
  request.
- [Phase 4] `b4 dig -c 90e6b21e737d`: v1 and v2 on 2026-08-31; applied
  version is v2. `b4 dig -w`: amd-gfx, Hawking Zhang, Shiwu Zhang. Saved
  thread: Lijo Lazar replied `Reviewed-by` with no objections. Included
  in the 2026-09-10 drm-next-7.4 pull.
- [Phase 5] Only caller of `gfx_v12_1_init_microcode` is
  `gfx_v12_1_early_init`. That is the IP `.early_init` used from
  `amdgpu_device.c` during driver load. `gfx_v12_1_set_imu_funcs()`
  installs the hooks when not an SR-IOV VF.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Local lines
  `gfx_v12_1.c:571-577` and `imu_v12_1.c:35` match the v2 hunk.
  Discovery adds `gfx_v12_1_ip_block` for `IP_VERSION(12, 1, 0)`.
- [Phase 6] `amdgpu_fw_load_type` default is -1;
  `amdgpu_ucode_get_load_type()` default branch returns
  `AMDGPU_FW_LOAD_PSP` for that value.
- [Phase 8] `amdgpu_device.c` returns `-ENODEV` when early_init fails;
  `amdgpu_kms.c` prints “Fatal error during GPU init”.
- UNVERIFIED: full text of the v1 review comments. v2’s stated delta
  (drop `MODULE_FIRMWARE`) is in the commit and the saved v2 mail.

**YES**

 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 3 ++-
 drivers/gpu/drm/amd/amdgpu/imu_v12_1.c | 2 --
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index d7ce1f6a73cd4..d10933d4de566 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -574,7 +574,8 @@ static int gfx_v12_1_init_microcode(struct amdgpu_device *adev)
 	adev->gfx.mec2_fw = NULL;
 
 	if (adev->gfx.imu.funcs) {
-		if (adev->gfx.imu.funcs->init_microcode) {
+		if (adev->gfx.imu.funcs->init_microcode &&
+		    adev->firmware.load_type != AMDGPU_FW_LOAD_PSP) {
 			err = adev->gfx.imu.funcs->init_microcode(adev);
 			if (err)
 				dev_err(adev->dev, "Failed to load imu firmware!\n");
diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v12_1.c b/drivers/gpu/drm/amd/amdgpu/imu_v12_1.c
index fe20cf2b94545..71765c6d2852c 100644
--- a/drivers/gpu/drm/amd/amdgpu/imu_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/imu_v12_1.c
@@ -32,8 +32,6 @@
 #include "gc/gc_12_1_0_sh_mask.h"
 #include "mmhub/mmhub_4_2_0_offset.h"
 
-MODULE_FIRMWARE("amdgpu/gc_12_1_0_imu.bin");
-
 #define TRANSFER_RAM_MASK	0x001c0000
 
 static int imu_v12_1_init_microcode(struct amdgpu_device *adev)
-- 
2.53.0

