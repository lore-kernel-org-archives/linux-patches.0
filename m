Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873720;
	b=Hxq7sL/qGedFhQXEvVmcl7y1TIpRyNco90pjO8THRG/tiXiV4fDNZ+z7WHuECQgJ8CtL
	 oq8u7ozIJWHDw+faeX/reuGHsQe2ztvHImuH3mHmuYUQQrsSidfq+K/AuElAz6DdeFX+e
	 dhIHTM1Kp64idSFgI6zZNo1MwC4V3PZ1pGRL1DDpoGVI5pbJlTNmyX2S8FzFbGCA3pw4i
	 VNgres9NcmJK0Ct8+7BqC2o7O+NClAa9DPgd2ywvUK9MM3/NIj9noWduZC+zVO3XQZv/r
	 FAjSa4uW6ExffcO9uQOl7IKoZjoOVOcO72hIaGVoVPjU9YVmDu8ietseRZTxSFb5jNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=l4OeVFsUWV7wT0rJyCS1ZYEfHLACbg1dns2IzsEku2w=;
	b=J0XEO0h0Ocn3PhftH0rw1FjzHAS+DL70FBzofOFzXX6rqrMvpwfVZickgT6Cm54Tk7X9
	 /z8JYFL8qbWuuhnJWpcKWNyVb68fpGylW9szYlcO2HJD+E4Itww7azq58j1ZLquM8KbGW
	 IW1zQkjUFvt9voWoMy/fuymdrFNfmlHLNA3DchYuLTtExjVsyPFbGwsALEzrPQJrTadiU
	 qUUk5ftAAdecQ+ra7vI8nMcMPzD1F7y3hm6VRMxbjUIefKzKuRahPOQevE73XgbPyzHhp
	 VgGMl3YtNWy56EDCK5rPUyF+4t2PX7FvgpY+RmyeTbjanKvgQ0HSCEecKpbEVt8vjEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emgSs0n+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D33C60AC56A;
	Mon, 21 Dec 2026 17:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emgSs0n+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC831F000E7;
	Mon, 21 Dec 2026 17:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873720;
	bh=l4OeVFsUWV7wT0rJyCS1ZYEfHLACbg1dns2IzsEku2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=emgSs0n+/TFniRnv5xBtiYL35WcPtFDApa8HWRQkZVMwzKpl75Fm27OLAeIb1SXjB
	 9vRbdvsb0d/c53VDDhPwlPwP9hV6sBBGz4DKOfIGchsuvS+eZcsRXI9IhIajbb4j0X
	 Rw7wpOEdi7xDfbcvHXa0gMKbSN1vGQMA5pyFzjk20t3fIovwHtIM1xTP+xxXcCXdPT
	 JNT+Gxe0+RCkVrj+fo0724qZUIKxEu52MNnmwQzg2GosmBP10w2+JD34XvuMWDVBRT
	 OE980iAnhNLjHEVM2PvEhVOSgOUBWfJW4P6swMXmVXFFOsrRxkHvjjhWcxb737JzWh
	 Hxu/BrRmcKCmw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	p.zabel@pengutronix.de,
	airlied@gmail.com,
	daniel@ffwll.ch,
	matthias.bgg@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/mediatek: ovl: Report coverage blending on older SoCs
Date: Mon, 21 Dec 2026 11:53:19 -0500
Message-ID: <20261221171316.1184659-284-sashal@kernel.org>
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

From: Ryan Brue <ryanbrue.dev@gmail.com>

[ Upstream commit 7f98ed92a6938cc40e20fae551ab8c2fa7db40cc ]

Since commit 860e748bddcc ("drm: ensure blend mode supported if pixel
format with alpha exposed"), every OVL plane on MT2701, MT8167, MT8173
and MT8183 warns at boot:

  [drm] [PLANE:37:plane-0] pixel format with alpha exposed but blend
  mode not setup. Please fix.

These OVLs expose ARGB formats but don't have blend_modes in their driver
data, so no "pixel blend mode" property is created. They can't blend
premultiplied pixels: mtk_ovl_fmt_convert() always selects the
non-premultiplied color formats for them, which is the DRM "Coverage"
equation. Since commit 9813e158d13d ("drm/drm_blend: allow blend mode
property without PREMULTI") a coverage-only property is allowed, so
advertise it and drop the comment saying it couldn't be created.

The plane state then defaults to Coverage (1) instead of Pre-multiplied
(0), and mtk_ovl_layer_config() enables alpha blending for any non-zero
blend mode. On these SoCs that would set OVL_CON_AEN for XRGB formats
too, which they can't ignore the pixel alpha of, the breakage fixed by
commit 995d4d558eea ("drm/mediatek: ovl: Fix XRGB format breakage for
blend_modes unsupported SoCs"). Only look at the blend mode on SoCs that
support premultiplied blending, as mtk_ovl_fmt_convert() does, so these
SoCs keep enabling alpha blending for formats with alpha only.

Tested on MT8173 (Amazon Fire HD 10 2017). The warning is gone, every
plane reports a "pixel blend mode" of Coverage, and the OVL0 layer
registers are unchanged.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261123-rbrue-suez-mtk-ovl-coverage-v2-1-4149e2ed5fee@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This checkout is 7.3.6 (`v7.3.6-9106-gd1461b6bd0c5b`, Makefile `7.3.6`).
The OVL warning is already in that release, and the fix applies to the
driver as it exists here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: `[drm/mediatek: ovl]` `[Report]` `coverage
blending on older SoCs`. The verb is “report”; the body is a driver-
contract fix for a boot warning.

**Step 1.2.** Record:
- No `Fixes:` tag (expected for this review).
- No `Reported-by:` and no syzbot.
- `Reviewed-by: CK Hu <ck.hu@mediatek.com>`
- `Link:` patchwork / msgid `20261123-rbrue-suez-mtk-ovl-
  coverage-v2-1-4149e2ed5fee@gmail.com`
- `Signed-off-by: Ryan Brue`, `Signed-off-by: Chun-Kuang Hu
  <chunkuang.hu@kernel.org>` (MediaTek DRM maintainer)
- Upstream commit `7f98ed92a693` (2026-12-03). Pipeline `Signed-off-by`
  ignored.

**Step 1.3.** Record: Since `860e748bddcc`, every OVL plane on MT2701,
MT8167, MT8173, and MT8183 logs at boot:

`[drm] [PLANE:37:plane-0] pixel format with alpha exposed but blend mode
not setup. Please fix.`

Those OVLs expose ARGB but leave `blend_modes` unset, so no “pixel blend
mode” property is created. `mtk_ovl_fmt_convert()` always picks non-
premultiplied formats, which is DRM Coverage. `9813e158d13d` allows a
coverage-only property. Advertising it changes the plane default from
Pre-multiplied (0) to Coverage (1). `mtk_ovl_layer_config()` treats any
non-zero blend mode as “enable alpha”, which would set `OVL_CON_AEN` on
XRGB and reintroduce the breakage fixed by `995d4d558eea`. The patch
advertises Coverage and only consults the blend mode on SoCs that
support premultiplied blending. Tested on MT8173 (Amazon Fire HD 10
2017): warning gone, property is Coverage, OVL0 registers unchanged.

**Step 1.4.** Record: This is a bug fix written as “report”. It
satisfies a DRM core requirement already in this tree and guards the
XRGB path so the new default does not change hardware programming.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/gpu/drm/mediatek/mtk_disp_ovl.c`, +11/−9.
Functions: comment in `mtk_ovl_fmt_convert()`, condition in
`mtk_ovl_layer_config()`, and `blend_modes` on `mt2701`, `mt8167`,
`mt8173`, `mt8183`, and `mt8183_ovl_2l` driver data. Single-file
surgical change.

**Step 2.2.** Record:
- Comment hunk: documents that non-premultiplied SoCs advertise Coverage
  only. No behavior change.
- `mtk_ovl_layer_config()`: `OVL_CON_AEN` is set when `(blend_mode &&
  premultiplied support) || format has alpha`. On coverage-only SoCs
  this is `has_alpha` only.
- Driver data: those five structs gain `.blend_modes =
  BIT(DRM_MODE_BLEND_COVERAGE)`. MT8192/MT8195 already advertise
  Premulti + Coverage + None and are left alone.

**Step 2.3.** Record: Logic/correctness fix plus hardware capability
advertisement. `DRM_MODE_BLEND_PREMULTI` is 0, `COVERAGE` is 1,
`PIXEL_NONE` is 2. With no property, atomic state stays 0, so the old
`if (blend_mode || has_alpha)` enabled alpha only for alpha formats.
Creating a coverage-only property makes the default 1
(`drm_plane_create_blend_mode_property()` /
`__drm_atomic_helper_plane_state_init()`). Without the extra `PREMULTI`
check, XRGB would get `OVL_CON_AEN`. These SoCs cannot ignore pixel
alpha (`995d4d558eea`). `mtk_ovl_fmt_convert()` already ignores
`pixel_blend_mode` unless `PREMULTI` is in `blend_modes`, so color-
format selection stays on the coverage encodings. The unchanged
`ignore_pixel_alpha` test (`blend_mode == PIXEL_NONE || !has_alpha`)
still keys off `!has_alpha` when the mode is Coverage.

**Step 2.4.** Record: Obviously correct for both classes of SoC. On
MT8192/MT8195, `blend_modes` includes `PREMULTI`, so the new condition
is the old `blend_mode || has_alpha`. On the older SoCs, `AEN` follows
`has_alpha`, which is what the zero default already did. Regression risk
is low: one file, no locking, no new API, and the author checked that
OVL0 registers do not change. v1 omitted this guard; v2 added it before
merge.

## Phase 3: Git history

**Step 3.1.** Record: `git blame v7.3.6 --
drivers/gpu/drm/mediatek/mtk_disp_ovl.c` puts the `AEN` condition in
`995d4d558eea` (Jason-JH.Lin, 2024-10-09). Older driver-data structs
date from 2017–2021 (MT2701/MT8173/MT8183) and `e1c3bc324407e` (MT8167,
2026-02-23). `blend_modes` for MT8192/MT8195 came from `333ab43616ff4`
(2024-10-09). The missing entries are long-standing; the warning is new
in 7.3.

**Step 3.2.** Record: No `Fixes:` tag. The commits named in the body are
all in `v7.3` and in `v7.3.6`:
- `860e748bddcc` warns when an alpha format is exposed without a blend-
  mode property. Message: drivers that hit it must be fixed. In `v7.3`,
  not in the fix’s release.
- `9813e158d13d` allows a blend-mode property without `PREMULTI`. In
  `v7.3`.
- `995d4d558eea` stops forcing `OVL_CON_AEN` on XRGB for SoCs that
  cannot ignore pixel alpha. In `v7.3`. It has its own `Fixes:` tag.

Upstream fix `7f98ed92a693` is `v7.4-rc6~18^2^2` (`v7.4-rc1-15`). It is
not an ancestor of `v7.3` or `v7.4-rc1`.

**Step 3.3.** Record: Recent history on this file is the blend-mode
series (`1f66fe62cc092`, `a3f7f7ef4bfef`, `995d4d558eea`,
`333ab43616ff4`, `e6411bf2aea87`) plus the MT8167 entry. `git diff
v7.3.6 3f3583e18b34c^ -- drivers/gpu/drm/mediatek/mtk_disp_ovl.c` is
empty, so this tree’s pre-fix file matches 7.3.6. Standalone patch, not
“patch X/Y”.

**Step 3.4.** Record: Ryan Brue has this one Mediatek commit in the
tree. CK Hu reviewed it. Chun-Kuang Hu, listed in `MAINTAINERS` for
`drivers/gpu/drm/mediatek/`, applied it to `mediatek-drm-fixes`.

**Step 3.5.** Record: Depends on `blend_modes` in driver data,
`mtk_plane_init()` creating the property, and coverage-only properties
being legal. All three are in `v7.3.6` (`333ab43616ff4`,
`e6411bf2aea87`, `9813e158d13d`). No later helper is required. Applies
on its own.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` found a single patch, two revisions.
- v1 (2026-11-20): https://patch.msgid.link/20261120-rbrue-suez-mtk-ovl-
  coverage-v1-1-35040085fc37@gmail.com
- v2 (2026-11-23): https://patch.msgid.link/20261123-rbrue-suez-mtk-ovl-
  coverage-v2-1-4149e2ed5fee@gmail.com

v1 only added `blend_modes`. Review flagged that Coverage (1) would make
`mtk_ovl_layer_config()` set `OVL_CON_AEN` on XRGB. v2 added the
`PREMULTI` guard. That is the version that was applied. CK Hu replied
`Reviewed-by`. Chun-Kuang Hu: “Applied to mediatek-drm-fixes”. No NAK.
The v2 changelog notes the warning has existed since 7.3. No reviewer
added `Cc: stable`.

**Step 4.2.** Record: To/Cc included Chun-Kuang Hu, Philipp Zabel, David
Airlie, Simona Vetter, Matthias Brugger, AngeloGioacchino Del Regno,
dri-devel, linux-mediatek, linux-arm-kernel. The subsystem maintainers
were on the patch.

**Step 4.3.** Record: No separate bugzilla or syzbot report. The failure
is the DRM core warning, reproduced by the author on MT8173 at boot.

**Step 4.4.** Record: Not a multi-patch series. v2 is self-contained.

**Step 4.5.** Record: lore.kernel.org stable search returned HTTP 403
via both WebFetch and curl. No stable discussion was retrieved.
UNVERIFIED whether anyone later asked stable to drop it.

## Phase 5: Code semantics

**Step 5.1.** Record: `mtk_ovl_fmt_convert()`, `mtk_ovl_layer_config()`,
and the five `mtk_disp_ovl_data` tables.

**Step 5.2.** Record:
- `mtk_ovl_layer_config` is `mtk_ddp_comp_funcs.layer_config` for OVL
  (`mtk_ddp_comp.c`). Callers: `mtk_crtc_ddp_hw_init()` during CRTC
  hardware init, and `mtk_crtc_ddp_config()` from
  `mtk_crtc_update_config()`, which runs from plane disable, async
  update, atomic disable, and atomic flush. Also from the DDP IRQ path.
- The warning is `validate_blend_mode_for_alpha_formats()` in
  `drm_mode_config_validate()`, called from `drm_dev_register()` when
  the driver has no legacy `.load`. One `drm_warn` per plane that
  exposes an alpha format and has no blend-mode property.
- `mtk_ovl_get_blend_modes()` feeds `mtk_plane_init()` from
  `mtk_crtc_init_comp_planes()`.

**Step 5.3.** Record: `mtk_ovl_fmt_convert()` chooses
`OVL_CON_CLRFMT_*`. `mtk_ovl_layer_config()` writes overlay control,
including `OVL_CON_AEN` and `OVL_CONST_BLEND`. Property creation is
`drm_plane_create_blend_mode_property()`.

**Step 5.4.** Record: Reachable on every boot that registers a Mediatek
DRM device with these OVLs, and on every plane update after that.
Userspace DRM clients see the new property. The warning itself is not a
syscall trigger; it fires at device registration. `mt8173_formats[]`
includes `DRM_FORMAT_ARGB8888`, `BGRA8888`, and `ABGR8888`.
`DRM_FORMAT_ARGB8888` has `has_alpha = true` in `drm_fourcc.c`, so the
warning matches those tables.

**Step 5.5.** Record: MT8192 and MT8195 already publish a full blend-
mode mask. The same gap was only on the five older tables. No sibling
driver in this patch.

## Phase 6: This tree

**Step 6.1.** Record: The buggy code is in this tree. `v7.3` and
`v7.3.6` contain `860e748bddcc` and the OVL driver with alpha formats
and empty `blend_modes` on MT2701, MT8167, MT8173, and both MT8183
entries. The warning has been present since v7.3, not introduced after
this series branched. Upstream fix is not in v7.3.

**Step 6.2.** Record: Clean apply. The file at the parent of the
candidate matches `v7.3.6` byte for byte on this path. Context (structs,
`blend_modes` field, `AEN` condition) is the same code the patch was
written against.

**Step 6.3.** Record: No earlier fix for this warning in `v7.3.6`.
`995d4d558eea` is a different bug (XRGB `AEN` on SoCs with no blend-mode
mask) and is already present. This patch keeps that behavior while
adding the property.

## Phase 7: Subsystem

**Step 7.1.** Record: DRM Mediatek display overlay. Criticality:
IMPORTANT for those SoCs, peripheral for everyone else. MT8173 and
MT8183 are shipping tablet and Chromebook parts; the author reproduced
it on a Fire HD 10.

**Step 7.2.** Record: The OVL file is actively maintained (blend modes,
AFBC, rotation, MT8167 through 2026). The bug is a 7.3 core change
hitting older, stable driver data.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific. Every device using these OVL
blocks with `CONFIG_DRM_MEDIATEK`: MT2701, MT8167, MT8173, MT8183.
MT8192/MT8195 already advertise blend modes and are unchanged.

**Step 8.2.** Record: The warning happens on every DRM device register,
once per affected plane. Not a race and not limited to an error path.
Any DRM client can read the property afterward. Unprivileged users do
not have a special trigger; the log line is unconditional at startup.

**Step 8.3.** Record: Failure mode is a `drm_warn` at every boot, plus
planes that expose alpha formats without telling userspace the equation.
Core commit `860e748bddcc` says that missing property is what made
userspace assume Pre-multiplied, and that assumption is now wrong. These
SoCs blend Coverage. Severity: MEDIUM for the log line, and real for
compositing clients that still assume premultiplied alpha. Not an oops,
hang, or memory-safety bug. Leaving it unfixed keeps the registers as
they are; the user-visible defects are the warning and the missing
property.

**Step 8.4.** Record: Benefit is high for affected boards (guaranteed
boot warning removed, blend mode reported as the hardware actually
behaves) and low globally. Risk is low: 20 lines, maintainer-applied,
hardware-tested, and the v2 condition preserves `OVL_CON_AEN` and format
selection. Benefit outweighs risk on this tree because the warning
commit is already in 7.3 and explicitly requires this driver fix.

## Phase 9: Synthesis

**Step 9.1.** For: regression from `860e748bddcc`, which is in v7.3;
coverage-only properties are legal here; fix is small, tested on MT8173,
reviewed by CK Hu, and applied by the maintainer to the fixes tree; v2
blocks the XRGB `AEN` regression; premultiplied SoCs keep the old
condition; file matches 7.3.6 so it applies cleanly.

Against: not a crash, leak, or security bug; kernel register programming
is intentionally unchanged; it exposes one existing DRM enum value that
userspace can see.

Unresolved: stable-list discussion (lore returned 403).

**Step 9.2.**
1. Obviously correct and tested? PASS. v2 logic matches `fmt_convert`
   and the XRGB fix; tested on MT8173 with unchanged OVL registers;
   maintainer applied it.
2. Fixes a real bug that affects users? PASS. Every boot warns on these
   planes, and userspace cannot see that the blend equation is Coverage.
3. Important? PASS as an “oh, that’s not good” driver regression in this
   release, with a wrong userspace blend contract. Severity is below a
   panic.
4. Small and contained? PASS. +11/−9, one file.
5. No new features or APIs? PASS. Fills in driver data so an existing
   property is created. No new ioctl or format.
6. Applies to this tree? PASS. Prerequisites are in v7.3.6 and the pre-
   fix file matches.

**Step 9.3.** Record: Not a device-ID, quirk-table, DT, build, or docs
exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport it to this 7.3.6 tree. The core warning that
demands the fix is already here, the older OVL blocks still omit
`blend_modes`, and the patch reports Coverage without bringing back the
XRGB alpha breakage.

Verification:
- [Phase 1] Parsed the commit body: boot `drm_warn` on
  MT2701/MT8167/MT8173/MT8183; Coverage vs Pre-multiplied default; XRGB
  `OVL_CON_AEN` interaction with `995d4d558eea`; tested on MT8173.
- [Phase 1] Tags: `Reviewed-by: CK Hu`, maintainer `Signed-off-by: Chun-
  Kuang Hu`, Link to the v2 msgid. No `Fixes:` / `Reported-by`.
- [Phase 2] Diff is `mtk_disp_ovl.c` +11/−9: comment, `AEN` predicate,
  five `.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE)` lines.
- [Phase 2] `include/drm/drm_blend.h`: `PREMULTI` 0, `COVERAGE` 1,
  `PIXEL_NONE` 2. `drm_blend.c` defaults to Coverage when Premulti is
  absent. `drm_atomic_state_helper.c` copies that default into
  `pixel_blend_mode`.
- [Phase 2] `mt8173_formats[]` includes ARGB/BGRA/ABGR. `drm_fourcc.c`:
  `DRM_FORMAT_ARGB8888` has `has_alpha = true`.
- [Phase 3] `git describe HEAD`: `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `7.3.6`.
- [Phase 3] `860e748bddcc`, `9813e158d13d`, and `995d4d558eea` are
  ancestors of `v7.3` and `v7.3.6`. `7f98ed92a693` is not
  (`v7.4-rc6~18^2^2`).
- [Phase 3] `git blame v7.3.6` on the `AEN` condition is `995d4d558eea`.
  Older SoC tables have no `blend_modes` in v7.3.6.
- [Phase 3] `git diff v7.3.6 3f3583e18b34c^ --
  drivers/gpu/drm/mediatek/mtk_disp_ovl.c` is empty.
- [Phase 3] `git log --author='Ryan Brue' -- drivers/gpu/drm/mediatek/`:
  only this commit.
- [Phase 4] `b4 dig -c 7f98ed92a693 -a`: v1 then v2; applied version is
  v2.
- [Phase 4] `b4 dig -w`: maintainers and dri-devel/linux-mediatek were
  addressed.
- [Phase 4] v2 mbox: CK Hu `Reviewed-by`; Chun-Kuang Hu applied it to
  `mediatek-drm-fixes`. v1 mbox: review that v1 would set `OVL_CON_AEN`
  on XRGB; v2 adds the guard.
- [Phase 5] `drm_dev_register()` calls `drm_mode_config_validate()` →
  `validate_blend_mode_for_alpha_formats()` (`drm_warn`, then `break`).
- [Phase 5] `mtk_ovl_layer_config` is the OVL `layer_config` op, used
  from `mtk_crtc_ddp_hw_init` and `mtk_crtc_ddp_config` (atomic flush,
  disable, async update, IRQ).
- [Phase 6] Bug present in v7.3.6; fix not in v7.3; clean context match.
- [Phase 7] `MAINTAINERS`: Chun-Kuang Hu and Philipp Zabel for
  `drivers/gpu/drm/mediatek/`.
- [Phase 8] Failure mode: boot `drm_warn` on every affected plane, and
  no blend-mode property for Coverage hardware. Not an oops.
- UNVERIFIED: stable-list archive (lore HTTP 403). No evidence in the
  patch thread of a NAK or a stable objection.

**YES**

 drivers/gpu/drm/mediatek/mtk_disp_ovl.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
index 97a899e4bd99c..cc5e2367bb8e1 100644
--- a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
+++ b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
@@ -412,12 +412,8 @@ static unsigned int mtk_ovl_fmt_convert(struct mtk_disp_ovl *ovl,
 	 * and supports premultiplied color formats, such as OVL_CON_CLRFMT_PARGB8888.
 	 *
 	 * Check blend_modes in the driver data to see if premultiplied mode is supported.
-	 * If not, use coverage mode instead to set it to the supported color formats.
-	 *
-	 * Current DRM assumption is that alpha is default premultiplied, so the bitmask of
-	 * blend_modes must include BIT(DRM_MODE_BLEND_PREMULTI). Otherwise, mtk_plane_init()
-	 * will get an error return from drm_plane_create_blend_mode_property() and
-	 * state->base.pixel_blend_mode should not be used.
+	 * If not, the hardware only blends in coverage mode, which is the only mode
+	 * those platforms advertise.
 	 */
 	if (ovl->data->blend_modes & BIT(DRM_MODE_BLEND_PREMULTI))
 		blend_mode = state->base.pixel_blend_mode;
@@ -516,10 +512,11 @@ void mtk_ovl_layer_config(struct device *dev, unsigned int idx,
 		con |= state->base.alpha & OVL_CON_ALPHA;
 
 		/*
-		 * For blend_modes supported SoCs, always enable alpha blending.
-		 * For blend_modes unsupported SoCs, enable alpha blending when has_alpha is set.
+		 * For SoCs supporting premultiplied blending, always enable alpha blending.
+		 * For coverage-only SoCs, enable alpha blending when has_alpha is set.
 		 */
-		if (blend_mode || state->base.fb->format->has_alpha)
+		if ((blend_mode && (ovl->data->blend_modes & BIT(DRM_MODE_BLEND_PREMULTI))) ||
+		    state->base.fb->format->has_alpha)
 			con |= OVL_CON_AEN;
 
 		/*
@@ -667,6 +664,7 @@ static const struct mtk_disp_ovl_data mt2701_ovl_driver_data = {
 	.gmc_bits = 8,
 	.layer_nr = 4,
 	.fmt_rgb565_is_0 = false,
+	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
 	.formats = mt8173_formats,
 	.num_formats = ARRAY_SIZE(mt8173_formats),
 };
@@ -677,6 +675,7 @@ static const struct mtk_disp_ovl_data mt8167_ovl_driver_data = {
 	.layer_nr = 4,
 	.fmt_rgb565_is_0 = true,
 	.smi_id_en = true,
+	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
 	.formats = mt8173_formats,
 	.num_formats = ARRAY_SIZE(mt8173_formats),
 };
@@ -686,6 +685,7 @@ static const struct mtk_disp_ovl_data mt8173_ovl_driver_data = {
 	.gmc_bits = 8,
 	.layer_nr = 4,
 	.fmt_rgb565_is_0 = true,
+	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
 	.formats = mt8173_formats,
 	.num_formats = ARRAY_SIZE(mt8173_formats),
 };
@@ -695,6 +695,7 @@ static const struct mtk_disp_ovl_data mt8183_ovl_driver_data = {
 	.gmc_bits = 10,
 	.layer_nr = 4,
 	.fmt_rgb565_is_0 = true,
+	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
 	.formats = mt8173_formats,
 	.num_formats = ARRAY_SIZE(mt8173_formats),
 };
@@ -704,6 +705,7 @@ static const struct mtk_disp_ovl_data mt8183_ovl_2l_driver_data = {
 	.gmc_bits = 10,
 	.layer_nr = 2,
 	.fmt_rgb565_is_0 = true,
+	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
 	.formats = mt8173_formats,
 	.num_formats = ARRAY_SIZE(mt8173_formats),
 };
-- 
2.53.0

