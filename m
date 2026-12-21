Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874009;
	b=dbmyTRAi5BH9qv9GDCAU1ScbE7H/H8305AzUfX/0E3sKL9aHHpdZUwAgZlYw+5I/58Fs
	 MEhhxdUz6KiaWczngdyAMflao/UuLmNeFitxjYZtaktZWZXMexHSiM/eLNAqnFdwU5Sxq
	 dl76sWw0wn5QMou/wnqF29uFG39ZgSrzTXAPiBYgxPYaBuqat6d/52Vdx0FeBvAjk4A44
	 qLFuUJuXUzxCuFl0bwbvq/c6vEF56Jz8I+Xhq+7ANccUZ6AtXaHvTppg9v0pVr5bsuMWU
	 WCu9/44HKuk+awRWg4qV0KcI8ehWe4e9tPmPDI9nFSM9JbP5YGXUvDszC8VrZhRjOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=aGb+8KatoC2+ix+6X36ToSsNbmYlX3vndJO2a0sH2zM=;
	b=jsMcq5ic/D3l2hVnoVesfRn6PGqnww04QoAJZ4IGfuAUmbAzEz5nSedOuoVJ4jCcRdeX
	 lCzaB4HxTltuUJUW7FWusmx2R0NITn0vn1twDZDvK9dQteNNOVAX2v9TQBocVtsML1m6H
	 L+6uvZXKTekiwR7XE1Ow3pBKhwDxWLL0BcM2z2y255ektyCqNVDZejN1wUPPCfsW10f6S
	 tJq0ghTsyr9hJVVGDRwF8RszpY7jph0ry2KZAsd1IbudCs4r1vmxvYojFV8FswRIjHgA8
	 vaLUpxxy+mFLFYYy4um1sX4ruUdlhKmdnVt5bBNPB1ZdUPiCNcPOsMw3UyxIHOjelXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjz8jYU2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74E46075406;
	Mon, 21 Dec 2026 17:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjz8jYU2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FA31F000DC;
	Mon, 21 Dec 2026 17:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874009;
	bh=aGb+8KatoC2+ix+6X36ToSsNbmYlX3vndJO2a0sH2zM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cjz8jYU2Uq3XL4Pynkl0yIT1OwolqJIqNXea+ldlsppeHW2VL9wW0hwoDtGv1ugqY
	 5lN6fWSnEd4fgeDTSmjjaOSwmLPGFN2gOzFObPxRqbCMIjhbY0D2CyAsA153rxaiGV
	 zmmpSHdTbRqAC14QVtbhcHGRg7uZfZXRtDGKVIkpF/8681gaO1HdStg4PCcH6EDl2u
	 vtcdeoc151esm5p+toWuquDb1zteGoLP1mRAm5diLJ6Cu/J0vQP8QLV6XmnAjkbUsD
	 4pnAX8B6BESzvcgHbAgjNOedkzM9L6MtCDnHFZuRC46IMqXeaB/UmBvaI0+iFGX3zr
	 mnwV+MuQrk5UQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Charlene Liu <Charlene.Liu@amd.com>,
	Leo Chen <leo.chen@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Make sure streamclk gating is off when enabling streamclk
Date: Mon, 21 Dec 2026 11:55:45 -0500
Message-ID: <20261221171316.1184659-430-sashal@kernel.org>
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

From: Charlene Liu <Charlene.Liu@amd.com>

[ Upstream commit e9b1ca731a438edc3a2a474859a8d0631cdc9e37 ]

[Why & How]
streamclk gating sequence update: disable streamclk gating when using
streamclk

Reviewed-by: Leo Chen <leo.chen@amd.com>
Signed-off-by: Charlene Liu <Charlene.Liu@amd.com>
Signed-off-by: Ray Wu <ray.wu@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e9b1ca731a43` to the checked-out v7.3.6 tree.** Its HDMI
Fixed Rate Link (FRL) path enables the stream encoder without first
ensuring that both HDMI stream-clock gates are disabled. DCN 4.2’s
power-up callback handles only the root gate. The patch corrects both
paths, applies unchanged, and both modified C files compile against this
checkout. The evidence establishes a hardware programming error. A
specific monitor failure or system hang remains unverified.

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | Record: The subsystem is `drm/amd/display`. The action is “Make
sure,” meaning to enforce the clock-gating sequence when enabling the
stream clock. |
| 1.2 | Record: `Reviewed-by: Leo Chen <leo.chen@amd.com>`, `Signed-off-
by: Charlene Liu <Charlene.Liu@amd.com>`, `Signed-off-by: Ray Wu
<ray.wu@amd.com>`, `Tested-by: Dan Wheeler <daniel.wheeler@amd.com>`,
`Signed-off-by: Alex Deucher <alexander.deucher@amd.com>`. These are all
the trailers. |
| 1.3 | Record: The author says gating must be disabled while using the
stream clock. The message gives no affected version, observed symptom,
trace, or reproducer. |
| 1.4 | Record: This is a hardware sequencing fix despite the
understated subject. The diff adds register writes on the active HDMI
clock path. |

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 | Record: `dcn35_dccg.c` +1/−0, `dcn42_dccg.c` +13/−1,
`dcn42_dccg.h` +1/−1. Total +15/−2 across three files in the same driver
component. |
| 2.2 | Record: The shared `dccg35_set_hdmistreamclk()` previously
selected the source immediately. It now calls
`dccg35_set_hdmistreamclk_rcg(dccg, 0, false)` first. The DCN 4.2 hunk
adds a callback and wires it into `dccg42_funcs`. The header declares
it. `dccg42_init()` is only hunk context. |
| 2.3 | Record: The polarity matters. Passing `false` to the shared
helper writes **1** to both `HDMISTREAMCLK0_GATE_DISABLE` and
`HDMISTREAMCLK0_ROOT_GATE_DISABLE`, forcing the clock on. In the new DCN
4.2 callback, `clock_on=true` sets both bits. Power-down clears both
when the existing optimization policy permits gating. The old callback
wrote only the root bit. |
| 2.4 | Record: The change uses existing register definitions and
preserves the DCN 4.2 policy check. The main regression consideration is
the unconditional call in the shared setter. It also forces both gates
off when blanking selects `REFCLK`. The older DCN 3.5 callback still
manages only the root bit, so the change warrants consideration for idle
power on hardware sharing that setter. |

The helper, active setter, and old gating callback can be inspected
together. [Gate-bit polarity](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c:498) ·
[Shared setter and old callback](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c:1657)

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | Record: Blame traces the setter body and DCN 4.2’s root-only
callback assignment to `d36771a03412`, which added FRL hardware
programming and first appeared in v7.2. `5b7e4ad090f2` switched DCN 4.2
to the shared DCN 3.5 setter in v7.3. |
| 3.2 | Record: There is no `Fixes:` target. Ancestry checks
independently place both commits in local `HEAD`. |
| 3.3 | Record: `47c9c743ecc2` enabled HDMI stream root-clock
optimization by default on DCN 4.2. `807d6345bc8e` ensured the upstream
DTB clock was requested. Both are in this tree. Each addresses a
different part of the sequence. |
| 3.4 | Record: Charlene Liu authored the earlier source-selection and
default-gating changes. Local `MAINTAINERS` lists Harry Wentland and Leo
Li as AMD Display Core maintainers. |
| 3.5 | Record: The helper, callback slot, register masks, and shared
setter are present locally. File history and compilation identified no
missing prerequisite or required companion patch. |

### Phase 4 — Mailing list

| Step | Record |
|---|---|
| 4.1 | Record: `b4 dig` encountered archive errors. I recovered the
original message from a lore mirror and matched its Git patch ID to the
commit. The AMD archive subject search returned one revision. The
42-message thread contained no patch-specific objection or change
request. [Original submission](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150498.html) |
| 4.2 | Record: The original headers show Ray Wu sent the patch to `amd-
gfx` and copied both listed maintainers, reviewer Leo Chen, and tester
Dan Wheeler. Wheeler reported testing the series on two APU and two
discrete-GPU systems. His report includes HDMI configurations and FRL
through adapters, without identifying a native DCN 4.2 reproduction.
[Series test report](https://mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151054.html) |
| 4.3 | Record: The commit and original submission contain no `Reported-
by:` or bug-report link. I found no attributable user report, affected-
user count, or reproduced symptom for this change. |
| 4.4 | Record: This was patch 14 of 40 in an AMD Display Core batch.
The adjacent submissions covered EDID tests and include cleanup. The
local apply and compile checks establish that patch 14 stands alone
here. [Series cover letter](https://mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150486.html) |
| 4.5 | Record: The retrieved thread contains no stable nomination or
objection. Direct stable-list searches returned access errors, and
indexed searches found no separate stable discussion. The wider stable-
list history remains unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record |
|---|---|
| 5.1 | Record: The modified function is `dccg35_set_hdmistreamclk()`.
The added function is `dccg42_set_hdmistreamclk_root_clock_gating()`. |
| 5.2 | Record: Four sites call the stream setter through the function
table: `enable_link_hdmi_frl()`,
`hdmi_frl_set_preferred_link_settings()`, `dcn401_program_pix_clk()`,
and `dce110_blank_stream()`. DCN 4.2 reaches the gating callback through
`dcn42_root_clock_control()` and `dcn35_hdmistream_root_clock_control()`
during power transitions. |
| 5.3 | Record: The setter programs the gate overrides, the `DTBCLK_P`
source, then the HDMI stream enable/source register. The new callback
writes the root and local overrides in `DCCG_GATE_DISABLE_CNTL6` and
`DCCG_GATE_DISABLE_CNTL3`. |
| 5.4 | Record: An authorized DRM atomic modeset can reach AMD’s commit
tail, `dc_commit_streams()`, hardware context application, and
`link_set_dpms_on()`. For an FRL stream, successful link training
reaches the setter immediately before `hdmi_frl_enable()`. The APU
pixel-clock path also explicitly requires this clock before VPG register
access. [FRL enable sequence](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/link_dpms.c:2019) · [VPG clock
requirement](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dce/dce_clock_source.c:1117) |
| 5.5 | Record: The alternate DCN 3.5 HDMI enable implementation already
disables gating before selecting the source. Its DP stream-clock
counterpart follows the same order. `dccg35_create()` selects the table
containing the affected setter. [Sibling
implementations](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c:1188) ·
[Active table selection](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c:2802) |

### Phase 6 — Local applicability

| Step | Record |
|---|---|
| 6.1 | Record: `git describe HEAD` returned `v7.3.6` at `1a0388846138`.
This checkout contains the affected setter, the root-only DCN 4.2
callback, and the enabled DCN 4.2 gating default. [DCN 4.2 callback
table](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.c:313) ·
[Driver default](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c:770)
|
| 6.2 | Record: `git apply --check --verbose` passed for all three
files. The only difference between the upstream parent and local `HEAD`
in those files is an unrelated allocation expression in
`dccg42_create()`. Both patched translation units compiled as x86-64
kernel objects in a temporary directory. |
| 6.3 | Record: The local source still omits both corrections. The
previous DTB-clock request, source-order fix, and default-gating change
do not program the missing local gate at stream enable. |

### Phase 7 — Subsystem

| Step | Record |
|---|---|
| 7.1 | Record: **IMPORTANT** — AMD Display Core clock generation. The
shared setter serves the DCN 3.5, 3.5.1, 3.6, and 4.2 resource paths.
The replacement gating callback is specific to DCN 4.2. |
| 7.2 | Record: The subsystem is active. The 20 most recent local AMD
display commits include DCN 4.2 bandwidth work, HDMI connector fixes,
and display timing corrections. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | Record: The affected population is users of AMD Display Core on
the relevant hardware using HDMI FRL. The local build configuration
disables `CONFIG_DRM_AMDGPU`, so object compilation was the extent of
local testing. |
| 8.2 | Record: The verified trigger is FRL stream setup or
reconfiguration, including the successful-training path. Ordinary HDMI
TMDS takes a separate branch. Userspace can reach the modeset path with
DRM modesetting authority. The atomic ioctl enforces `DRM_MASTER`. Field
frequency is unknown. [Signal dispatch](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/link_dpms.c:2266) · [Ioctl
permission](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:714) |
| 8.3 | Record: **MEDIUM** on verified evidence. The driver leaves
gating permitted where the encoder and VPG programming sequence requires
an available stream clock. Neither the submission nor the test report
establishes a blank screen, hang, or crash. |
| 8.4 | Record: The benefit outweighs the low, hardware-specific
regression risk. The fix enforces the required clock state on a normal
display path. The remaining uncertainty is idle-power behavior after
`REFCLK` selection, particularly on generations retaining the root-only
power-down callback. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes the reachable
register-sequencing error, DCN 4.2’s enabled gating default, an existing
implementation with the same enable order, independent review, series
testing, clean application, and successful object builds. The evidence
against is limited to the shared setter’s wider power-management effect
and the absence of an isolated hardware test. The exact field symptom,
incidence, and power impact remain unknown.

**9.2 Record:** The six requested criteria produce the following
results. [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Register polarity and sibling
implementation agree. AMD tested the series, and both patched objects
compile locally. |
| Fixes a real bug affecting users | PASS | Normal FRL enable reaches
the incomplete sequence before the stream encoder starts. |
| Important issue | PASS | Supplying the required clock for active
display hardware is a functional correctness requirement. Severity is
medium on the available evidence. |
| Small and contained | PASS | +15/−2 in two implementation files and
one driver-private header. |
| No new feature or public API | PASS | Uses existing registers and an
existing callback slot. |
| Applies to this tree | PASS | All three hunks apply unchanged to
v7.3.6. |

**9.3 Record:** This qualifies as a hardware-specific clock-sequencing
correction for supported hardware.

**9.4 Record:** The local driver requires the HDMI stream clock at the
point where its active implementation leaves gating permitted.
Correcting that sequence justifies the backport independently of any
unverified failure report.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact upstream commit by path-limited subject search.
Read the full Git message and trailers. |
| 2 | Inspected `git show --patch`, `--numstat`, both callback bodies,
and the register-field definitions. Confirmed polarity, ordering, file
counts, and unconditional `REFCLK` behavior. |
| 3 | Ran line-range blame, path-limited file and author histories,
related-subject searches, and `merge-base --is-ancestor` against release
tags and `HEAD`. Read the introducing and intermediate commits. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. After archive errors, retrieved
the original raw email and full thread from a mirror. `git patch-id
--stable` matched `a2ac7508bac0` for the email and commit. Checked
recipients, revision search, all thread replies, and Wheeler’s test
report. Stable-specific archive searches remained inconclusive. |
| 5 | Used Git and source searches because semcode was unavailable.
Traced function tables, direct callers, modeset dispatch, FRL training,
blanking, power control, and sibling enable implementations. |
| 6 | Checked the version, Makefile, ancestry, file contents, and
upstream-parent diff. Dry-applied the original Git diff, compiled
temporary patched copies with Kbuild, and confirmed the new callback
symbol with `nm`. The checkout’s driver files were unchanged. |
| 7 | Checked `MAINTAINERS`, resource constructors, active function
tables, and the 20-entry subsystem history. |
| 8 | Checked FRL capability and signal dispatch, ioctl permissions,
local configuration, and the `REFCLK` caller. User-visible failure,
incidence, native DCN 4.2 test coverage, and measured idle power remain
**unverified**. |
| 9 | Compared the verified code, applicability, and testing evidence
with the checkout’s stable-kernel rules. |

**YES**

 .../gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c |  1 +
 .../gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.c | 14 +++++++++++++-
 .../gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.h |  2 +-
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c b/drivers/gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c
index 71903a6c63a0d..4fbd40b518cd6 100644
--- a/drivers/gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c
+++ b/drivers/gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c
@@ -1661,6 +1661,7 @@ void dccg35_set_hdmistreamclk(
 {
 	struct dcn_dccg *dccg_dcn = TO_DCN_DCCG(dccg);
 
+	dccg35_set_hdmistreamclk_rcg(dccg, 0, false);
 	/* set the dtbclk_p source */
 	dccg35_set_dtbclk_p_src(dccg, src, otg_inst);
 
diff --git a/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.c b/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.c
index c2fa7fd56acf7..2f498daf8f2b6 100644
--- a/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.c
+++ b/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.c
@@ -308,13 +308,25 @@ static void dccg42_init(struct dccg *dccg)
 		}
 	}
 }
+void dccg42_set_hdmistreamclk_root_clock_gating(struct dccg *dccg, bool enable)
+{
+	struct dcn_dccg *dccg_dcn = TO_DCN_DCCG(dccg);
+
+	if (!dccg->ctx->dc->debug.root_clock_optimization.bits.hdmistream && !enable) {
+		DC_LOG_DEBUG("%s: HDMISTREAMCLK0_ROOT_GATE DISABLE = 0 bypassed", __func__);
+		return;
+	}
+	REG_UPDATE(DCCG_GATE_DISABLE_CNTL6, HDMISTREAMCLK0_ROOT_GATE_DISABLE, enable ? 1 : 0);
+	REG_UPDATE(DCCG_GATE_DISABLE_CNTL3, HDMISTREAMCLK0_GATE_DISABLE, enable ? 1 : 0);
 
+	DC_LOG_DEBUG("%s: HDMISTREAMCLK0_ROOT_GATE_DISABLE = %d\n", __func__, enable ? 1 : 0);
+}
 
 static const struct dccg_funcs dccg42_funcs = {
 	.enable_hdmicharclk = dccg401_enable_hdmicharclk,
 	.disable_hdmicharclk = dccg42_disable_hdmicharclk,
 	.set_hdmistreamclk = dccg35_set_hdmistreamclk,
-	.set_hdmistreamclk_root_clock_gating = dccg35_set_hdmistreamclk_root_clock_gating,
+	.set_hdmistreamclk_root_clock_gating = dccg42_set_hdmistreamclk_root_clock_gating,
 	.update_dpp_dto = dccg35_update_dpp_dto,
 	.dpp_root_clock_control = dccg35_dpp_root_clock_control,
 	.get_dccg_ref_freq = dccg401_get_dccg_ref_freq,
diff --git a/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.h b/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.h
index ebd3cec1a9779..198dc7a6c71eb 100644
--- a/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.h
+++ b/drivers/gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.h
@@ -262,7 +262,7 @@ void dccg42_set_pixel_rate_div(
 		enum pixel_rate_div unused);
 
 void dccg42_trigger_dio_fifo_resync(struct dccg *dccg);
-
+void dccg42_set_hdmistreamclk_root_clock_gating(struct dccg *dccg, bool enable);
 struct dccg *dccg42_create(
 	struct dc_context *ctx,
 	const struct dccg_registers *regs,
-- 
2.53.0

