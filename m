Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874514;
	b=wbGMDx303YJEjhWVOButncJnFbPIjdG9I3b05U7vfFMFrBqDFXMewhg4e3FJih1WoD6Y
	 6JuGVw2A+FO5/GsbELyvz/BLunyv4v4YqQzz/e8Ov/L1h0mXoufiphBXLM1lpSoxoP8Si
	 qv9XnNjQed7ndRawKEt+CGIo4rn/kbxdMoFR9DnS0vXjtqhxj2GbDDEATezrc0YC/1rWP
	 Hnu8oA5KC010tPWRQfVyaTy3z8OdUPHA+dK+eI3FsEaSynXf1LTOLMgCUPmSaeiQdDeji
	 u7Rdz7Yn9bIHtC9yMt3q51TMLML/kFUxMvJU/ESTj4E3YnfPIcJ1EO82Rl02XHD9hBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HPzonDbEgBxutrWw2VRTXibFKIWALsk6pEUUGtLMGH4=;
	b=K4y6lC4moBQ21QAABJQBqwp/vvd9qPXZ3K/e39drANwbt4v89vAQOT9GvlpFwLrtsm7m
	 mUAEUjvtB3H5Nvi/sjH7syqdXyC5A/SUKH4I7tWMWXZWRGpAfu6zgsxNZN7A1+GPPilMm
	 VFVIiTEpOokwOUNypgbaQ/DEjz72Iaf15nnW+WNOO02vayDvoITBvcodud88PtxfsA3T3
	 yZYSyWXDnCEtLaS+wc81ePPGla0s8KU5bvZzczD7F3J4NoE4Ws2yLed3qZsZN8mh1DM7z
	 QKcXleZy9Wj3kIIv5A1ikOO68mrhYuYmxQhyVi421SN1NfM0uNVqfMVVVn+8aqS2INQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGKVkQI8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972AC607F3A8;
	Mon, 21 Dec 2026 17:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGKVkQI8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC2841F000DC;
	Mon, 21 Dec 2026 17:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874514;
	bh=HPzonDbEgBxutrWw2VRTXibFKIWALsk6pEUUGtLMGH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GGKVkQI8njAVYmEU1m/rQZ4YvtVipSwi4vO5ion8MQqRWQN4H690h0IKf1GAMIRFf
	 XRtpmP/DuuaO9EbeXGdN1jZ3slTtqvETqW1KB4FDYDuYf+Z0kQbfiUjYRR9MIhxk/r
	 PeaLoM2UHly2VHzdv4hEP5eip2dDYDRYn1D0+TL4XFsrcq055NWzsGe+MeQa3/51nn
	 HlSAIOZb61yDzOJj9i9v9XZSEIeOGw++YAYd29Wsfu8QFznvXwMvYBzq7QPgxaPxIi
	 21uFR3jcbvzNXntfHmxKuOXNhnGBLsNa/6COK+u8WztwVe2QUJP/vM2LB3uSKDLBu4
	 35iJ0j4FOxU2w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Harry Wentland <harry.wentland@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	sunpeng.li@amd.com,
	Rodrigo.Siqueira@amd.com,
	alexander.deucher@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: pull colorops into state when recreating a plane
Date: Mon, 21 Dec 2026 12:00:26 -0500
Message-ID: <20261221171316.1184659-711-sashal@kernel.org>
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

From: Harry Wentland <harry.wentland@amd.com>

[ Upstream commit 20331505df9c7d8b29f2f9309231607a41a74120 ]

[Why]
When should_reset_plane() forces a plane's dc_plane_state to be
recreated (e.g. on every ALLOW_MODESET commit on DCN < 3.2),
fill_dc_plane_attributes() re-derives the plane's color pipeline from
the DRM colorop states. The per-stage helpers look up each colorop
with for_each_new_colorop_in_state(), which only iterates colorops
attached to the current commit. If userspace didn't touch color in
that commit the colorops are absent, so the fixed matrix (YUV->RGB),
shaper, 3D LUT and regamma all silently fall back to bypass. This
corrupts the plane's colors - e.g. an HDR P010 video losing its
color-space conversion - until the pipeline happens to be re-committed.

[How]
When recreating a plane that has an active color_pipeline, call
drm_atomic_add_affected_colorops() so the plane's colorops are pulled
into the commit and the derivation sees the current pipeline instead
of defaulting every stage to bypass. This mirrors what the core
already does on a modeset via drm_atomic_add_affected_planes().

Assisted-by: Copilot:claude-opus-4.8
Signed-off-by: Harry Wentland <harry.wentland@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Link: https://patch.msgid.link/20260825153539.213495-1-harry.wentland@amd.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The plane-recreation path in this 7.3.6 tree drops an active AMD color
pipeline whenever the commit does not already contain the colorops. The
fix is a 13-line call to an existing helper and should be backported
here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/amd/display] [pull] When `should_reset_plane()` recreates a
plane, pull that plane's colorops into the atomic commit so the color
pipeline is reprogrammed from the current state.

**Step 1.2**
Record: Tags present:
- `Reviewed-by: Alex Hung <alex.hung@amd.com>`
- `Signed-off-by: Harry Wentland <harry.wentland@amd.com>` (author; AMD
  display color maintainer)
- `Link: https://patch.msgid.link/20260825153539.213495-1-
  harry.wentland@amd.com`
- `Assisted-by: Copilot:claude-opus-4.8`
- No `Fixes:`, no `Reported-by:`, no `Cc: stable@vger.kernel.org`, no
  `Tested-by:`. Absence of `Fixes:` and `Cc: stable` is expected for
  this review and is not a negative signal.
- Single reviewer, the AMD color-pipeline developer. No syzbot report.

**Step 1.3**
Record: On a plane recreate, `fill_dc_plane_attributes()` rebuilds the
DC color pipeline by looking up each colorop with
`for_each_new_colorop_in_state()`. That iterator only sees colorops
attached to the current commit. If userspace did not touch color, every
stage is derived as bypass: the fixed YUV-to-RGB matrix, shaper, 3D LUT,
and regamma. An HDR P010 plane loses its color-space conversion until
some later commit happens to include the colorops. The stated trigger is
`should_reset_plane()` returning true, including every `ALLOW_MODESET`
commit on DCN older than 3.2. The fix calls
`drm_atomic_add_affected_colorops()` so the derivation sees the current
pipeline. No kernel version range is named. No stack trace.

**Step 1.4**
Record: This is an explicit bug fix, not a disguised cleanup. The
subject is "pull ... into state", and the body describes silent color
corruption.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c`,
+13/−0. One function modified: `dm_update_plane_state()`, in the
enable/recreate branch, after `amdgpu_dm_plane_helper_check_state()` and
before `dc_create_plane_state()`. Single-file surgical fix.

**Step 2.2**
Record: Before, a plane that `should_reset_plane()` marked for
recreation went straight to `dc_create_plane_state()` and
`fill_dc_plane_attributes()` with whatever colorops userspace had put in
that commit. After, if `new_plane_state->color_pipeline` is set, the
driver first calls `drm_atomic_add_affected_colorops(state, plane)` and
aborts the check on error. That is the normal atomic-check path for an
already-enabled plane whose DC plane state is being rebuilt. Cursor
planes never get a color pipeline (`dm_plane_init_colorops()` returns
before creating one), so the new condition does not run for them.

**Step 2.3**
Record: Logic/correctness fix. `drm_atomic_get_colorop_state()` (used by
`drm_atomic_add_affected_colorops()`) duplicates the colorop's current
state into the commit. The per-stage helpers in `amdgpu_dm_color.c` then
find those states.

Verified failure when the colorops are absent:
- `__set_dm_plane_colorop_degamma()` returns `-EINVAL` when its colorop
  is not in the commit, so `amdgpu_dm_plane_set_colorop_properties()`
  returns before programming the matrix, multiplier, shaper, 3D LUT, or
  blend.
- `amdgpu_dm_update_plane_color_mgmt()` then falls through to
  `amdgpu_dm_plane_set_color_properties()`. The public color-pipeline
  build does not define `AMD_PRIVATE_COLOR` (no Makefile sets it), so
  those legacy blobs stay empty and the stages stay bypassed. The atomic
  check still returns success.
- Earlier in the same function, a NULL plane CTM forces
  `gamut_remap_matrix.enable_remap = false`.
- `fill_plane_color_attributes()` returns immediately with
  `COLOR_SPACE_SRGB` when the client has
  `DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE`, so the YUV encoding property is
  not applied either.
- The 3x4, multiplier, shaper, 3D LUT, and blend helpers themselves
  treat a missing colorop state as bypass and return 0. Degamma fails
  first, so they are not reached on a commit that contains no colorops.
  The visible result is the same: the recreated plane is programmed
  without the active pipeline.

The 3x4 matrix colorop is the YUV-to-RGB stage in
`amdgpu_dm_build_default_pipeline()`.

**Step 2.4**
Record: The fix is obviously correct and matches the existing core
pattern. `drm_atomic_add_affected_planes()` already calls
`drm_atomic_add_affected_colorops()` for a plane whose `color_pipeline`
is set, and `drm_atomic_helper_check_modeset()` uses that on a real
modeset. A second call is idempotent: `drm_atomic_get_colorop_state()`
returns the state already in the commit. Errors are `-EDEADLK` or
`-ENOMEM`; `amdgpu_dm_atomic_check()` returns them, and the DRM core
restarts on `-EDEADLK`. The plane mutex is taken with the commit's
acquire context, the same way the core helper does it. No new API, no
data-structure change, no unrelated edits. Regression risk is low.

## Phase 3: Git history

**Step 3.1**
Record: The recreate site (`fill_dc_plane_attributes()` after
`needs_reset`) dates to 2018–2019 (`9e869063b002`, `f6ff2a08f49d`,
`695af5f9a519`). The DCN &lt; 3.2 `allow_modeset` force-reset is from
`70a1efac712c` (2019), retargeted to `IP_VERSION` in `ed342a2e78c4`
(2023). The colorop programming that makes the bug reachable landed
2025-11-26: `9ba25915efba` (colorop path in
`amdgpu_dm_update_plane_color_mgmt()`) and `16e0f785b87fe` (3x4 matrix
lookup via `for_each_new_colorop_in_state()`). Both are ancestors of
this tree. The bug has been in the tree since the color pipeline was
wired up, through v7.3.6 (2026-11-23).

**Step 3.2**
Record: No `Fixes:` tag. Not applicable. The introducing behavior is the
combination of plane recreation (2018/2019) and colorop lookup that only
sees colorops already in the commit (2025-11-26).

**Step 3.3**
Record: Recent `amdgpu_dm.c` history is unrelated display fixes (IPS,
DVI EDID, runtime PM, self-refresh, backlight, lock leak). Related color
commits already in this tree:
- `6bf7969a145e` duplicates colorops only inside
  `drm_atomic_helper_duplicate_state()` (suspend/resume). It does not
  cover a normal atomic commit.
- `6955d6bca053` adds colorops from `drm_atomic_add_affected_planes()`,
  which the helper runs when the CRTC actually needs a modeset.
- `88f8113ab118` (2026-09-03) restores `plane->color_mgmt_changed`
  tracking so a colorop update itself is programmed. Its message says
  gamescope night mode (shaper/3D LUT) was broken without that. It does
  not pull untouched colorops in when the plane is recreated for another
  reason.

`git log --grep='affected_colorops'` and `--grep='colorops'` on
`amdgpu_dm.c` show no existing copy of this fix. Standalone patch: the
message-id is `...-1-...` and the lore thread is a single patch, not
`X/Y`.

**Step 3.4**
Record: Harry Wentland is a long-standing AMD display contributor;
recent commits in this tree include color and bounds fixes
(`e4c3ab59021e`, `4f40873f8a41`, `1e453f7e776b`). Alex Hung, who
reviewed, is the author of the colorop programming this fix depends on.

**Step 3.5**
Record: The only dependency is `drm_atomic_add_affected_colorops()`,
exported from `drivers/gpu/drm/drm_atomic.c` and present in this tree.
`new_plane_state->color_pipeline` exists on `struct drm_plane_state`. No
earlier commit in a series is required. The patch applies at the
existing `goto out` / `WARN_ON(dm_new_plane_state->dc_state)` site
(local lines 5931–5935).

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig` needs a commit object, and this commit is not in the
checkout. The message-id fetch of `https://lore.kernel.org/amd-
gfx/20260825153539.213495-1-harry.wentland@amd.com/t.mbox.gz` is the
original thread. Submitted 2026-08-25 as `[PATCH]` (one revision). Alex
Hung replied 2026-08-26 with only `Reviewed-by: Alex Hung
<alex.hung@amd.com>`. No NAK, no requested changes, no stable nomination
in review. The posted diff matches the candidate exactly.

**Step 4.2**
Record: To/Cc on the submission is `amd-gfx@lists.freedesktop.org`. The
reviewer is the AMD color-pipeline developer. No separate `b4 dig -w`
result, because there is no local commit object.

**Step 4.3**
Record: No `Reported-by:` and no bugzilla/syzbot link. The failure mode
is described by the author and matches the code. Real userspace is
corroborated by `88f8113ab118` in this tree, which names gamescope
shaper/3D LUT updates as a broken colorop path.

**Step 4.4**
Record: The thread contains only this patch. No companion patches.

**Step 4.5**
Record: A lore search of `stable` for "pull colorops into state" does
not find this patch. Fuzzy hits are an older series, `drm/colorop: Keep
colorop state consistent across atomic commits`, which is the
suspend/resume duplication already in this tree as `6bf7969a145e`. No
stable discussion says this fix was rejected.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: Modified function: `dm_update_plane_state()`. Callees that
matter: `drm_atomic_add_affected_colorops()`,
`fill_dc_plane_attributes()`, `amdgpu_dm_update_plane_color_mgmt()`,
`amdgpu_dm_plane_set_colorop_properties()`, and the per-stage
`__set_dm_plane_colorop_*()` helpers.

**Step 5.2**
Record: `dm_update_plane_state()` is static. Both call sites are in
`amdgpu_dm_atomic_check()`: first with `enable=false` (remove), then
`enable=true` (add). The new code is only in the enable branch.
`amdgpu_dm_atomic_check()` is the amdgpu DM atomic-check hook, reached
from `DRM_IOCTL_MODE_ATOMIC`.

**Step 5.3**
Record: `drm_atomic_add_affected_colorops()` walks every colorop owned
by the plane and calls `drm_atomic_get_colorop_state()`, which
duplicates `colorop->state` into the commit under the plane's modeset
lock. `fill_dc_plane_attributes()` then calls
`amdgpu_dm_update_plane_color_mgmt()`, which programs DC from those
states.

**Step 5.4**
Record: Userspace atomic commits that recreate a plane with
`color_pipeline` set reach this path. Color pipelines are created for
non-cursor planes when `dce_version >= DCN_VERSION_3_0`
(`dm_plane_init_colorops()`). `should_reset_plane()` returns true for
every `state->allow_modeset` commit when `DCE_HWIP < IP_VERSION(3, 2,
0)`, and also for modeset, scaling, rotation, format, zpos, blending,
and adding or removing another plane on the CRTC. A true CRTC modeset
already pulls colorops in via `drm_atomic_helper_check_modeset()` →
`drm_atomic_add_affected_planes()`. The broken cases are the non-modeset
recreates, including the DCN 3.0/3.1 `ALLOW_MODESET` hammer. Those ASICs
are exactly the ones that both have a color pipeline and force a reset.
DCN 3.2 and newer still hit it on scale, format, zpos, and overlay
changes.

**Step 5.5**
Record: The same "add affected colorops when `color_pipeline` is set"
pattern already exists in `drm_atomic_add_affected_planes()` and in
`drm_atomic_helper_duplicate_state()`. No sibling driver bug was
searched beyond amdgpu; Intel has its own color-pipeline code and this
patch does not touch it.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`; Makefile is `VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`. The buggy sequence is in
`dm_update_plane_state()` at lines 5928–5950: `needs_reset` is required,
then `fill_dc_plane_attributes()` runs with no
`drm_atomic_add_affected_colorops()` call. The colorop helpers and
`drm_atomic_add_affected_colorops()` are present. The bug was introduced
when colorop programming landed (2025-11-26) on top of the older reset
path.

**Step 6.2**
Record: Clean apply. The local lines around the insertion match the
patch context (`amdgpu_dm_plane_helper_check_state()`, `goto out`,
`WARN_ON(dm_new_plane_state->dc_state)`, `dc_create_plane_state()`).
Only the line numbers differ (local ~5933 versus the submitted @@ 6337).

**Step 6.3**
Record: No commit in this tree adds `drm_atomic_add_affected_colorops()`
inside `dm_update_plane_state()`. The suspend/resume and modeset paths
do not cover this recreate path.

## Phase 7: Subsystem

**Step 7.1**
Record: AMDGPU display (`drivers/gpu/drm/amd/display`). Criticality:
IMPORTANT. It is a widely used GPU display driver, not core
mm/scheduler, and the bug only fires when a color pipeline is selected.

**Step 7.2**
Record: Actively maintained. The last 20 commits on `amdgpu_dm.c` in
this tree are 2026 fixes. The color-pipeline code itself is mature
enough to be the default (not under `AMD_PRIVATE_COLOR`) and is used by
gamescope.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific and config-specific. Affected users are AMD DCN
3.0 and newer (RDNA2 and later, including Van Gogh / Steam Deck class
parts, which are DCN 3.0.x and therefore both have a pipeline and take
the `ALLOW_MODESET` reset) running userspace that set
`DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE` and selected a pipeline. Gamescope
is a known user of these colorops in this kernel.

**Step 8.2**
Record: Trigger is a successful atomic commit that recreates the DC
plane without including colorops. On DCN 3.0 and 3.1 that is every
commit with `DRM_MODE_ATOMIC_ALLOW_MODESET`, which compositors set
whenever a modeset is permitted. On all DCN 3.x it is also a scale,
rotate, format, zpos, blend, or overlay change. An unprivileged local
client that can issue atomic commits on the DRM device can trigger it.
It is not a timing race.

**Step 8.3**
Record: Failure mode is silent wrong colors: HDR/P010 loses YUV-to-RGB,
and shaper, 3D LUT, and regamma drop to bypass, while the ioctl
succeeds. It stays wrong until a later commit includes the colorops.
Severity: HIGH for color-managed scanout (persistent visual corruption),
not a panic or a memory-safety bug.

**Step 8.4**
Record: Benefit is high for that population: the pipeline survives the
plane recreates compositors already perform. Risk is low: 13 lines, one
existing helper, error codes the atomic check already returns, no change
when `color_pipeline` is NULL (DCN 2.x and cursors). Benefit outweighs
risk.

## Phase 9: Synthesis

**Step 9.1**
For: real, silent, persistent color corruption; reachable from normal
atomic commits; gamescope already depends on this pipeline in 7.3; fix
is tiny and matches core; reviewed by the color-pipeline author; helper
and call site both exist here; clean context match; not already fixed.

Against: no crash, CVE, or syzbot report; only clients that opted into
the color pipeline; no `Tested-by`; no stable nomination on the list.
Those do not outweigh a successful commit that programs bypass over an
active HDR pipeline.

Unresolved: no user bug report beyond the author's description and the
gamescope note in `88f8113ab118`. The mechanism was confirmed in this
tree's code, so that gap does not decide the verdict.

**Step 9.2**
1. Obviously correct and tested? PASS. The helper is the same one core
   uses on modeset; Alex Hung reviewed; behavior follows directly from
   `drm_atomic_get_colorop_state()` duplicating current state. No
   separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. Recreate without colorops
   programs bypass and returns success. Gamescope uses this pipeline.
3. Important? PASS. Persistent wrong colors on HDR and color-managed
   planes, including every `ALLOW_MODESET` commit on DCN 3.0/3.1. Not a
   panic; it is user-visible display corruption on a path compositors
   hit routinely.
4. Small and contained? PASS. +13 lines, one function, one file.
5. No new features or APIs? PASS. Calls an existing exported helper.
6. Applies to this tree? PASS. Context matches v7.3.6; dependency is
   already present.

**Step 9.3**
Record: No exception category. It is a correctness fix, not a device ID,
quirk, DT update, build fix, or documentation change.

**Step 9.4**
Backport to this 7.3.6 tree. The bug is present, the fix is self-
contained, and leaving it out keeps color-managed AMD planes wrong
across ordinary atomic updates.

## Verification

- [Phase 1] Parsed subject and body from the candidate. Tags: Reviewed-
  by Alex Hung, SOB Harry Wentland, Link to message-id
  `20260825153539.213495-1`. No Fixes, Reported-by, or Cc stable.
- [Phase 2] Diff is +13 in `dm_update_plane_state()`: call
  `drm_atomic_add_affected_colorops()` when `color_pipeline` is set,
  before `dc_create_plane_state()`.
- [Phase 2] Read `amdgpu_dm_update_plane_color_mgmt()`,
  `amdgpu_dm_plane_set_colorop_properties()`, and the per-stage helpers.
  Missing degamma state returns `-EINVAL` and the legacy fallback leaves
  CTM/shaper/3D LUT/blend bypassed. `fill_plane_color_attributes()`
  forces `COLOR_SPACE_SRGB` when the plane color-pipeline cap is set.
- [Phase 2] Read `drm_atomic_add_affected_colorops()` and
  `drm_atomic_get_colorop_state()`: they duplicate the current colorop
  state. `amdgpu_dm_atomic_check()` returns the error, including
  `-EDEADLK`.
- [Phase 3] `git blame` on the reset site, the DCN &lt; 3.2 check, the
  3x4 lookup, and the colorop call in
  `amdgpu_dm_update_plane_color_mgmt()`.
- [Phase 3] `git log --oneline -20 -- amdgpu_dm.c` and `--grep` for
  `affected_colorops` / `colorops`: this fix is not in the tree.
  `6bf7969a145e` is suspend/resume only. `88f8113ab118` only tracks
  colorop changes.
- [Phase 3] `git show 6bf7969a145e`: colorop duplication is inside
  `drm_atomic_helper_duplicate_state()` only.
- [Phase 4] Fetched `https://lore.kernel.org/amd-
  gfx/20260825153539.213495-1-harry.wentland@amd.com/t.mbox.gz`. Thread
  is the patch plus Alex Hung's Reviewed-by on 2026-08-26. No NAK, no
  v2, no Cc stable. `msgid.link` WebFetch returned 403; the lore mbox
  succeeded. `b4 dig -c` was not run: the commit is not in this
  checkout.
- [Phase 4] Lore stable search for the subject does not list this patch.
- [Phase 5] `dm_update_plane_state()` callers are the two sites in
  `amdgpu_dm_atomic_check()` (lines 6312 and 6352). Color pipelines are
  created for non-cursor planes on DCN &gt;= 3.0. `AMD_PRIVATE_COLOR` is
  not set by any Makefile.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Insertion context at lines
  5931–5935 matches the patch. `drm_atomic_add_affected_colorops` is
  exported and is not called from `amdgpu_dm.c`.
- [Phase 8] Failure mode verified in code: successful commit, color
  stages left in bypass. Severity HIGH for color-managed scanout.
- UNVERIFIED: No independent user report or `Tested-by` was found. The
  gamescope connection is from the commit message of `88f8113ab118`,
  which is in this tree, not from a runtime test here.

**YES**

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 3ca3af44cd7f3..efd50296863e6 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -6062,6 +6062,19 @@ static int dm_update_plane_state(struct dc *dc,
 		if (ret)
 			goto out;
 
+		/*
+		 * Recreating the plane re-derives its DC color pipeline from the
+		 * colorop states in this commit. Pull the plane's colorops in so
+		 * the derivation sees the current pipeline; otherwise every stage
+		 * silently defaults to bypass (dropping YUV->RGB, shaper, 3D LUT
+		 * and regamma) when userspace didn't touch color in this commit.
+		 */
+		if (new_plane_state->color_pipeline) {
+			ret = drm_atomic_add_affected_colorops(state, plane);
+			if (ret)
+				goto out;
+		}
+
 		WARN_ON(dm_new_plane_state->dc_state);
 
 		dc_new_plane_state = dc_create_plane_state(dc);
-- 
2.53.0

