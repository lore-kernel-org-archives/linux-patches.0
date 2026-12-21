Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874138;
	b=sk1ZmP392DrLkKrsgCtPncWkL9+5w2icZMAhTyYo3EiH01AbXo5k4bDI3290tn7UaW+Q
	 airsJvYUTGm40IiCGrxZjwVUlr0mAvG/k22UtmFAj8mESQKet3mlwUksE5IZqhU4XUKVz
	 xHHLujtjEm9GjmgAKwfdN/w654Zslpy7EhYFAyB3Byn/5J5T8U+zH1/etqO5UZqSXkUzn
	 fKEFF8Qq6oe/OF/IHjBVHm/VGtYgUVsyUUVznNU77HtoUIxD53H0k00HNeMpG+2+46C/Q
	 2rtItP0DUfSatkbrJZ4jrRWdRXbkHJFGGvik7GCgURLYxHzGeyhQh0rzRjLaPdKOVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=YWucGjdL2e1Jw5jBP1LZ2dZcGgUC+ehQsqtVwbv/CCg=;
	b=TF7uvSmoEsjYsBY24TPt+fcXjdnf8iPIgpcY8oQi+UwTHuYqsXEwUkYKH9J+SRw8hlix
	 jth9BlAZDM5a2v+ylnscmjQkj8bIUZXy8FgLT4vOF1Ezi1ttvd0gj5W1kRY4InP/ofto0
	 P8Jj4z8wrkjWAuf8PP2mF1WwDR7FITS8kf8US3c0htmM2cmk9UBn4oUVc8DfPu4V2dWWD
	 ZSYW4Bm4u8nl5R3WU+tldLLhGQ1HDlj3p+sCwjzMAZfDtQSlvcw/09cBRxv+j1q6Sryf4
	 J5X69w8fqKadlpOIv/xrlo5kPwTWBc1d2TgTdu7zpJDTg6Gi5f78Ad2xQQXwsuwKJJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAHoUMDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211FD60777A2;
	Mon, 21 Dec 2026 17:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAHoUMDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E685C1F000DB;
	Mon, 21 Dec 2026 17:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874137;
	bh=YWucGjdL2e1Jw5jBP1LZ2dZcGgUC+ehQsqtVwbv/CCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JAHoUMDAal4o3kM0pqn3J+wSWGasmaS8kYYOnscMWy5hr/idWmTssiQm/elMDRiAf
	 nOVhPbgDJ7+yjCk8CykWAYtnA5Zdg/q2iiAuPUKPtTrvr2q7kw4LTCxNEOED9wl5p6
	 7UI5Du9gN/t3TgjDfkZ0+jotSK64tIjsIE6psOHGvPqihWs/VildGgjdICz7LzFa7g
	 d7eBujG4dagkM6meI/BeSVMDPWU22YInxpxZA6LOPkPw2DfOU1/naMx8IIAb2xJv5A
	 S6KYrp/fzDQ6wVqqTboWHX3AKPqpV4tgejLahv37Dff8ZIOC7Pzk5+Nw7WRntnmYxl
	 hIiWsidVUdW8A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ilya Bakoulin <Ilya.Bakoulin@amd.com>,
	Alvin Lee <alvin.lee2@amd.com>,
	Ray Wu <ray.wu@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	harry.wentland@amd.com,
	sunpeng.li@amd.com,
	Rodrigo.Siqueira@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix missing APG regs for DCN60 HDMI
Date: Mon, 21 Dec 2026 11:56:53 -0500
Message-ID: <20261221171316.1184659-498-sashal@kernel.org>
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

From: Ilya Bakoulin <Ilya.Bakoulin@amd.com>

[ Upstream commit 1bb5d7034166c5324ba8f045f6dc110d6c727583 ]

[Why & How]
Add missing APG instance for HDMI stream encoder.

Reviewed-by: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Ilya Bakoulin <Ilya.Bakoulin@amd.com>
Signed-off-by: Ray Wu <ray.wu@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `1bb5d7034166c` to the checked-out `v7.3.6` tree.** Its DCN60
HDMI Fixed Rate Link (FRL) encoder requests audio packet generator (APG)
instance 4, but the driver allocates register descriptors only for
instances 0–3. HDMI audio setup then reads past the table to obtain
register addresses. The patch adds and initializes the missing
descriptor. Both hunks apply cleanly, and the patched source file
compiled against this checkout. [Local table](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c:289)
· [HDMI instance selection](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c:1455)
· [APG register access](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dcn31/dcn31_apg.c:88)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amd/display`, action `Fix`. The subject
  identifies missing APG registers for DCN60 HDMI.
- **1.2 Record:** The five trailers, in commit order, are `Reviewed-by:
  Alvin Lee <alvin.lee2@amd.com>`, `Signed-off-by: Ilya Bakoulin
  <Ilya.Bakoulin@amd.com>`, `Signed-off-by: Ray Wu <ray.wu@amd.com>`,
  `Tested-by: Dan Wheeler <daniel.wheeler@amd.com>`, and `Signed-off-by:
  Alex Deucher <alexander.deucher@amd.com>`. There is no `Fixes`,
  `Reported-by`, `Acked-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The body identifies a missing HDMI encoder APG
  instance. It gives no affected kernel version, observed audio symptom,
  crash trace, or reproducer.
- **1.4 Record:** This is an explicit bug fix. The detail established by
  the code is that the missing instance leads to an out-of-bounds
  descriptor read.

### Phase 2 — Diff

- **2.1 Record:** One file,
  `drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c`, with
  **3 insertions and 2 deletions**. The two hunks change a static array
  declaration and `dcn60_apg_create()`.
- **2.2 Record:** The first hunk grows `apg_regs` from four entries to
  five. The second initializes index 4 alongside indices 0–3 before
  passing `&apg_regs[inst]` to `apg31_construct()`. Both changes concern
  normal resource initialization.
- **2.3 Record:** The constructor stores the pointer. For instance 4,
  forming that one-past-the-end pointer is legal. The invalid access
  occurs later, when an audio callback reads a register offset through
  it. The patch supplies both the storage and the values that those
  callbacks require. [Constructor](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/dcn31/dcn31_apg.c:105) · [HDMI
  audio setup](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/hpo/
  dcn60/dcn60_hpo_frl_stream_encoder.c:291)
- **2.4 Record:** Regression risk is low. The existing initialization
  macro fills all four fields of the descriptor, and the local DCN60
  hardware header defines each APG4 offset and base index. The change is
  confined to private driver data. [Initializer](/home/sasha/linux-cve/d
  rivers/gpu/drm/amd/display/dc/resource/dcn32/dcn32_resource.h:259) ·
  [APG4 register definitions](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/include/asic_reg/dcn/dcn_6_0_0_offset.h:13614)

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes both the four-entry table and
  the HDMI assignment `apg_inst = 4` to `7f7d7ea1fa515`,
  *drm/amd/display: Add new sources for DCN6*. Ancestry checks place its
  first mainline release in **v7.3**. It is an ancestor of `v7.3-rc1`
  and local `HEAD`, and is absent from `v7.2`.
- **3.2 Record:** There is no `Fixes` target to follow. Inspecting the
  introducing commit and its surviving lines independently established
  the origin.
- **3.3 Record:** The local file history has four commits. Subsequent
  changes cover FFE defaults, color management, and allocation helpers.
  Upstream `41eca7350d8a2`, *Fix audio test errors*, changes DisplayPort
  encoder shift and mask tables. It supplies no dependency for APG4.
- **3.4 Record:** Ilya Bakoulin is a recurring AMD display contributor.
  His path-limited history includes DP link-training and display power-
  management fixes. The local `MAINTAINERS` lists Harry Wentland and Leo
  Li for AMD Display Core and final signer Alex Deucher for AMDGPU.
  [Display Core maintainers](/home/sasha/linux-cve/MAINTAINERS:1112) ·
  [AMDGPU maintainers](/home/sasha/linux-cve/MAINTAINERS:22684)
- **3.5 Record:** The candidate references no prerequisite. The local
  initializer, constructor, register definitions, and HDMI caller are
  all present. The isolated object build confirmed that the patch stands
  alone here.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig`, `-a`, and `-w` returned archive errors. The
  AMD-GFX archive mirror yielded Ray Wu’s September 2 submission,
  **patch 19/40**. Its Git patch ID matches the candidate exactly. The
  exact-subject search found one revision, and the thread showed no
  patch-specific objection or stable nomination. [Original submission
  and thread](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260902050411.3473916-20-ray.wu@amd.com/)
- **4.2 Record:** The original message went to `amd-gfx`, with both
  Display Core maintainers, reviewer Alvin Lee, and tester Dan Wheeler
  copied. Wheeler reported testing the series on two APUs and two
  discrete GPUs, including audio/video playback. His report does not
  identify a direct DCN60 FRL audio test. [Original
  recipients](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260902050411.3473916-20-ray.wu@amd.com/) · [Test
  report](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg151054.html)
- **4.3 Record:** The commit and submission link no bug report. The
  archive search established neither a field failure nor an affected-
  user count.
- **4.4 Record:** The submission was part of a 40-patch display series.
  A later, separate patch assigns DisplayPort HPO to APG instances 5–8.
  Its diff starts with the five-entry table produced by this HDMI fix.
  It is downstream of this correction, with no prerequisite role here.
  [Series cover letter](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150486.html) · [Later DisplayPort
  patch](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg155459.html)
- **4.5 Record:** Exact-subject and `DCN60 APG HDMI` searches of the
  stable-list mirror returned no results. I found no stable-specific
  technical objection.

### Phase 5 — Code semantics

- **5.1 Record:** `dcn60_apg_create()` is the only modified function.
- **5.2 Record:** It has three direct callers, all encoder constructors.
  The local resource pool creates four DIO encoders and four HPO
  DisplayPort encoders, whose current mappings use indices 0–3. Its one
  HPO FRL encoder passes **4** for `ENGINE_ID_HPO_0`. [Resource
  counts](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resource/
  dcn60/dcn60_resource.c:571) · [Constructor
  dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/core/dc_resource.c:519)
- **5.3 Record:** `dcn60_apg_create()` allocates the APG object, fills
  the register table, and calls `apg31_construct()`. The resulting APG
  operations read the stored descriptor for audio setup, enable, and
  disable. [APG operations](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/dcn31/dcn31_apg.c:52)
- **5.4 Record:** An AMDGPU atomic modeset can reach
  `dc_commit_streams()` and DCN60 hardware programming. With an audio
  resource on an FRL stream, `dcn60_apply_single_controller_ctx_to_hw()`
  calls the FRL audio setup callback. That reaches
  `hpo_enc60_hdmi_audio_setup()` and `apg31_se_audio_setup()`, which
  reads the descriptor for register updates. [Atomic
  commit](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:5056) · [DCN60
  audio dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c:194) ·
  [FRL callback](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/link/hwss/link_hwss_hpo_frl.c:67)
- **5.5 Record:** The sibling DCN42 and DCN42B constructors also
  explicitly initialize APG table entry 4. [DCN42](/home/sasha/linux-cve
  /drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c:1243)
  · [DCN42B](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resour
  ce/dcn42b/dcn42b_resource.c:1312)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The checked-in source contains the four-entry table,
  initializers 0–3, and the HDMI caller selecting 4.
- **6.2 Record:** `git apply --check --verbose` accepted both hunks with
  line offsets of −3 and −7. No backport edits were needed. A temporary
  copy of the patched translation unit compiled with AMD display support
  enabled. `nm -S` showed `apg_regs` occupies `0x50` bytes, exactly five
  16-byte descriptors.
- **6.3 Record:** The candidate is not an ancestor of local `HEAD`.
  Inspection of the table and its consumer confirms there is no
  equivalent local correction.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, with driver-specific scope. The
  affected code is AMD Display Core’s DCN60 HDMI resource and audio
  programming. Its resource-pool dispatch is gated by
  `CONFIG_DRM_AMD_DC_FP`. [DCN60 dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/core/dc_resource.c:394)
- **7.2 Record:** AMD display is active. The 20 most recent local
  display commits include DCN6, HDMI, clock, and trace fixes. The
  affected resource file itself has only four commits in local history.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of DCN60 hardware
  running the AMD display driver and using HDMI FRL audio. The
  workspace’s saved `.config` disables AMDGPU. The verdict concerns
  builds supported by this source tree.
- **8.2 Record:** Resource construction deterministically selects index
  4. The out-of-bounds read occurs when the FRL audio callbacks use that
  descriptor. A display client with modesetting authority can reach this
  path. The atomic modeset ioctl requires `DRM_MASTER`. Field frequency
  is unknown. [Ioctl authorization](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_ioctl.c:623) · [Atomic ioctl
  registration](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:714)
- **8.3 Record:** **HIGH for the affected path.** The driver reads
  outside a kernel array and uses the resulting values as register
  addresses during audio programming. The precise hardware symptom is
  unverified. The decision requires no assumption of a panic,
  corruption, or security exploit.
- **8.4 Record:** Benefit is high for the affected configuration.
  Regression risk is low because the change supplies one verified
  hardware mapping using the existing initializer.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reachable bounds
  error in this tree, matching hardware definitions, independent review,
  series testing, a clean apply, and a successful object build. The
  limits are the hardware-specific scope and lack of a direct DCN60
  runtime result. No dependency or conflicting local fix was found.
- **9.2 Record:** The six requested criteria assess as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact caller-to-table mismatch,
APG4 definitions, tester sign-off, series testing, local object build |
| Fixes a real bug affecting users | PASS | FRL audio setup consumes a
descriptor past the end of the local table |
| Important issue | PASS | Out-of-bounds read supplies hardware register
addresses |
| Small and contained | PASS | One private driver file, +3/−2 |
| No new feature or API | PASS | Corrects the mapping for an encoder the
driver already constructs |
| Applies to the local tree | PASS | Both hunks apply cleanly and the
patched file compiles |

- **9.3 Record:** No exception is needed. This qualifies under the
  ordinary driver correctness criteria.
- **9.4 Record:** Backport the candidate on its own to `v7.3.6`.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master`. Read the Git commit
object and checked its body, identities, and all five trailers against
the supplied message. |
| 2 | Inspected `git show --stat --patch`, the descriptor type,
initializer expansion, and all four APG4 offsets and base indices.
Confirmed two hunks in one file. |
| 3 | Ran range-limited blame, path-limited file and author histories,
`git show` on the introducing and nearby audio commits, and ancestry
checks against `HEAD` and release tags. Checked roles in `MAINTAINERS`.
|
| 4 | Tried the three `b4 dig` modes and retried the lookup. Canonical
Lore returned access errors. Retrieved the original headers, diff,
thread, test reply, and later DP patch from mirrors. Both the archived
patch and commit produced patch ID
`19505038e2da10e39ac74c0ab0e1cb14a74d063a`. Checked AMD-GFX revisions
and stable-list results. |
| 5 | Semcode was unavailable. Searched the local source for every APG
constructor caller, traced modeset and audio callbacks, checked the
Makefile selects the FRL implementation under `link/hwss/`, and compared
sibling drivers. Searches that included nonexistent optional paths were
resolved against the actual files. |
| 6 | Checked the HEAD tag, Makefile version, ancestry, file history,
and clean target-file status. Dry-applied the patch. The first isolated
build lacked a DML include path. Repeating it with the driver’s DML
include flags compiled the object successfully. Verified the symbol size
with `nm -S`. |
| 7 | Read display Kconfig, resource-pool dispatch, `MAINTAINERS`, and
the 20-entry display history. |
| 8 | Checked FRL resource assignment, audio callback guards, register
accesses, DRM ioctl permissions, and the saved `.config`. Direct
hardware behavior and incidence remain unverified. |
| 9 | Compared the verified findings with the local stable rules. The
conclusion rests on the bounds error, hardware mapping, and clean
applicability. |

**YES**

 .../gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
index e22a6b638a9da..0a34f5d9d9e07 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
@@ -286,7 +286,7 @@ static const struct dcn31_vpg_mask vpg_mask = {
 #define apg_regs_init(id)\
 	APG_DCN31_REG_LIST_RI(id)
 
-static struct dcn31_apg_registers apg_regs[4];
+static struct dcn31_apg_registers apg_regs[5];
 
 static const struct dcn31_apg_shift apg_shift = {
 	DCN31_APG_MASK_SH_LIST(__SHIFT)
@@ -1386,7 +1386,8 @@ static struct apg *dcn60_apg_create(
 	apg_regs_init(0),
 	apg_regs_init(1),
 	apg_regs_init(2),
-	apg_regs_init(3);
+	apg_regs_init(3),
+	apg_regs_init(4);
 
 	apg31_construct(apg60, ctx, inst,
 			&apg_regs[inst],
-- 
2.53.0

