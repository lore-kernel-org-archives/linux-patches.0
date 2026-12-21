Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873785;
	b=vfT2subdSNT6aE5FXomq3MKQO7lCeku/mVdQp9altj+TBGnQ+aErSsKCKBSsIbXHA+c+
	 DFZqkYrcj3nAVRyXBTpvj5putXCJKwzchJT4lI/lpomU0BQogD6wzEFVXe+sCJVl6wYk6
	 6+WEuD7yrI7mycIXNVt7DCzbY9H7ujOeGhjvJWJspVGfXwYuOM4WEkJWCdfv16OBI0ov7
	 ezrl+hzQu06G+q1uqqnCG0KJOCvBoG+OAmkehSnO+8jwG4ZpBSxMjP8UFvExX+iRmD+RA
	 aqBbl0V5ZCmSbcau3Q7Jn/TnY+lzWmieKlQdrePZ3/aKq/OoorotsjgzLPPTp+ty4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=UTcvV+AtM/9iDlkxPtbaERuH8UXQ+DCCikf/eKMSNEw=;
	b=ZsIQe8xVc6KzS0Rnl0TEgtKiPKGEfJQf5bYDedD8m8dTtmpQM16G+Z3ISyc2wlo5/XjX
	 oITI3SfZF//Gy4L75q6GVoiThtWn6v2ApBHfTD8WP0V2Bud5MeQGoSWNR024Yb+cbBD5S
	 nSuczUchRCEWoQ19te2C9OejZZ8YLwKLDgxAdkz6ujCg9l8xc9wJ8q2vXFaQwl2+wyIro
	 OyCnT3DJ9P/PbZqODk0A1awJQaVPi9+AUqpSRn90aOq3NTqQsVYHBHv7Foyfv3QUsVqlR
	 otebTs9TMIkE3BWzSH4Ws0u6+4TFMgVoRYhFzg4XrqGYy74jzLFRnXli2rCqOd4xwBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ9PQuBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813CF60B7145;
	Mon, 21 Dec 2026 17:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ9PQuBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624111F000D9;
	Mon, 21 Dec 2026 17:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873785;
	bh=UTcvV+AtM/9iDlkxPtbaERuH8UXQ+DCCikf/eKMSNEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQ9PQuBsdsuwA7SSsvPQN2MSVJSKW2uU9qfRjAPIULObV7YkE/pLNXXb9GDBkupBd
	 2YJVK78HocnP8fiPXft3FcnG2J9lF91ZJP6AfBJk5wof0nUJl2pkUvXMOj2TbwEJPE
	 nnKAFogdsZK1r8xdAWLblHUK7zM381VTd9U5vvdfePV84SFsPTM8D0W3991EeD8hYV
	 hcqwa5G2eX9V7S72aN2xg1Fu/iyJLQFSblxkJY28Ddl9Ltmn+mF3Z1PHE1nEcVVLp4
	 GCE+yHQiR0mJscIoedKeIyh4I/sBQ0oRqAfoMm3xGdop+Xf55qeXl7NCMYG5UUvRex
	 T2sXhsGsD9AMQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shixiong Ou <oushixiong@kylinos.cn>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/sysfb: Clear entire framebuffer in atomic_disable
Date: Mon, 21 Dec 2026 11:53:56 -0500
Message-ID: <20261221171316.1184659-321-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Shixiong Ou <oushixiong@kylinos.cn>

[ Upstream commit bd4f73ca0e1892f8ff37d561a2d04207d3a4a380 ]

drm_sysfb_plane_helper_atomic_disable() previously used
plane_state->src_* coordinates to construct the clear rectangle,
which depends on user-controlled input. Instead, clear the entire
visible framebuffer region using fb_mode dimensions, and use
drm_format_info_min_pitch() to compute the safe per-line clear size
without touching non-visible bytes at the end of each line.

Signed-off-by: Shixiong Ou <oushixiong@kylinos.cn>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
Link: https://patch.msgid.link/20260826075613.483617-1-oushixiong1025@163.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The disable helper in this 7.3.6 tree still sizes a `memset_io()` from
the plane's raw source rectangle. That rectangle is not checked when the
plane is turned off, so a DRM master can drive the clear outside the
firmware framebuffer. The patch replaces it with the firmware mode size
and the line stride, and it should be backported here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/sysfb] [Clear] [entire framebuffer in
`atomic_disable`, instead of the plane source rectangle].

**Step 1.2:** Tags present:
- Signed-off-by: Shixiong Ou \<oushixiong@kylinos.cn\> (author)
- Reviewed-by: Thomas Zimmermann \<tzimmermann@suse.de\> (sysfb
  maintainer; he also applied the patch)
- Signed-off-by: Thomas Zimmermann \<tzimmermann@suse.de\> (committer)
- Link: https://patch.msgid.link/20260826075613.483617-1-
  oushixiong1025@163.com

No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable. Absence
of Fixes/Cc stable is expected for this review and is not a negative
signal. Sasha Levin's sign-off is pipeline metadata and is ignored.

**Step 1.3:** Record: The helper built the clear rectangle from
`plane_state->src_*`, which the message calls user-controlled. The
replacement clears `fb_mode.hdisplay` by `fb_mode.vdisplay` and limits
each line to `min(drm_format_info_min_pitch(), fb_pitch)` so the write
stays inside the visible line. No stack trace, reproducer, or version
range is in the message. The failure mode implied by the message is an
unbounded clear of the scanout buffer.

**Step 1.4:** Record: This is an explicit bug fix, not a disguised
cleanup. The subject is a behavior change of an existing disable path,
and the body names the bad input.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file,
`drivers/gpu/drm/sysfb/drm_sysfb_modeset.c`, one function,
`drm_sysfb_plane_helper_atomic_disable()`. The submitted patch is 7
insertions and 7 deletions. Single-file surgical change.
`drm_sysfb_plane_helper_get_scanout_buffer()` appears only as unchanged
context.

**Step 2.2:** Before, the function took the new plane state and did:

```387:402:drivers/gpu/drm/sysfb/drm_sysfb_modeset.c
        drm_rect_init(&dst_clip,
                      plane_state->src_x >> 16, plane_state->src_y >>
16,
                      plane_state->src_w >> 16, plane_state->src_h >>
16);

        lines = drm_rect_height(&dst_clip);
        linepixels = drm_rect_width(&dst_clip);
        // ...
        dst_vmap += drm_fb_clip_offset(dst_pitch, dst_format,
&dst_clip);
        for (i = 0; i < lines; ++i) {
                memset_io(dst_vmap, 0, linepixels * dst_format->cpp[0]);
                dst_vmap += dst_pitch;
        }
```

`src_*` are `uint32_t` 16.16 values (`include/drm/drm_plane.h`). After
`>> 16` they still reach 65535. That becomes the origin, the line count,
and the per-line byte count (`width * cpp[0]`), then
`drm_fb_clip_offset()` adds `y * pitch + x * cpp` to the mapped base.

After the change, the rectangle is `(0, 0, fb_mode.hdisplay,
fb_mode.vdisplay)`, the per-line length is `min(min_pitch, fb_pitch)`,
and the offset add is removed. The loop still steps by `fb_pitch` for
`vdisplay` lines. This is the plane-disable commit path, not probe and
not the update path.

**Step 2.3:** Record: Memory-safety / bounds bug. On disable, the core
does not validate source coordinates (Phase 5). The old clear can start
past the mapped framebuffer and can write a per-line length larger than
the stride, for far more lines than the mode has. The fix clears only
the firmware-described visible region and never more than one stride per
line. It is not a lock, refcount, leak, or quirk change.

**Step 2.4:** Record: The fix matches the pre-merge simpledrm behavior,
which cleared `fb_pitch * vdisplay` from the start of the buffer (commit
`177dfbdb7e67d`'s parent). Probe already rejects a visible size larger
than the mapped resource (`height * stride` versus `resource_size()` in
simpledrm, and the same pattern in efidrm/vesadrm/ofdrm), so the new
loop stays inside that mapping. `drm_format_info_min_pitch()` is already
used by these drivers. The callback signature is unchanged. Regression
risk is low: disable still paints black, but only inside the visible
mode.

## Phase 3: Git history

**Step 3.1:** Record: `git blame -L 373,406` attributes the rectangle
and the `memset_io` loop to `177dfbdb7e67db` ("drm/sysfb: Merge primary-
plane functions", Thomas Zimmermann, 2025-04-01). That commit copied
ofdrm's per-line clear and dropped simpledrm's full-buffer clear. The
format pointer in this function was later switched to `sysfb->fb_format`
by `27a7e8b6c5814`; the source-rectangle logic was left as introduced.
The bug has been in-tree since that merge, which is contained in this
checkout.

**Step 3.2:** Record: No Fixes: tag. Not applicable. The introducing
commit is `177dfbdb7e67db`, and it is an ancestor of HEAD (blame and
`git log -- drivers/gpu/drm/sysfb/drm_sysfb_modeset.c` both show it).

**Step 3.3:** Record: Recent history of this file is the sysfb
extraction and later fixes (`27a7e8b6c5814` NULL-deref of CRTC state in
this same function, blit-function lookup, atomic-state rename). None of
them replace the source-rectangle clear. The lore thread is a single
patch, not "patch X/Y". Standalone.

**Step 3.4:** Record: Shixiong Ou already has sysfb fixes in this tree:
`c6f48e59ece01` (ofdrm fb_size overflow) and `958f35cbb8955` (ofdrm
`is_avivo()` comparison). Thomas Zimmermann, maintainer and author of
the buggy helper, reviewed and committed this change.

**Step 3.5:** Record: No prerequisite commit.
`drm_format_info_min_pitch()`, `sysfb->fb_mode`, `fb_pitch`, and
`fb_format` are all present. The patch does not depend on another change
in the series.

## Phase 4: Mailing list

**Step 4.1:** Record: The commit is not in HEAD, so `b4 dig -c <sha>`
cannot be used. The Link message-id was fetched directly. Thread:
https://lore.kernel.org/dri-
devel/20260826075613.483617-1-oushixiong1025@163.com/ (posted
2026-08-26, one revision). Thomas Zimmermann replied the same day:
"Thank you for implementing the idea. This looks good AFAICT" and gave
Reviewed-by. No NAK, no requested rewrite, no Cc: stable suggestion in
the thread.

**Step 4.2:** Record: Original recipients were Thomas Zimmermann, Javier
Martinez Canillas, Maarten Lankhorst, Maxime Ripard, David Airlie,
Simona Vetter, dri-devel, and linux-kernel. The sysfb maintainer
reviewed it.

**Step 4.3:** Record: No Reported-by and no bugzilla/syzbot link. The
trigger is visible from the code: `drm_atomic_plane_check()` returns
success as soon as the plane has no CRTC, before the source-coordinate
checks.

**Step 4.4:** Record: Single patch. The maintained version matches the
posted diff.

**Step 4.5:** Record: No stable-list discussion showed up on this
message-id. A keyword search of the dri-devel archive did not return a
parseable earlier thread; Zimmermann's "implementing the idea" refers to
some prior discussion that was not retrieved. That missing mail is not
needed for the verdict.

## Phase 5: Call chain

**Step 5.1:** Record: Only `drm_sysfb_plane_helper_atomic_disable()` is
modified.

**Step 5.2:** Record: It is the `.atomic_disable` hook in
`DRM_SYSFB_PLANE_HELPER_FUNCS` (`drm_sysfb_helper.h`), used by
simpledrm, ofdrm, efidrm, and corebootdrm. vesadrm assigns the same
function directly. The atomic helper calls it from
`drm_atomic_helper_commit_planes()` when `drm_atomic_plane_disabling()`
is true (`drivers/gpu/drm/drm_atomic_helper.c` around line 3042).

**Step 5.3:** Record: Callees that matter are `drm_rect_init`,
`drm_fb_clip_offset`, `memset_io`, and `drm_dev_enter`/`drm_dev_exit`.
The patch adds `drm_format_info_min_pitch()` and drops the plane-state
lookup and the clip offset.

**Step 5.4:** Record: Reachable from `DRM_IOCTL_MODE_ATOMIC`, which is
`DRM_MASTER` (`drivers/gpu/drm/drm_ioctl.c`). In
`drm_atomic_plane_check()`:

```805:807:drivers/gpu/drm/drm_atomic.c
        /* if disabled, we don't care about the rest of the state: */
        if (!crtc)
                return 0;
```

The source-in-framebuffer checks at lines 843-861 run only when a CRTC
and framebuffer are both set. `drm_sysfb_plane_helper_atomic_check()`
also returns immediately when the plane is not visible, after
`drm_atomic_helper_check_plane_state()` has already returned on `!fb`. A
master can therefore commit `CRTC_ID=0`, `FB_ID=0`, and arbitrary
`SRC_*` in one atomic request, and this helper `memset_io()`s that
rectangle into the firmware scanout mapping.

Legacy `SETPLANE` with a NULL framebuffer does not pass `SRC_*` through;
it calls `drm_atomic_helper_disable_plane()`, which zeros `src_*`. That
path writes zero lines today, so the screen is left unchanged. The out-
of-bounds path is the atomic ioctl.

**Step 5.5:** Record: The same pattern is not copied in the other sysfb
files. The update path uses the plane destination clip intersected with
damage, and it runs only while the plane is visible, after the scaling
and coverage checks. The unchecked rectangle is specific to disable.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`.
`drm_sysfb_plane_helper_atomic_disable()` in this checkout is the pre-
patch code, byte for byte, at lines 373-406. The bug is present. It
dates from `177dfbdb7e67db` (April 2025), which is in this history.

**Step 6.2:** Record: Clean apply. The local function matches the
patch's removed lines, including the `sysfb->fb_format` assignment from
`27a7e8b6c5814`. No rebase needed.

**Step 6.3:** Record: `27a7e8b6c5814` fixed a NULL CRTC-state
dereference in this function and deliberately kept clearing via the
source rectangle. No later commit in this file replaces that clear. `git
log --grep` on the sysfb directory shows no other "clear entire
framebuffer" change.

## Phase 7: Subsystem

**Step 7.1:** Record: DRM firmware-framebuffer drivers
(`drivers/gpu/drm/sysfb/`). Criticality: IMPORTANT. simpledrm and efidrm
are the usual firmware scanout drivers on current EFI and simple-
framebuffer systems; vesadrm covers x86 VESA; ofdrm and corebootdrm
cover Open Firmware and coreboot. Not core mm/vfs, and not a staging
driver.

**Step 7.2:** Record: The directory is active (helper split, format
blit, and the earlier disable oops fix all landed in this history). The
buggy clear itself has been stable since the helper merge.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific, but the drivers are standard
firmware display drivers, selected by `CONFIG_DRM_SIMPLEDRM`,
`CONFIG_DRM_EFIDRM`, `CONFIG_DRM_VESADRM`, `CONFIG_DRM_OFDRM`, and
`CONFIG_DRM_COREBOOTDRM`.

**Step 8.2:** Record: Trigger is a DRM-master atomic disable with
crafted `SRC_*`. Master is the local modeset client, not an unprivileged
remote user. One concrete case is `SRC_W = 65535 << 16`, `SRC_H = 1 <<
16`, origin 0: the first `memset_io` is `65535 * cpp` bytes, which is
larger than a typical firmware framebuffer. `src_y` nonzero moves the
start by `y * pitch` before that write. Timing is not involved.

**Step 8.3:** Record: Out-of-bounds `memset_io` on the firmware mapping
(`ioremap_wc` / `memremap` of `resource_size()`, which probe checks only
against `height * stride`). Past that mapping this is a kernel oops.
Inside a larger reservation it corrupts non-visible framebuffer memory.
Severity: HIGH. The zero-source legacy disable is a separate, milder
bug: the scanout is not cleared at all. The patch fixes both.

**Step 8.4:** Record: Benefit is high (stops a master-triggered overflow
in a common display driver). Risk is low (one function, same callback,
clear length bounded by values probe already compares to the mapping).
The maintainer of the original code reviewed it.

## Phase 9: Synthesis

**Step 9.1:** For: user-controlled `src_*` are documented as raw
userspace values and are explicitly not checked on disable; the
resulting `memset_io` is not bounded by the mapped framebuffer; the
replacement uses the mode and the stride; the change is tiny; it
restores the older simpledrm full-buffer clear; the maintainer reviewed
it; the code and the helper it calls exist in this tree and the patch
matches the local function.

Against: no syzbot report, no Tested-by, no Cc: stable, and the ioctl
requires DRM master. None of those outweigh a bounds error on a modeset
path.

Unresolved: the earlier mail Zimmermann called "the idea" was not
retrieved. It does not change the code-level result.

**Step 9.2:**
1. Obviously correct and tested? PASS. The new bounds are the mode and
   the pitch the drivers already program; maintainer review is the
   testing evidence on record.
2. Fixes a real bug that affects users? PASS. Atomic disable feeds
   unchecked `src_*` into `memset_io` of the scanout mapping.
3. Important? PASS. Out-of-bounds write / oops, severity HIGH. Local DRM
   master, not an unprivileged remote trigger.
4. Small and contained? PASS. One function, +7/-7.
5. No new features or APIs? PASS. Same callback, no new uAPI.
6. Applies to this tree? PASS. v7.3.6 still has the exact pre-patch
   function.

**Step 9.3:** Record: Not a device-id, quirk, DT, build, or
documentation exception. It qualifies as a normal memory-safety fix.

**Step 9.4:** Backport it to this tree. The overflow is real, the fix is
the bounded clear these drivers already assumed at probe, and it drops
in without dependencies.

Verification:
- [Phase 1] Parsed the supplied message: author SOB, Reviewed-by and
  committer SOB from Thomas Zimmermann, Link message-id
  `20260826075613.483617-1-oushixiong1025@163.com`. No Fixes, Reported-
  by, Tested-by, or Cc: stable.
- [Phase 2] Read `drm_sysfb_plane_helper_atomic_disable()` at lines
  373-406. It builds `dst_clip` from `src_* >> 16`, offsets with
  `drm_fb_clip_offset()`, and `memset_io()`s `linepixels * cpp[0]` for
  `lines` rows.
- [Phase 2] `include/drm/drm_plane.h`: `src_x`, `src_y`, `src_w`,
  `src_h` are `uint32_t` 16.16 raw userspace coordinates.
  `drm_rect_init()` takes `int`; `>> 16` max is 65535, so the rectangle
  math itself does not wrap. The overflow is relative to the
  framebuffer, not a signed wrap.
- [Phase 3] `git blame -L 373,406`: rectangle and loop from
  `177dfbdb7e67db`. Format line from `27a7e8b6c5814`.
- [Phase 3] `git show 177dfbdb7e67db^:drivers/gpu/drm/sysfb/ofdrm.c`:
  ofdrm used the same `src_*` clear. simpledrm cleared `fb_pitch *
  vdisplay` from offset 0.
- [Phase 3] `git log -1 --format=%B 27a7e8b6c5814`: prior fix stopped a
  CRTC-state NULL deref in this function and left the `src_*` clear in
  place. KASAN trace was from `atomic_remove_fb`, not from this bounds
  bug.
- [Phase 3] Author commits in-tree: `c6f48e59ece01`, `958f35cbb8955`.
- [Phase 4] `b4 dig` not run: the commit object is not in this checkout.
  Fetched the lore thread by message-id instead. Zimmermann Reviewed-by
  on 2026-08-26, no NAK, single revision. Stable-list search not found
  for this message-id.
- [Phase 5] `DRM_IOCTL_MODE_ATOMIC` is `DRM_MASTER` in `drm_ioctl.c`.
  `drm_atomic_plane_check()` returns 0 when `!crtc` before the `src_*`
  range check. Helper `atomic_check` returns 0 when `!visible`.
- [Phase 5] Callers: `DRM_SYSFB_PLANE_HELPER_FUNCS` and vesadrm's
  `.atomic_disable`. Invoked from `drm_atomic_helper_commit_planes()` on
  `drm_atomic_plane_disabling()`.
- [Phase 5] Legacy `SETPLANE` with NULL fb calls `disable_plane()`,
  which zeros `src_*` via `__drm_atomic_helper_disable_plane()`. That
  path does not carry the ioctl's `SRC_*` into the helper.
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`. Local
  function matches the patch's deleted lines.
  `drm_format_info_min_pitch()` is defined in
  `drivers/gpu/drm/drm_fourcc.c` and already called from simpledrm/ofdrm
  probe.
- [Phase 6] simpledrm probe computes `size = height * stride` and
  rejects `size > resource_size(mem)` before `ioremap_wc`/`memremap`.
  The new loop writes at most `fb_pitch * vdisplay` bytes from the base
  of that mapping.
- [Phase 8] Failure mode verified from the clear loop plus the skipped
  atomic check: OOB `memset_io` on the firmware mapping, severity HIGH,
  DRM-master trigger. No separate crash report was found.
- UNVERIFIED: The prior discussion Zimmermann called "the idea" was not
  retrieved. No claim in the verdict depends on it.

**YES**

 drivers/gpu/drm/sysfb/drm_sysfb_modeset.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/sysfb/drm_sysfb_modeset.c b/drivers/gpu/drm/sysfb/drm_sysfb_modeset.c
index d2de29caf89eb..5f47e37d27e43 100644
--- a/drivers/gpu/drm/sysfb/drm_sysfb_modeset.c
+++ b/drivers/gpu/drm/sysfb/drm_sysfb_modeset.c
@@ -376,28 +376,28 @@ void drm_sysfb_plane_helper_atomic_disable(struct drm_plane *plane,
 	struct drm_device *dev = plane->dev;
 	struct drm_sysfb_device *sysfb = to_drm_sysfb_device(dev);
 	struct iosys_map dst = sysfb->fb_addr;
-	struct drm_plane_state *plane_state = drm_atomic_get_new_plane_state(state, plane);
 	void __iomem *dst_vmap = dst.vaddr_iomem; /* TODO: Use mapping abstraction */
 	unsigned int dst_pitch = sysfb->fb_pitch;
 	const struct drm_format_info *dst_format = sysfb->fb_format;
 	struct drm_rect dst_clip;
-	unsigned long lines, linepixels, i;
+	unsigned long lines, linepixels, dst_size, i;
 	int idx;
 
-	drm_rect_init(&dst_clip,
-		      plane_state->src_x >> 16, plane_state->src_y >> 16,
-		      plane_state->src_w >> 16, plane_state->src_h >> 16);
+	drm_rect_init(&dst_clip, 0, 0,
+		      sysfb->fb_mode.hdisplay, sysfb->fb_mode.vdisplay);
 
 	lines = drm_rect_height(&dst_clip);
 	linepixels = drm_rect_width(&dst_clip);
+	dst_size = min_t(unsigned long,
+			 drm_format_info_min_pitch(dst_format, 0, linepixels),
+			 dst_pitch);
 
 	if (!drm_dev_enter(dev, &idx))
 		return;
 
 	/* Clear buffer to black if disabled */
-	dst_vmap += drm_fb_clip_offset(dst_pitch, dst_format, &dst_clip);
 	for (i = 0; i < lines; ++i) {
-		memset_io(dst_vmap, 0, linepixels * dst_format->cpp[0]);
+		memset_io(dst_vmap, 0, dst_size);
 		dst_vmap += dst_pitch;
 	}
 
-- 
2.53.0

