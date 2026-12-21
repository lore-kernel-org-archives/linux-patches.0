Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873558;
	b=KfTOJ/I53+rjR5sfdoDo9JYdCanmPVpZpq/b3wQi1GdI7CwkOsT70Mgot4lteNx6Ngr/
	 +kZQyAhPml2US3DQvZrG0lYq5IWkyZTIl8b7jwotrgXvwwb3v2ZRYWXHQ6Ebi4zpV7AiE
	 Bqf+QrQHWBH/V7+Yav08+72SDa1ahSlH8/stz3WCohDnnaqj8i4rpMiEQa2B/ku4zPPSL
	 FjbomxaDEbRHaQw7h+h/vl4KdsdaapdCtW9mSldpMmKrJPfqhhVKyCu2NoPj+OZenCz9q
	 BTflmrHUs8nWrU2EFInEMLJ+x3TFuePU+YKs9z/9EG4/3MedUDJHVh2DuNOT/M2INoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4EAJycTmvi3clSLVZrCwxKrD0KF4g58fMKtaL8ImjeQ=;
	b=YI2vsyjNg04vdLtZcsChsyXoZX/e72u3K6m8b8jxX/Jk3ZXi5BBWMYtTuhbQy4m3wS93
	 rirB4p3RoNmRRIoVQtaC+eDUc4r9kO4GSyfQwu7bN/JeIEIPA7PMF0sWwpQCGYa51iBvg
	 CV/mBEtY7hjkzEYzRByDjSofbEkvm79HNDZwxOSknUdKKAevZ2IR5j2HAp7tspetrEsT3
	 gpknt66OtA/ClMicO2j7yYMoraP0vbR1isk22Dc5y1UboZGGzU/hnDXpc8uO77ldVVPLI
	 skfLtowLJpDFrjG6kTDEPfkiIdJu6rDbQv/oP2CLwKXpbqw3tsuDi9EC2tX0qUkT5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkcI8Tnf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FF3606A696;
	Mon, 21 Dec 2026 17:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkcI8Tnf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCB81F00AE7;
	Mon, 21 Dec 2026 17:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873558;
	bh=4EAJycTmvi3clSLVZrCwxKrD0KF4g58fMKtaL8ImjeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bkcI8Tnft+L+txXSVNuNknWALjQCDuPlhMnDekoaE4zc/n3GroV0YqbrhRHmKNhmV
	 MBp5/llYUwh0ZVLoMlIs5hFTkPKrGqkLTKdOibus4ueBfNdd0ypsCrvnL/utJSbxTO
	 bBCaw0ofknz6l8RIJVWC8wj2fS5tAbC5biF8+bwLLR3CdVrAnU9jrE6uIbw/mhJDJq
	 PeoL9r+1gUhMiyXfn/q86lVELeyBmmQCl3GoHFpYbAxL+kIugps0uWxFNEAeghkKEM
	 pkBejPyQxpulN0AqHQBaWlKCw9sVimNDJxF4JO/pvH9CXuFf2ctzdShSsD5SdquF05
	 Cp/26Uggvmm3A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tao Zhou <tao.zhou1@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/ras: do not fail hw_init on ras eeprom errors
Date: Mon, 21 Dec 2026 11:51:49 -0500
Message-ID: <20261221171316.1184659-194-sashal@kernel.org>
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

From: Tao Zhou <tao.zhou1@amd.com>

[ Upstream commit e2bffeb34dd0ad6b361d7334d3073836860d07de ]

Even if eeprom is not functional, other RAS functions can
still work, no need to block the whole driver initialization.

Previously-retired bad pages are no longer loaded when
ras_core_eeprom_recovery() fails, so the GPU keeps using known-bad
memory;
New bad pages cannot be persisted as well.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The EEPROM failure path in this 7.3.6 tree still aborts all of RAS
hardware init. That takes the GPU down on parts that use unified RAS,
and the change is the same non-fatal policy the older RAS path already
uses.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1**
Record: [drm/amd/ras] [do not fail] [keep RAS `hw_init` going when
EEPROM init, bad-page recovery, or storage-status check fails]

**Step 1.2**
Tags present:
- Signed-off-by: Tao Zhou <tao.zhou1@amd.com> (author)
- Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer in `MAINTAINERS`)

No `Fixes:`, no `Reported-by:`, no `Tested-by:`, no `Cc: stable`, no
`Link:`. Absence of `Fixes:` / `Cc: stable` is expected for this review.

**Step 1.3**
Record: EEPROM not working should not block the rest of RAS init.
Symptom today: `ras_core_hw_init()` returns the EEPROM error, so the RAS
IP block fails and `amdgpu_device_init()` bails out at phase 2. The
message also states the leftover limitation: if
`ras_core_eeprom_recovery()` fails, previously retired pages are not
loaded (GPU can keep using known-bad memory) and new bad pages are not
persisted. No kernel version range is named. Root cause as written:
EEPROM failure is treated as fatal for the whole RAS init even though
the other RAS blocks already came up.

**Step 1.4**
Record: This is a direct bug fix, not a disguised cleanup. It changes
fatal error handling to warnings and continues init.

## PHASE 2: DIFF ANALYSIS

**Step 2.1**
Record: One file, `drivers/gpu/drm/amd/ras/core/core.c`, function
`ras_core_hw_init()` only. About +35/−16 lines. Single-function error-
path change.

**Step 2.2**
Before: `ras_fw_eeprom_hw_init()` / `ras_eeprom_hw_init()`,
`ras_core_eeprom_recovery()`, and `ras_*_eeprom_check_storage_status()`
any non-zero return jumps to `init_err6` / `init_err7`, tears down
PSP/ACA/MP1/NBIO/UMC/GFX (and EEPROM only if init had succeeded), and
fails the caller.

After: those three failures are logged (`RAS_DEV_WARN` for init and
storage-status, `RAS_DEV_ERR` for recovery) and execution falls through
to `ras_process_init()`. `is_initialized` is set and the function
returns 0 if the process thread starts. EEPROM `hw_fini` still runs on
the `ras_process_init()` failure path and from `ras_core_hw_fini()`.

**Step 2.3**
Record: Logic / init-failure policy. EEPROM is no longer fatal. It is
not a leak, race, UAF, or bounds fix. The in-code note argues that
skipping `hw_fini` is safe when init failed before `ras_tbl_mutex`
exists: the non-firmware append path returns `-EINVAL` while
`ras_max_record_count` is 0 and never locks; the firmware path is
claimed not to append if the MP1 EEPROM callback is missing.

**Step 2.4**
Record: The control flow is small and matches the long-standing non-
unified RAS policy in this tree (`amdgpu_ras_init_badpage_info()` sets
`is_eeprom_valid = !ret` and returns 0 if load fails). Regression risk
is limited:

- On the real “EEPROM I/O failed” path, `__check_ras_table_status()` /
  `__check_ras_fw_table_status()` call `mutex_init()` before the read or
  SMU message, so a later `mutex_destroy()` in `hw_fini` is valid.
- Non-firmware `ras_eeprom_append()` returns `-EINVAL` before
  `mutex_lock()` when `ras_max_record_count` is still 0.
- `ras_fw_eeprom_append()` does **not** check `sys_func` before
  `mutex_lock()`, so the comment overstates that guard. On this tree
  that early `-EINVAL` is not the hardware-failure path:
  `ras_mp1_hw_init()` already failed if `sys_func` is NULL, and
  `mp1_v13_0` sets `.mp1_send_eeprom_msg`.
- Known tradeoff, same as the legacy path: retired pages are not
  reserved and new ones are not stored if EEPROM is dead. That is why
  the GPU is allowed to come up.

## PHASE 3: GIT HISTORY

**Step 3.1**
Record: `git blame -L 400,480 drivers/gpu/drm/amd/ras/core/core.c` shows
the fatal `goto init_err6` from `13c91b5b4378b` (`drm/amd/ras: Add
rascore unified interface function`, committer date 2025-10-13).
Firmware EEPROM init/status were added by `89b814a34a954` and
`e82f9aac39885` (Gangliang Xie, Dec 2025 author dates, committed
2026-03-04). `git merge-base --is-ancestor 13c91b5b4378b HEAD` is true.
`git describe` on that commit is `amd-drm-
fixes-6.18-2025-10-16-20-g13c91b5b4378b`. The bug is in this tree.

**Step 3.2**
Record: No `Fixes:` tag. Not applicable.

**Step 3.3**
Record: Recent history on `drivers/gpu/drm/amd/ras/` is active (EEPROM
format, bad-page count, PMFW EEPROM). `git log --grep="do not fail
hw_init on ras eeprom" -- drivers/gpu/drm/amd/ras/` is empty. The
candidate is not in this checkout. It is one commit, not a numbered
series. Later mainline (v7.4-rc3) kept the same non-fatal policy after
an EEPROM-manager refactor; that refactor is not in 7.3.6 and is not a
prerequisite. This diff matches the pre-refactor function that is in
this tree.

**Step 3.4**
Record: Tao Zhou has a long series of amdgpu RAS commits in this tree
(bad-page format, UMC, RMA). Hawking Zhang reviewed it. Alex Deucher is
the listed amdgpu maintainer and signed it off.

**Step 3.5**
Record: No referenced prerequisite commit. The functions the diff calls
(`ras_fw_eeprom_hw_init`, `ras_eeprom_hw_init`,
`ras_core_eeprom_recovery`, `ras_*_check_storage_status`,
`ras_process_init`) all exist here. Standalone for this tree.

## PHASE 4: MAILING LIST AND EXTERNAL RESEARCH

**Step 4.1**
Record: No commit SHA is in the tree, so `b4 dig -c` could not be used.
Lore search `https://lore.kernel.org/amd-
gfx/?q=do+not+fail+hw_init+on+ras+eeprom` did not return a standalone
patch thread. The subject does appear in Alex Deucher’s `[pull] amdgpu,
amdkfd, drm, UAPI drm-next-7.4` (2026-09-10, lore
`20260910213040.826425-1-alexander.deucher@amd.com`) as `Tao Zhou:
drm/amd/ras: do not fail hw_init on ras eeprom errors`. amd-gfx subject
indexes for July–September 2026 have no separate posting of that
subject. No NAK found. No series revisions found.

**Step 4.2**
Record: Public To/Cc list for a standalone submission was not found. The
commit itself carries Reviewed-by Hawking Zhang and Signed-off-by Alex
Deucher, who is the MAINTAINERS entry for `drivers/gpu/drm/amd/`.

**Step 4.3**
Record: No `Reported-by:` or `Link:` bug URL. The failure mode is
visible in code: any EEPROM error becomes `amdgpu_ras_mgr_hw_init()`
failure, then `amdgpu_device_ip_hw_init_phase2()` failure, then `goto
init_failed` in `amdgpu_device_init()`.

**Step 4.4**
Record: In the 7.4 pull this commit sits next to a later EEPROM-manager
rewrite (`ras_eeprom_mgr.c`). That rewrite is not required to apply this
patch. v7.4-rc3’s `ras_core_hw_init()` still warns `"RAS EEPROM init
failed (%d), bad page persistence disabled"` and continues, so the
policy was not reverted.

**Step 4.5**
Record:
`https://lore.kernel.org/stable/?q=do+not+fail+hw_init+on+ras+eeprom`
did not show a discussion of this patch (hits were unrelated stable
release mail). No recorded reason it was rejected for stable.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1**
Record: Modified function: `ras_core_hw_init()`.

**Step 5.2**
Record: Only caller is `amdgpu_ras_mgr_hw_init()` in
`drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c` (bare-metal / PF
path). SR-IOV VFs call `amdgpu_virt_ras_hw_init()` instead.
`amdgpu_ras_mgr_hw_init()` runs from IP-block `hw_init` during device
init (`amdgpu_device_ip_hw_init_phase2`) and again from
`amdgpu_ras_mgr_resume_after_reset()` if RAS is not already ready. Not
an interrupt handler. It is the GPU probe path when unified RAS is on.

**Step 5.3**
Record: Callees on this path: `ras_psp/aca/mp1/nbio/umc/gfx_hw_init`,
`ras_fw_init_feature_flags`, `ras_fw_eeprom_hw_init` or
`ras_eeprom_hw_init`, `ras_core_eeprom_recovery` →
`ras_umc_load_bad_pages`, storage-status check, `ras_process_init`
(kthread). Fini path destroys the EEPROM mutex and tears down the same
blocks.

**Step 5.4**
Record: Reachable from device init, not from an unprivileged syscall
directly. Trigger is loading amdgpu on a GPU with unified RAS enabled
and a failing EEPROM or bad-page reload. Unified RAS is turned on in
`amdgpu_ras_mgr_sw_init()` for MP0 `13.0.6`, `13.0.12`, and `13.0.14`
(the comment in that function says it is disabled otherwise). Those
parts use the multi-AID/XCD RAS config.

**Step 5.5**
Record: The legacy path in `amdgpu_ras_init_badpage_info()` already
treats EEPROM init failure and `amdgpu_ras_load_bad_pages()` failure as
non-fatal (`is_eeprom_valid = false`, `return 0`). Device-init comments
say only a bad-GPU case should stop amdgpu init. The unified path is the
one that still fails the whole driver. A June 2025 amdgpu patch reviewed
by Tao Zhou did the same for the old injector path: keep RAS running
when EEPROM init failed, and do not save new pages.

## PHASE 6: THIS TREE

**Step 6.1**
Record: Local tree is `v7.3.6` (`Makefile` `VERSION=7 PATCHLEVEL=3
SUBLEVEL=6`, `git describe HEAD` = `v7.3.6`). `ras_core_hw_init()` still
has the fatal gotos at lines 434–449 of
`drivers/gpu/drm/amd/ras/core/core.c`. The bug is present. The fix is
not.

**Step 6.2**
Record: The “before” side of the diff matches this file, including the
`ras_fw_eeprom_*` vs `ras_eeprom_*` split and `init_err6` / `init_err7`.
Expected to apply cleanly. The v7.4 EEPROM-manager rewrite is not in
this tree and must not be pulled in with it.

**Step 6.3**
Record: `git log --grep` on `drivers/gpu/drm/amd/ras/` found no
equivalent “do not fail hw_init” change. No alternate fix is already
applied.

## PHASE 7: SUBSYSTEM

**Step 7.1**
Record: DRM amdgpu RAS, driver-specific but on the GPU init path for the
MP0 versions above. Criticality: IMPORTANT for those GPUs (init failure
means no device), not core-kernel.

**Step 7.2**
Record: `drivers/gpu/drm/amd/ras/` is actively changing in this tree
(EEPROM, UMC, bad pages). The fatal behavior has been there since the
unified RAS core was added, not from a one-off last-week patch.

## PHASE 8: IMPACT AND RISK

**Step 8.1**
Record: Users of amdgpu with unified RAS (MP0 13.0.6 / 13.0.12 /
13.0.14). Other GPUs return before creating the RAS core
(`uniras_enabled` stays false).

**Step 8.2**
Record: Trigger is EEPROM init, bad-page reload, or storage-status
failure during RAS `hw_init` (probe, and re-init after reset if RAS was
not left ready). Not a userspace-triggerable security bug. Common enough
on datacenter GPUs with a bad or busy RAS EEPROM that the driver already
special-cases it on the legacy path.

**Step 8.3**
Record: Today the failure mode is device init failure (`hw_init of IP
block <ras> failed` → `init_failed`). Severity HIGH: the GPU does not
come up. After the fix, the GPU comes up without bad-page persistence.
That can leave known-bad pages in use; the commit states that, and the
legacy path already accepts it rather than failing probe.
`ras_fw_eeprom_check_storage_status()` already always returns 0, so the
storage-status `goto` only bites the non-firmware path (I/O or
checksum), which is not the RMA-threshold halt (`is_rma = true`, return
0).

**Step 8.4**
Record: Benefit is high for the affected GPUs (probe no longer dies on
EEPROM). Risk is low: one function, maintainer sign-off, same policy as
`amdgpu_ras_init_badpage_info()`, realistic failure paths initialize the
mutex before returning an error. Benefit outweighs risk.

## PHASE 9: SYNTHESIS

**Step 9.1**

For:
- Real init failure: EEPROM errors fail the RAS IP block and then the
  whole amdgpu device.
- Same non-fatal policy already shipped in the legacy RAS EEPROM path in
  this tree.
- Small, one function, matches this file, no new API.
- Reviewed by Hawking Zhang, signed off by Alex Deucher, included in the
  drm-next-7.4 pull, and still present in v7.4-rc3 after a later
  refactor.
- Code the patch touches is in 7.3.6 and the bug was introduced with
  unified RAS, which is already enabled here for MP0 13.0.6/12/14.

Against:
- No separate bug report or stable nomination was found.
- If recovery fails, retired pages are not loaded. That is intentional
  and already how the old path behaves.
- The comment about `ras_fw_eeprom_append()` is stronger than the code:
  that function locks `ras_tbl_mutex` unconditionally. On this tree the
  NULL-callback case does not get there, because MP1 init would already
  have failed and the v13 ops provide `mp1_send_eeprom_msg`.

Unresolved: no public review thread beyond the pull listing; no user
crash report tied to this subject.

**Step 9.2**
1. Obviously correct and tested? PASS — control flow is local and
   matches existing amdgpu policy; reviewed and kept in 7.4. The
   firmware-append comment is slightly wrong, but the reachable EEPROM
   failure path still initializes the mutex first.
2. Fixes a real bug that affects users? PASS — RAS `hw_init` failure
   fails GPU init on unified-RAS parts.
3. Important? PASS — device init failure, HIGH, not a cosmetic warning.
4. Small and contained? PASS — one function in one file.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS — the pre-change source matches
   `ras_core_hw_init()` in v7.3.6.

**Step 9.3**
Record: Not a device-ID, quirk, DT, build, or docs exception. It
qualifies as a normal bug fix.

**Step 9.4**
Backport to this 7.3.6 tree. EEPROM failure should not take the GPU
down, and this patch is the contained version of a policy this driver
already uses.

Verification:
- [Phase 1] Parsed subject and tags from the given message: author Tao
  Zhou, Reviewed-by Hawking Zhang, SOB Alex Deucher; no Fixes/Reported-
  by/Cc/Link
- [Phase 2] Read `ras_core_hw_init()` at lines 395–477; diff matches the
  fatal gotos still in the file
- [Phase 2] Read `ras_eeprom_hw_init()` / `__check_ras_table_status()`:
  `mutex_init` at eeprom.c:1125 happens before the EEPROM read;
  `ras_eeprom_append()` returns `-EINVAL` before `mutex_lock` when
  `ras_max_record_count` is 0
- [Phase 2] Read `ras_fw_eeprom_hw_init()` /
  `__check_ras_fw_table_status()`: early `-EINVAL` if
  `mp1_send_eeprom_msg` is missing is before `mutex_init`; SMU failures
  return after `mutex_init` at eeprom_fw.c:381
- [Phase 2] Read `ras_fw_eeprom_append()` lines 226–262: it
  `mutex_lock`s with no `sys_func` check (comment is overstated)
- [Phase 2] `mutex_destroy`: empty inline unless `CONFIG_DEBUG_MUTEXES`;
  debug version only warns if the mutex is locked
  (`kernel/locking/mutex-debug.c`)
- [Phase 3] `git blame -L 400,480`: fatal path from `13c91b5b4378b`; fw
  hooks from `89b814a34a954` and `e82f9aac39885`
- [Phase 3] `git merge-base --is-ancestor 13c91b5b4378b HEAD` succeeded;
  `git describe` on it is `amd-drm-
  fixes-6.18-2025-10-16-20-g13c91b5b4378b`
- [Phase 3] `git log --grep="do not fail hw_init on ras eeprom" --
  drivers/gpu/drm/amd/ras/` returned nothing
- [Phase 3] `git log --author="Tao Zhou" -- drivers/gpu/drm/amd/ras/`
  shows prior RAS fixes by the same author
- [Phase 4] Lore amd-gfx search found the subject only inside the
  2026-09-10 drm-next-7.4 pull
  (`20260910213040.826425-1-alexander.deucher@amd.com`), not a
  standalone review thread
- [Phase 4] amd-gfx subject indexes for 2026-07, 2026-08, 2026-09: no
  separate posting
- [Phase 4] stable lore search: no discussion of this patch
- [Phase 4] v7.4-rc3 `core.c` (public mirror) still continues after
  `"RAS EEPROM init failed (%d), bad page persistence disabled"`
- [Phase 5] `ras_core_hw_init` caller: `amdgpu_ras_mgr_hw_init()` only;
  phase2 at `amdgpu_device.c:2475` does `goto init_failed` on any IP
  `hw_init` error
- [Phase 5] `uniras_enabled = true` only for MP0 `IP_VERSION(13, 0,
  6/12/14)` in `amdgpu_ras_mgr_sw_init()`
- [Phase 5] Legacy `amdgpu_ras_init_badpage_info()` returns 0 when
  EEPROM init or bad-page load fails
- [Phase 5] `.mp1_send_eeprom_msg = mp1_v13_0_eeprom_send_msg` in
  `amdgpu_ras_mp1_v13_0.c`
- [Phase 6] `git describe HEAD` = `v7.3.6`; `Makefile` SUBLEVEL 6;
  current `ras_core_hw_init` still fails on EEPROM errors
- [Phase 7] `MAINTAINERS` lists Alex Deucher for `drivers/gpu/drm/amd/`
- [Phase 8] `ras_fw_eeprom_check_storage_status()` always returns 0;
  non-fw RMA threshold sets `is_rma` and does not fail init
- UNVERIFIED: no public patch-review replies (Ack/NAK) beyond the pull
  listing and the Reviewed-by already in the message; no user report URL

**YES**

 drivers/gpu/drm/amd/ras/core/core.c | 51 ++++++++++++++++++++---------
 1 file changed, 35 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/core.c b/drivers/gpu/drm/amd/ras/core/core.c
index 0e19cf41bc26f..cacb662975382 100644
--- a/drivers/gpu/drm/amd/ras/core/core.c
+++ b/drivers/gpu/drm/amd/ras/core/core.c
@@ -431,37 +431,56 @@ int ras_core_hw_init(struct ras_core_context *ras_core)
 		ret = ras_fw_eeprom_hw_init(ras_core);
 	else
 		ret = ras_eeprom_hw_init(ras_core);
-	if (ret)
-		goto init_err6;
 
-	ret = ras_core_eeprom_recovery(ras_core);
+	/*
+	 * NOTE:
+	 * For ras_fw_eeprom_hw_init, if it fails without control->ras_tbl_mutex
+	 * initialized, the ras_fw_eeprom_append won't be executed since ras_core
+	 * or sys_func or sys_func->mp1_send_eeprom_msg is null.
+	 *
+	 * For eeprom_hw_init, if it fails without control->ras_tbl_mutex
+	 * initialized, control->ras_max_record_count will be 0 and
+	 * ras_eeprom_append will return -EINVAL since
+	 * (num + control->ras_num_recs) > control->ras_max_record_count),
+	 * and control->ras_tbl_mutex won't be used anymore before
+	 * ras_eeprom_hw_fini
+	 * Thus skip ras_eeprom_hw_fini in failed path is harmless.
+	 */
 	if (ret) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Failed to recovery ras core, ret:%d\n", ret);
-		goto init_err6;
+		RAS_DEV_WARN(ras_core->dev,
+			"RAS EEPROM init failed (%d), bad page persistence disabled\n",
+			ret);
+	} else {
+		ret = ras_core_eeprom_recovery(ras_core);
+		if (ret) {
+			RAS_DEV_ERR(ras_core->dev,
+				"Failed to recovery ras core, ret:%d\n", ret);
+		} else {
+			if (ras_fw_eeprom_supported(ras_core))
+				ret = ras_fw_eeprom_check_storage_status(ras_core);
+			else
+				ret = ras_eeprom_check_storage_status(ras_core);
+
+			if (ret)
+				RAS_DEV_WARN(ras_core->dev,
+					"Failed to check eeprom storage status, ret:%d\n", ret);
+		}
 	}
 
-	if (ras_fw_eeprom_supported(ras_core))
-		ret = ras_fw_eeprom_check_storage_status(ras_core);
-	else
-		ret = ras_eeprom_check_storage_status(ras_core);
-	if (ret)
-		goto init_err6;
-
 	ret = ras_process_init(ras_core);
 	if (ret)
-		goto init_err7;
+		goto init_err6;
 
 	ras_core->is_initialized = true;
 
 	return 0;
 
-init_err7:
+init_err6:
 	if (ras_fw_eeprom_supported(ras_core))
 		ras_fw_eeprom_hw_fini(ras_core);
 	else
 		ras_eeprom_hw_fini(ras_core);
-init_err6:
+
 	ras_gfx_hw_fini(ras_core);
 init_err5:
 	ras_umc_hw_fini(ras_core);
-- 
2.53.0

