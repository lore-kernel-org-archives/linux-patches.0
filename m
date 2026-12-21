Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874075;
	b=uYQufyvB24b733+SXBrgrQKgKA60Cl5JBV5R7TcnXJsMtdlaYkML/qRW2GlvweV0FZdO
	 FFY+gCvXKIDas0Dx7RVko/S0eCR5Zx2T66DYtkzeEYaD55hx4yRftJiASbL1Etr8Yp3Wq
	 jKvXo415Wz1xsU1uIEFf4g/FqQ3Sq9dHchCaIwH3xUM0kYve+5W+YXv1oP9a6ZSFwT+JR
	 Agv5kZDALhDgSe5jdJnYx+DNDB+eOBHO6Z/jTCGR5h2CxHMzQpQTG+8ZkvbwxTBavSofO
	 lD6KsdhUSTnfX5u9HevIH9qCtpHjVFPGf6hB2SJLJZ+ShdSZiGgvCG7lcVL3j9CWlxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JnPwoTHlBrenU/TwwRikTn/5ZPdjhGI+4NwpiUHK12Y=;
	b=Gu+J8cUV/JMtBI3dkEy+XvdDzeoehGhlVE7Le8bc+MrEVIoACMcZ+pRc8qtH5zekJw7M
	 sh2DMnN9KzBlPIWVw9BOAMt4/kORQ8ElnPFBUl0pRiVBU9AisPY5vlHSIRv05toNs6DYH
	 gTQVGt0xYFbUFAYAo2P3Ivkgv7C4O8AwRB/Q5ygN74XsoV5iGBi49ttQXCm2gEWa08xTe
	 qm67fMcA4JoGlOqWx4WS+WcVHwPb/8BXOYCYxRAFDPdC+596DG5qR+SQCuGqBDr9X4PhO
	 /SpFGwNNp/ejcF5sSf29gVp1jXOSvhJsResrvmCPMJ7HdsiRjzSzPmH1WNMwpbXaKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw5LWoLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2848860768BA;
	Mon, 21 Dec 2026 17:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw5LWoLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5D31F000D9;
	Mon, 21 Dec 2026 17:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874074;
	bh=JnPwoTHlBrenU/TwwRikTn/5ZPdjhGI+4NwpiUHK12Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qw5LWoLZYO8BtU6RdSg00Lr0a3hpvIVRlYZI0dm0PWcoB9CYGXsxft6EfOfvXatOD
	 pRewWkmipRxbdj9sbaAa9fAR8Pf7Nb4qTgAUf798ealGGPCh7O+Stci1i5h1vyTc8Q
	 GA+evW7AlCj1esJWqbvQ3V0J7su/JgxW2c/VjRlNvxYQKonPBHmClGJ0MqdxLZXy93
	 NhFZdfRWDIFfhssjyzbmij6K87EFQk+OZV/pmjyaDdQp/hPOU99O0TCCIYdc491/MC
	 7uDlzm9iMXbMBBbfvOuqo5CTB6ufAvjN86blDmjGI+Rpu0Lwjk8+NivO5Cjaqrztll
	 5lO5TTiVpBkrA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sridevi Arvindekar <sridevi.arvindekar@amd.com>,
	Dillon Varone <dillon.varone@amd.com>,
	Tom Chung <chiahsuan.chung@amd.com>,
	Daniel Wheeler <daniel.wheeler@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix audio test errors
Date: Mon, 21 Dec 2026 11:56:20 -0500
Message-ID: <20261221171316.1184659-465-sashal@kernel.org>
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

From: Sridevi Arvindekar <sridevi.arvindekar@amd.com>

[ Upstream commit 41eca7350d8a253d82f43086fa26a3aedc28dda2 ]

[Why/How]
Use appropriate audio register fields.

Reviewed-by: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Sridevi Arvindekar <sridevi.arvindekar@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The DCN 6.0 HPO DisplayPort audio path never turns on the audio packet
generator clock. This tree is Linux 7.3.6, the buggy tables are present,
and the two-line correction matches the DCN 4.2 programming already used
here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/amd/display] [Fix] [audio test errors on DCN 6.0 by
selecting the DCN 4.2 HPO DP stream-encoder shift/mask list]

**Step 1.2**
Record:
- Reviewed-by: Dillon Varone <dillon.varone@amd.com>
- Signed-off-by: Sridevi Arvindekar <sridevi.arvindekar@amd.com>
  (author)
- Signed-off-by: Tom Chung <chiahsuan.chung@amd.com> (display
  maintainer)
- Tested-by: Daniel Wheeler <daniel.wheeler@amd.com> (added when the
  patch was applied; not on the original mailing-list copy)
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Link:, or Cc: stable. That absence is
  expected for this review. Sasha Levin’s sign-off is ignored.

**Step 1.3**
Record: The body only says “Use appropriate audio register fields.”
There is no stack trace, no version range, and no user report. The
failure mode named in the subject is audio test errors. The mechanism is
the register-field list used to program HPO DP audio.

**Step 1.4**
Record: This is a bug fix stated as a fix. It is not cleanup language
hiding a change. It points the DCN 6.0 tables at the field list that
includes `DP_STREAM_ENC_APG_CLOCK_EN`.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file,
`drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c`, two
lines replaced. Functions are the static initializers `hpo_dp_se_shift`
and `hpo_dp_se_mask`. Scope is a single-file surgical change.

**Step 2.2**
Record: Both hunks switch `DCN3_1_HPO_DP_STREAM_ENC_MASK_SH_LIST` to
`DCN4_2_HPO_DP_STREAM_ENC_MASK_SH_LIST` for the shift and the mask. The
DCN 4.2 list is the DCN 3.1 list plus one designated initializer:

```214:216:drivers/gpu/drm/amd/display/dc/hpo/dcn31/dcn31_hpo_dp_stream_
encoder.h
#define DCN4_2_HPO_DP_STREAM_ENC_MASK_SH_LIST(mask_sh)\
        DCN3_1_HPO_DP_STREAM_ENC_MASK_SH_LIST(mask_sh),\
        SE_SF(DP_STREAM_ENC0_DP_STREAM_ENC_AUDIO_CONTROL,
DP_STREAM_ENC_APG_CLOCK_EN, mask_sh)
```

`SE_SF` is a designated initializer (`.field_name =
reg__field__SHIFT/MASK`), so the extra member lands on
`DP_STREAM_ENC_APG_CLOCK_EN`. Before the change that member stays 0
because it is omitted from a static const initializer. After the change
it is shift 8 / mask `0x100`, which is the value in
`dcn_6_0_0_sh_mask.h`.

**Step 2.3**
Record: Logic/correctness fix for hardware register programming.
`dcn31_hpo_dp_stream_enc_audio_setup()` only enables the APG clock when
the mask is non-zero:

```643:647:drivers/gpu/drm/amd/display/dc/hpo/dcn31/dcn31_hpo_dp_stream_
encoder.c
        if (enc3->hpo_se_mask->DP_STREAM_ENC_APG_CLOCK_EN) {
                /*enable apg clk*/
                REG_UPDATE(DP_STREAM_ENC_AUDIO_CONTROL,
                                DP_STREAM_ENC_APG_CLOCK_EN, 1);
        }
```

DCN 6.0 builds that encoder in `dcn60_hpo_dp_stream_encoder_create()`
and passes `&hpo_dp_se_shift` / `&hpo_dp_se_mask`. With the DCN 3.1 list
the check fails and the clock bit is never written. The same bit is
already programmed on the DCN 6.0 HDMI FRL path
(`HDMI_STREAM_ENC_APG_CLOCK_EN`) and the DIO path (`APG_CLOCK_ENABLE`).
DCN 4.2 and DCN 4.2B resource files in this tree already use the DCN 4.2
list.

**Step 2.4**
Record: The fix is obviously correct and minimal. It adds no fields
beyond the one bit the DCN 6.0 register header already defines, and it
does not change any other ASIC. Regression risk is low: the write is a
single-field read-modify-write, gated by the same mask check DCN 4.2
already relies on.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` attributes lines 374–380 of `dcn60_resource.c` to
`7f7d7ea1fa515` (“drm/amd/display: Add new sources for DCN6”, Aurabindo
Pillai, 2026-08-06). `git name-rev` places that commit at
`v7.3-rc1~102^2~6^2~67`. The APG-clock check was added in
`e56e3cff2a1bb2` (“drm/amd/display: Sync dcn42 with DC 3.2.373”,
2026-03-11). The `DCN4_2_HPO_DP_STREAM_ENC_MASK_SH_LIST` macro was added
in `6b2dd7d37badd` (“drm/amd/display: Enable dcn42 DC”, 2026-02-23). All
three are ancestors of HEAD.

**Step 3.2**
Record: No Fixes: tag. The buggy tables were introduced with the DCN 6.0
resource file itself, which copied the DCN 3.1 list.

**Step 3.3**
Record: Recent history of the file is the DCN 6.0 import, FFE defaults,
color-manager migration, and a treewide `kmalloc_obj()` refresh. Nothing
else in this tree corrects these two initializers. The mailing-list copy
is `[PATCH 03/34]` of the 10 Aug 2026 DC series. The other patches in
that series touch different bugs (GPUVM, HPD, FRL, KUnit). This patch
does not depend on them.

**Step 3.4**
Record: Sridevi Arvindekar has earlier display commits in this tree (HPO
link-encoder count, cursor, test crash on power gating). The patch was
reviewed by Dillon Varone and applied through Tom Chung and Alex
Deucher.

**Step 3.5**
Record: No prerequisite commit is missing. The macro, the struct field,
the audio-setup check, and the DCN 6.0.0 shift/mask symbols are all in
this tree. The change applies to the current lines as written.

## Phase 4: Mailing list

**Step 4.1**
Record: The commit is not in this checkout, so `b4 dig -c <sha>` cannot
be used. The submission is https://lists.freedesktop.org/archives/amd-
gfx/2026-August/149876.html (`[PATCH 03/34]`, 5 Aug 2026, from Sridevi
Arvindekar via Tom Chung). The diff matches the candidate exactly. The
cover letter (https://lists.freedesktop.org/archives/amd-
gfx/2026-August/149874.html) lists it under “Fixes on … audio tests”.
The next archive message is the following patch, so there is no on-list
reply, NAK, or revision. It was later included in the amd-drm-next-7.4
pull of 10 Sep 2026 (https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html) under “Audio fixes”.

**Step 4.2**
Record: Sent to amd-gfx. Reviewed-by Dillon Varone; Signed-off-by Tom
Chung and, at apply time, Alex Deucher. Daniel Wheeler is on the cover-
letter Cc and is the Tested-by on the applied commit.

**Step 4.3**
Record: No external bug report, syzbot report, or bugzilla link. The
only stated symptom is AMD’s audio tests. The code path is also the
normal modeset path, not only the CTS harness.

**Step 4.4**
Record: Standalone inside a 34-patch DC drop. No other patch in that
series is required for this field list to work.

**Step 4.5**
Record: lore.kernel.org/stable is behind an anti-bot challenge and could
not be searched. Nothing in the amd-gfx submission nominates or rejects
stable.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: Modified objects are `hpo_dp_se_shift` and `hpo_dp_se_mask`. The
behavior change is inside `dcn31_hpo_dp_stream_enc_audio_setup()`.

**Step 5.2**
Record: `dp_audio_setup` is `dcn31_hpo_dp_stream_enc_audio_setup`.
Callers of that function pointer:
- `setup_hpo_dp_audio_output()` in `link_hwss_hpo_dp.c`, installed for
  HPO DP and HPO fixed-VS/PE-retimer DP.
- That hook is called from `dcn60_apply_single_controller_ctx_to_hw()`
  whenever `pipe_ctx->stream_res.audio != NULL`.
- The same hook is also used by the DP CTS harness in `link_dp_cts.c`.
`dcn60_init.c` wires `apply_single_controller_ctx_to_hw` to the DCN 6.0
function, and that function calls itself from the DCN 6.0 apply path.
This runs on a normal modeset that carries audio.

**Step 5.3**
Record: The setup function programs `DP_STREAM_ENC_AUDIO_CONTROL` (input
mux, and the APG clock when the mask is set) and then calls
`apg->funcs->se_audio_setup()`.

**Step 5.4**
Record: Reachable from userspace. Attaching audio to a DisplayPort
stream on a DCN 6.0 GPU (`AMDGPU_FAMILY_GC_13_0_1`, `DCN_VERSION_6_0` in
`dc_resource.c`) that is using an HPO DP encoder takes this path. DCN
6.0 creates four HPO DP stream encoders. Standard 8b/10b DP uses the DIO
encoder, which already enables its own APG clock. The broken path is HPO
DP (128b/132b).

**Step 5.5**
Record: DCN 4.2 and DCN 4.2B already use
`DCN4_2_HPO_DP_STREAM_ENC_MASK_SH_LIST`. Older DCN 3.x/4.01 resource
files correctly keep the DCN 3.1 list because those ASICs do not have
this bit in the same way; the mask stays 0 and the write is skipped. DCN
6.0 is the only resource file that has the bit in its register header
and still uses the DCN 3.1 list.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`. Makefile is `VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`. The buggy initializers are at lines
374–380 of `dcn60_resource.c`. The bug arrived with DCN 6.0 in v7.3-rc1
and is still unfixed at 7.3.6.

**Step 6.2**
Record: Clean apply. The surrounding lines match the submitted patch.
The required macro and `dcn_6_0_0_sh_mask.h` symbols are already
included by this file.

**Step 6.3**
Record: `git log --grep="audio test" -- drivers/gpu/drm/amd/display`
finds only an older “add automated audio test support” commit. No
alternative fix for these two initializers is in this tree.

## Phase 7: Subsystem

**Step 7.1**
Record: DRM AMD display, DCN 6.0 resource tables. Criticality is
IMPORTANT for users of that GPU, peripheral relative to the whole
kernel. It is not staging.

**Step 7.2**
Record: DCN 6.0 was added in this series and is still receiving fixes
(clkmgr, GPUVM, bandwidth). The wrong field list is an omission in that
initial bring-up, not a bug in long-stable code.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Affected users are those with
`AMDGPU_FAMILY_GC_13_0_1` / DCN 6.0 (`DCN6_VARIANT*` in `dal_asic_id.h`)
driving audio over an HPO DisplayPort link. Other DCN versions are
unchanged.

**Step 8.2**
Record: Trigger is a modeset that attaches audio to an HPO DP stream,
including the DP link-compliance audio tests named in the subject. It is
not a race and not reachable by an unprivileged user who does not
already control the display configuration. It happens on every such
modeset, not only under stress.

**Step 8.3**
Record: The APG clock-enable bit stays clear, so the audio packet
generator clock is not turned on for that encoder. HDMI FRL and DIO on
the same ASIC explicitly set the analogous bit, and the HPO DP code’s
own comment is “enable apg clk”. Failure mode is broken or non-compliant
DisplayPort audio, not a panic. Severity is HIGH for that hardware path
and MEDIUM against the stable tree as a whole.

**Step 8.4**
Record: Benefit is restoring a user-visible audio function on hardware
this tree already supports. Risk is very low: two initializer lines, one
extra bit that the register header and the existing consumer already
understand, no API or behavior change for any other chip. Benefit
outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real functional bug on a path this tree ships; the hardware bit
exists; the consumer already knows what to do when the mask is set;
sibling ASICs in this tree already use the corrected list; two lines;
maintainer sign-off and AMD test sign-off; clean apply.
Against: limited to DCN 6.0 HPO DP audio; not a crash, leak, or security
bug; the commit message does not describe the mechanism; no stable
nomination was found.
Unresolved: lore stable-list search was blocked. That does not change
the code evidence.

**Step 9.2**
1. Obviously correct and tested? PASS. Same initializer DCN 4.2 already
   uses; Tested-by Daniel Wheeler on the applied commit.
2. Fixes a real bug that affects users? PASS. HPO DP audio setup on DCN
   6.0 never enables the APG clock.
3. Important issue? PASS. User-visible audio failure on a supported
   GPU’s high-speed DP path. Not a crash or CVE.
4. Small and contained? PASS. Two lines, one file.
5. No new features or APIs? PASS.
6. Can apply to the local tree? PASS. Lines and symbols match v7.3.6.

**Step 9.3**
Record: Not a device-ID, quirk-table, DT, build, or documentation
exception. It qualifies as an ordinary small hardware-programming bug
fix.

**Step 9.4**
DCN 6.0 support in 7.3 programs every other audio clock enable it has,
and leaves this one out because the stream-encoder tables were copied
from DCN 3.1. Filling in `DP_STREAM_ENC_APG_CLOCK_EN` makes the existing
audio-setup code do what it already does on DCN 4.2. That is worth
backporting to this tree.

Verification:
- [Phase 1] Parsed the supplied message: Reviewed-by Dillon Varone, SOB
  Sridevi Arvindekar / Tom Chung / Alex Deucher, Tested-by Daniel
  Wheeler. No Fixes, Reported-by, or Cc: stable.
- [Phase 2] Diff is two substitutions in `hpo_dp_se_shift` and
  `hpo_dp_se_mask`. `DCN4_2_HPO_DP_STREAM_ENC_MASK_SH_LIST` adds only
  `DP_STREAM_ENC_APG_CLOCK_EN`.
- [Phase 2] `dcn31_hpo_dp_stream_enc_audio_setup()` skips the clock
  write when that mask is 0.
- [Phase 2] `dcn_6_0_0_sh_mask.h` defines that field at shift `0x8`,
  mask `0x00000100`. `dcn60_resource.c` includes that header.
- [Phase 2] `dcn42_resource.c` and `dcn42b_resource.c` already use the
  DCN 4.2 list. DCN 6.0 HDMI FRL and DIO paths already set their APG
  clock bits.
- [Phase 3] `git blame` on lines 374–380: `7f7d7ea1fa515`, ancestor of
  HEAD, named `v7.3-rc1~102^2~6^2~67`.
- [Phase 3] `git merge-base --is-ancestor` confirms `7f7d7ea1fa515` and
  `e56e3cff2a1bb2` are in HEAD.
- [Phase 4] Archive message 149876 is the original patch; diff matches.
  Cover letter 149874. Applied in the 10 Sep 2026 amd-drm-next-7.4 pull.
  No on-list replies between 149876 and 149877.
- [Phase 4] `b4 dig` not run: the commit is not in this checkout.
- [Phase 5] `dcn60_init.c` assigns `apply_single_controller_ctx_to_hw`
  to `dcn60_apply_single_controller_ctx_to_hw`, which calls
  `setup_audio_output` when audio is present. HPO DP’s hook calls
  `dp_audio_setup`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Buggy lines still use
  `DCN3_1_HPO_DP_STREAM_ENC_MASK_SH_LIST`. No later commit in this file
  replaces them.
- [Phase 8] Failure mode is the APG clock left disabled on HPO DP audio
  setup. Severity is broken audio on DCN 6.0, not an oops.
- UNVERIFIED: stable-list discussion. lore.kernel.org returned an anti-
  bot page.

**YES**

 .../gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
index d091ea55cb5d3..e22a6b638a9da 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
@@ -372,11 +372,11 @@ static const struct dcn30_hpo_frl_link_encoder_mask hpo_le_mask = {
 static struct dcn31_hpo_dp_stream_encoder_registers hpo_dp_stream_enc_regs[4];
 
 static const struct dcn31_hpo_dp_stream_encoder_shift hpo_dp_se_shift = {
-	DCN3_1_HPO_DP_STREAM_ENC_MASK_SH_LIST(__SHIFT)
+	DCN4_2_HPO_DP_STREAM_ENC_MASK_SH_LIST(__SHIFT)
 };
 
 static const struct dcn31_hpo_dp_stream_encoder_mask hpo_dp_se_mask = {
-	DCN3_1_HPO_DP_STREAM_ENC_MASK_SH_LIST(_MASK)
+	DCN4_2_HPO_DP_STREAM_ENC_MASK_SH_LIST(_MASK)
 };
 
 #define hpo_dp_link_encoder_reg_init(id)\
-- 
2.53.0

