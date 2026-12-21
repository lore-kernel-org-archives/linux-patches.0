Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873560;
	b=Yr/6pA4z2oTosWCYP1Gqsrwiy8xioRgY25JhU9kPXohTvulvE1YDxAFCe/qRG9K7rvpN
	 3eLCJUaCj/NdVS+hZ/bEws6aiehnlV9ttem3vvipACxooGT6aXo+h3g4rcDR8knqsOWLc
	 T8t+Ml1W2jtZjlCiHfDGlo3YhPDKS6rZhh5dF29wzruThxUUVC/Z0Hq/uFdlc58GC9Lm6
	 CUXKoYLDfbE47MHprnzSDxY2bvCWy3TdoisSg/m4oBxouuDyeISVXqw1NTTC0VYZk/rSx
	 5aIRYRfBeI1eD1YtSNMt4Aiv49Vv/XqfFLHm2bNTLbWpX9nRYG+N4jT+LjI1flcfnJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1L/lAxMq8d4O3jme4r+35Wwpm4YUmslR0yS8KUN2HD4=;
	b=Sjwbk1h8GSOLbfhKB5M5hFCUSyoMCaAdiAAzEnE5nyBA4XYh32DohyHzQGY69WyQiDUo
	 RdziIISJBm5YE0IRh+91c8Djbr/Tqzntsr5fWjPT7LcPjEtyPKy3Whj0YQegcudHe/PJ/
	 OTeHD+yp0Di9Yjm6MT4qs2B3kJXJG6Q7rX5ejJWD1Q1rKzELjfm2RKYQSRMWPA3QQLoHF
	 Av6AfBwEt4pOUYt891jJ+9cuUSHe/IV5Gz34q1F6QhLaNhdJVRp2QepMsco7dzGX7F5YX
	 0lMPJgO/v0T63TsGyPLRluW5QaPuifY5biJtUlfsts3Zsz7wvgVyPYDnVNc0IZsBguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8cevKEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB92160A383F;
	Mon, 21 Dec 2026 17:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8cevKEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4311F008B4;
	Mon, 21 Dec 2026 17:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873560;
	bh=1L/lAxMq8d4O3jme4r+35Wwpm4YUmslR0yS8KUN2HD4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8cevKEZCLsdCF8Ktjx6quwhuORK6pxWDfZF1gKnLpFTPn2Em0rIhGmwKIvQHd5vc
	 Y26yelBL2jeY/3gmOaSuT1UeTyV+Kqh/OaepAn1U9ajA1TbMZy17K6qzX012YVsisW
	 dBjQKpdEN51WKrge/2tE7yR9CLxFg8cKY5ctpvanDoLV5DMiKWvc3uT7rJxal74xlg
	 EJuZlVc/Zp3IRIBSWrbNi0cQPLsRKOA4Su+Ag5H6WIH4O1yd1OgBnDWvQyNjwru1il
	 rWctow7o8EHIr+WinBT95DMa5exyAvoh+ETWUZp2cWwd5iD5u99kuE3TApV1SFzzfH
	 2LfCg6/1nZAhQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Simon Wright <simon@symple.nz>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Igor Paunovic <royalnet026@gmail.com>,
	Christian Hewitt <christianshewitt@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Sasha Levin <sashal@kernel.org>,
	andrzej.hajda@intel.com,
	neil.armstrong@linaro.org,
	robert.foss@linaro.org,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/bridge: dw-hdmi-qp: use drm_hdmi_acr_get_n_cts() helper for audio N/CTS
Date: Mon, 21 Dec 2026 11:51:50 -0500
Message-ID: <20261221171316.1184659-195-sashal@kernel.org>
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

From: Simon Wright <simon@symple.nz>

[ Upstream commit a9f09b5ea0c3db1e2d4c0f8d3ebdd612d8aa0366 ]

dw_hdmi_qp_set_sample_rate() open-coded its own N and CTS lookup
tables and search/compute helpers, but it lacked the out-of-table
CTS fallback needed by strict HDMI sinks at TMDS rates not in the
table.  The original LG G3 OLED audio mute (linux-rockchip 070633)
was caused by dw_hdmi_qp_find_cts() returning 0 at 185.625 MHz,
leaving AUDPKT_ACR_CTS_OVR_EN clear and falling back to the
controller's internal CTS auto-measurement, which produces incorrect
timing on the wire at out-of-table rates.

The shared drm_hdmi_acr_get_n_cts() helper in
drivers/gpu/drm/display/drm_hdmi_helper.c already implements the
correct behaviour: it has the HDMI 1.4b spec N/CTS tables, and for
TMDS rates not in the table it computes CTS = (TMDS * N) / (128 * Fs)
inline (the canonical HDMI spec formula).  It is already used by
drivers/gpu/drm/msm/hdmi/hdmi_audio.c.

Convert dw_hdmi_qp_set_sample_rate() to call the helper.  This
removes ~200 lines of open-coded tables and search functions
(dw_hdmi_qp_find_n, _compute_n, _find_cts, _audio_math_diff,
_match_tmds_n_table, common_tmds_n_table[], common_tmds_cts_table[])
and fixes the strict-sink audio mute as a side effect of using the
helper's complete N+CTS path.

Tested on R76S (RK3576) running Linux 7.0.1, against the LG G3 OLED
(the sink that originally reported the mute in linux-rockchip
070633) at four TMDS rates spanning HDMI 1.4 and HDMI 2.0:

  TMDS         Mode              Audio with v3
  148.5 MHz    1080p60   8-bit   plays
  185.625 MHz  1080p60  10-bit   plays
  297 MHz      1080p100  8-bit   plays
  594 MHz      3840p60   8-bit   plays

Without this change, the LG G3 mutes audio at 185.625, 297, and
594 MHz (every rate outside dw-hdmi-qp's open-coded CTS table,
which contained only 148.5 MHz and below).  With this change,
drm_hdmi_acr_get_n_cts() supplies the correct CTS at every rate --
table-canonical at 148.5 / 297 / 594 MHz, and computed via the
HDMI 1.4b formula at 185.625 MHz.  The 148.5 MHz row is a
regression check confirming the in-table path is unchanged.

The Kogan KALED43XU9210STA (a permissive HDMI 2.0 sink that plays
audio at all rates with or without this change) was used as a
no-regression control: audio plays at 594 MHz with v3 loaded.

The open-coded N table in dw-hdmi-qp included optimised N values
for some TMDS rates that are not in the helper's table (e.g.
various non-CEA rates between 28-162 MHz).  For those rates the
helper's fallback returns N = 128 * Fs / 1000, which is the same
value dw_hdmi_qp_compute_n() returned when no table optimisation
was needed; no audio regression has been observed at the rates
tested above.

Reported-by: Simon Wright <simon@symple.nz>
Closes: https://lore.kernel.org/linux-rockchip/ME3P282MB21960D9D68BFF520316BDFCEA83E2@ME3P282MB2196.AUSP282.PROD.OUTLOOK.COM/
Suggested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Suggested-by: Jonas Karlman <jonas@kwiboo.se>
Assisted-by: Claude:claude-opus-4-7
Signed-off-by: Simon Wright <simon@symple.nz>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588 Orange Pi 5 Plus, both HDMI controllers
Tested-by: Christian Hewitt <christianshewitt@gmail.com>
Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Signed-off-by: Heiko Stuebner <heiko@sntech.de>
Link: https://patch.msgid.link/86fcf349-0a7a-4618-9001-612371b0f71b@symple.nz
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The DW HDMI QP audio path in this 7.3.6 tree still programs N from a
private table and leaves CTS override off for every TMDS rate above
148.5 MHz. That is what mutes HDMI audio on strict sinks at ordinary
modes such as 1080p60 10-bit, 1080p100, and 4K60. The helper this commit
switches to is already built and exported here, and the patch applies
with only a two-line offset.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/bridge: dw-hdmi-qp] [use] [replace the open-
coded audio N/CTS lookup with `drm_hdmi_acr_get_n_cts()`]. The subject
does not say “fix”, but the body describes a sink mute caused by a
missing CTS value.

**Step 1.2.** Record:
- Reported-by: Simon Wright <simon@symple.nz>
- Closes: https://lore.kernel.org/linux-rockchip/ME3P282MB21960D9D68BFF5
  20316BDFCEA83E2@ME3P282MB2196.AUSP282.PROD.OUTLOOK.COM/
- Suggested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
- Suggested-by: Jonas Karlman <jonas@kwiboo.se>
- Assisted-by: Claude:claude-opus-4-7
- Signed-off-by: Simon Wright <simon@symple.nz>
- Tested-by: Igor Paunovic <royalnet026@gmail.com> (RK3588 Orange Pi 5
  Plus, both HDMI controllers)
- Tested-by: Christian Hewitt <christianshewitt@gmail.com>
- Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
- Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
- Signed-off-by: Heiko Stuebner <heiko@sntech.de>
- Link: https://patch.msgid.link/86fcf349-0a7a-4618-9001-
  612371b0f71b@symple.nz
- No Fixes: tag and no Cc: stable. That absence is expected for this
  review.

**Step 1.3.** Record: `dw_hdmi_qp_find_cts()` returns 0 when the TMDS
rate is missing from `common_tmds_cts_table[]`. `dw_hdmi_qp_set_cts_n()`
then clears `AUDPKT_ACR_CTS_OVR_EN`, and the controller’s internal CTS
measurement is wrong on strict sinks. Symptom: HDMI audio stays muted.
Author’s retest on an LG G3 OLED: mute at 185.625, 297, and 594 MHz
without the change; audio plays at 148.5, 185.625, 297, and 594 MHz with
it. A Kogan HDMI 2.0 set was the no-regression control at 594 MHz. Test
base named in the message is Linux 7.0.1 on RK3576.

**Step 1.4.** Record: This is a bug fix written as a conversion to a
shared helper. The mute is the defect; deleting the private tables is
how the fix is implemented.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c`
only. Upstream stat is 1 insertion, 208 deletions. The v3 patch file is
239 lines with context. Functions removed:
`dw_hdmi_qp_match_tmds_n_table`, `dw_hdmi_qp_audio_math_diff`,
`dw_hdmi_qp_compute_n`, `dw_hdmi_qp_find_n`, `dw_hdmi_qp_find_cts`, plus
`common_tmds_n_table[]` and `common_tmds_cts_table[]`. Function
modified: `dw_hdmi_qp_set_sample_rate()`. Scope: single-file replacement
of a private lookup with an existing helper.

**Step 2.2.** Record:
- Table and helper hunks: the driver searched two local tables and, on a
  CTS miss, returned 0. After the change those lookups are gone.
- `dw_hdmi_qp_set_sample_rate()`: previously `dw_hdmi_qp_find_n()` plus
  `dw_hdmi_qp_find_cts()`, then `dw_hdmi_qp_set_cts_n()`. After the
  change it calls `drm_hdmi_acr_get_n_cts(tmds_char_rate, sample_rate,
  &n, &cts)` and still programs the hardware through
  `dw_hdmi_qp_set_cts_n()`. This is the normal HDMI audio-prepare path.

**Step 2.3.** Record: Logic/correctness bug in ACR programming. In this
tree `common_tmds_cts_table[]` has only 25.175, 25.2, 27, 54, 74.25, and
148.5 MHz. `dw_hdmi_qp_find_cts()` returns 0 otherwise.
`dw_hdmi_qp_set_cts_n()` enables `AUDPKT_ACR_CTS_OVR_EN` only when `cts`
is non-zero. The helper’s table includes 297 and 594 MHz, and when CTS
is 0 it computes `CTS = DIV_ROUND_CLOSEST_ULL(tmds_char_rate * n, 128 *
sample_rate)`. For 185.625 MHz / 48 kHz that yields N=6144 and
CTS=185625. For the six clocks already in the local CTS table, the
helper’s N and CTS match the local tables (48 kHz: 6144/148500 at 148.5
MHz, and the same pattern at the lower listed clocks).

**Step 2.4.** Record: The functional edit is one call. The helper is
already the implementation used by
`drivers/gpu/drm/msm/hdmi/hdmi_audio.c`. N does change at some rates the
old N table special-cased: 594 MHz / 48 kHz goes from N=10240 with CTS
override off to the helper’s spec pair N=6144, CTS=594000; 297 MHz / 32
kHz goes from the local typo 3073 to the spec value 3072. Both new pairs
satisfy `128 * Fs = N * TMDS / CTS` exactly. Residual risk is limited to
non-CEA clocks between 28 and 162 MHz, where an optimized N is replaced
by `N = 128 * Fs / 1000` plus a rounded CTS. No new API, no locking
change, no second subsystem.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` attributes the CTS table,
`dw_hdmi_qp_find_cts()`, and `dw_hdmi_qp_set_sample_rate()` to
`fd0141d1a8a2` (“drm/bridge: synopsys: Add audio support for dw-hdmi-
qp”, 2025-02-27). That commit is an ancestor of HEAD. The helper
`drm_hdmi_acr_get_n_cts()` arrived in `fec450ca15af` (“drm/display:
hdmi: provide central data authority for ACR params”, 2025-04-15), also
an ancestor of HEAD.

**Step 3.2.** Record: No Fixes: tag. The introducing commit is
`fd0141d1a8a2`, and it is in this tree. `git log --grep` on this file
found no later ACR or mute fix.

**Step 3.3.** Record: Recent history of `dw-hdmi-qp.c` is infoframe
rework, HPD, CEC, and atomic state. None of those commits change the
N/CTS lookup. The patch series is v1 → v2 (inline CTS fallback) → v3
(this helper conversion). v3 is what Heiko applied as `a9f09b5ea0c3`.
That object exists in the repo and is not an ancestor of HEAD.

**Step 3.4.** Record: Simon Wright wrote the fix after hitting the mute.
Cristian Ciocaltea, named author of this driver file, reviewed it and
added Tested-by. Heiko Stuebner applied it. Jonas Karlman suggested
using the shared helper instead of another open-coded fallback.

**Step 3.5.** Record: No prerequisite commit. `CONFIG_DRM_DW_HDMI_QP`
already selects `DRM_DISPLAY_HELPER` and `DRM_DISPLAY_HDMI_HELPER`,
which builds `drm_hdmi_helper.o`. The file already includes
`<drm/display/drm_hdmi_helper.h>`. The call signature matches the
prototype in this tree. Standalone.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 mbox` on
`86fcf349-0a7a-4618-9001-612371b0f71b@symple.nz` retrieved 5 messages.
v3 (21 May 2026) is the version Heiko applied on 3 Sep 2026. v1 was
mailer-mangled; v2 was an inline fallback; v3 followed Jonas Karlman’s
suggestion to call the helper. Cristian’s review: “The patch looks good
to me.” He could not reproduce the mute and confirmed audio still
worked, then gave Reviewed-by and Tested-by. No NAK.

**Step 4.2.** Record: To/Cc included Cristian Ciocaltea, the drm-bridge
maintainers (Andrzej Hajda, Neil Armstrong, Robert Foss, Laurent
Pinchart, Jonas Karlman, Jernej Skrabec, Luca Ceresoli), drm
maintainers, Heiko Stuebner, Andy Yan, Dmitry Baryshkov, Algea Cao, dri-
devel, and linux-rockchip.

**Step 4.3.** Record: The Closes: message (5 May 2026, Simon Wright) is
titled as a seamless-handoff bug: U-Boot left the PHY at 148.5 MHz while
DRM stored 185.625 MHz, and the report’s debug line prints `cts=185625`.
Stock `dw_hdmi_qp_find_cts()` in this tree returns 0 for 185.625 MHz, so
that printed CTS does not match this checkout. The same report says 594
MHz audio still worked and proposes a PHY-rate fix this commit does not
implement. Later evidence matches the code that is actually here: the v3
retest says the LG G3 mutes at 185.625, 297, and 594 MHz without the
patch; Christian Hewitt wrote that the patch restored HDMI audio on a
Radxa Rock 4D (RK3576) running Linux 7.2.1 into an LG TV; Igor Paunovic
read `AUDPKT_ACR_CONTROL1 = 0` at 297 MHz / 48 kHz before the patch and,
after it, N/CTS 5120/247500 at 297 MHz and 6144/594000 at 594 MHz, with
audio playing on both HDMI ports of an Orange Pi 5 Plus.

**Step 4.4.** Record: One patch, three revisions. The applied revision
is v3. v1/v2 are superseded by the helper switch. No companion patch is
required.

**Step 4.5.** Record: The review thread has no stable nomination. A
lore.kernel.org/stable fetch was blocked by the site’s bot check, so a
separate stable-list thread was not read.

## Phase 5: Call chain

**Step 5.1.** Record: `dw_hdmi_qp_set_sample_rate()` is modified. The
five static lookup helpers and two tables are removed.

**Step 5.2.** Record: `dw_hdmi_qp_set_sample_rate()` is called only from
`dw_hdmi_qp_audio_prepare()`. That function is `.hdmi_audio_prepare` in
`dw_hdmi_qp_bridge_funcs`. `drm_bridge_connector_audio_prepare()` calls
it. The ALSA HDMI codec prepare path in `drm_hdmi_audio_helper.c`
(`drm_connector_hdmi_audio_prepare`) reaches that bridge hook. Playback
from userspace is the trigger.

**Step 5.3.** Record: After the patch the function calls
`drm_hdmi_acr_get_n_cts()` and `dw_hdmi_qp_set_cts_n()`. The latter
writes `AUDPKT_ACR_CONTROL0/1` through `dw_hdmi_qp_mod()`.

**Step 5.4.** Record: Userspace opens the HDMI PCM device and starts
playback while a mode is set. Rates outside the six-entry CTS table take
the broken path. 4K60 (594 MHz), 1080p100/4K30 (297 MHz), and 1080p60
10-bit (185.625 MHz) are on that path. The Rockchip glue in `dw_hdmi_qp-
rockchip.c` serves RK3576 and RK3588.

**Step 5.5.** Record: The same helper is already used by MSM HDMI. No
second copy of `common_tmds_cts_table` remains to fix in this driver.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (Makefile `VERSION
= 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`). The CTS table and
`dw_hdmi_qp_find_cts()` returning 0 are present at lines 108–123 and
308–337 of `drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c`. The bug has
been in the file since audio support landed in February 2025.

**Step 6.2.** Record: `git apply --check` of the v3 patch succeeded.
Hunks landed at offset -2. No scrambling-series context conflict in this
file. Clean apply with trivial offset.

**Step 6.3.** Record: `git merge-base --is-ancestor a9f09b5ea0c3 HEAD`
is false. No other commit in this file’s history replaces the CTS
lookup. The bug is still present.

## Phase 7: Subsystem

**Step 7.1.** Record: DRM bridge, Synopsys DW HDMI QP transmitter, used
by the Rockchip HDMI QP driver. Criticality: IMPORTANT for RK3576/RK3588
HDMI, peripheral for everyone else.

**Step 7.2.** Record: The file is active (infoframes, HPD, CEC, atomic
helpers) and the ACR bug itself has sat unchanged since the audio
support commit.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific. Users of DW HDMI QP on RK3576 and
RK3588 (Rock 4D, Orange Pi 5 Plus, and the boards in the report). Strict
HDMI sinks mute; permissive sinks keep playing via hardware CTS.

**Step 8.2.** Record: Every HDMI audio start while the mode’s TMDS rate
is outside the six-entry table. That includes normal 4K60 and deep-color
1080p. Any user who can play audio to the HDMI device hits it. It is not
a race.

**Step 8.3.** Record: HDMI audio silence for the life of that mode.
Failure mode is loss of audio, not an oops. Severity: HIGH for affected
boards and sinks.

**Step 8.4.** Record: Benefit is high on those boards: 4K and 10-bit
modes get a spec N/CTS pair and CTS override on. Risk is low: one file,
one new call, helper and Kconfig dependency already in this tree, in-
table 148.5 MHz values unchanged, and hardware results from the original
LG sink, a permissive control sink, RK3588 register reads, the driver
author, and a 7.2.1 user. The patch is 239 lines because it deletes the
broken tables, not because it spreads into other subsystems.

## Phase 9: Synthesis

**Step 9.1.** For: the mute is real and reproduced; the mechanism
matches this tree (`find_cts()` returns 0, override bit stays clear);
4K60 and 10-bit 1080p are normal modes; the helper and its module
dependency are already here; the patch applies; the driver author
reviewed it; several people tested it, including on 7.2.1, which has
this same code.

Against: the diff is over the 100-line stable guideline; N changes for
some non-CEA clocks and for 594 MHz / 48 kHz (10240 → 6144, with CTS now
set to the matching spec value); the May bug report also describes a
PHY-versus-nominal TMDS mismatch during seamless handoff, which this
commit does not change.

Unresolved: whether that May handoff mismatch is still a second bug on
top of CTS override. It does not remove the CTS=0 bug verified in this
file.

**Step 9.2.**
1. Obviously correct and tested? PASS. One call into the existing
   helper; register-level and multi-sink tests.
2. Fixes a real bug that affects users? PASS. HDMI audio mute, reported
   and retested.
3. Important? PASS. Standard modes produce no HDMI audio on strict
   sinks. Severity HIGH. Not an oops or corruption.
4. Small and contained? PASS on scope (one function, one file, no API).
   The literal line count FAILS the 100-line wording: 239 lines with
   context, 208 of them deletions of the broken tables.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. `git apply --check` succeeded at offset
   -2. Prerequisite helper is already in v7.3.6.

**Step 9.3.** Record: Not a device ID, quirk table entry, DT update,
build fix, or documentation fix. It is a hardware audio-timing bugfix.

**Step 9.4.** Backport it to this tree. v7.3.6 contains the broken CTS
lookup, already contains `drm_hdmi_acr_get_n_cts()`, and takes the patch
cleanly. Users playing HDMI audio at 4K and deep-color modes on
RK3576/RK3588 currently get silence on strict sinks because CTS override
is left disabled. The size over 100 lines is the deleted private
implementation, and that deletion is the fix that was tested upstream.

Verification:
- [Phase 1] Parsed the supplied message: Reported-by Simon Wright, three
  Tested-by, Reviewed-by Cristian Ciocaltea, Suggested-by Cristian and
  Jonas, Link msgid `86fcf349-0a7a-4618-9001-612371b0f71b@symple.nz`. No
  Fixes: and no Cc: stable.
- [Phase 2] Read `dw_hdmi_qp_find_cts()`, `dw_hdmi_qp_set_cts_n()`, and
  `common_tmds_cts_table[]` in this tree. Misses return 0 and clear
  `AUDPKT_ACR_CTS_OVR_EN`.
- [Phase 2] Read `drm_hdmi_acr_get_n_cts()` in
  `drivers/gpu/drm/display/drm_hdmi_helper.c`. Out-of-table CTS uses
  `DIV_ROUND_CLOSEST_ULL(tmds_char_rate * n, 128 * sample_rate)`. 297
  MHz and 594 MHz rows are present. 148.5 MHz / 48 kHz is N=6144,
  CTS=148500, matching the local table.
- [Phase 3] `git blame` → `fd0141d1a8a2` for the CTS path. `git merge-
  base --is-ancestor` of that commit and of `fec450ca15af` both exit 0.
- [Phase 3] `git merge-base --is-ancestor a9f09b5ea0c3 HEAD` exits 1.
  The fix is not in this checkout.
- [Phase 3] `git log --grep` for ACR / find_cts / audio mute on this
  driver found no earlier fix.
- [Phase 4] `b4 mbox` saved the 5-message thread. Cristian: “The patch
  looks good to me,” plus Reviewed-by and Tested-by. Christian Hewitt:
  restored audio on Rock 4D, Linux 7.2.1. Igor: `AUDPKT_ACR_CONTROL1 =
  0` before; spec N/CTS after. Heiko applied `a9f09b5ea0c3`.
- [Phase 4] Read the Closes: report. Its printed `cts=185625` and
  seamless-handoff diagnosis do not match stock `find_cts()` here. Later
  retests do.
- [Phase 4] lore stable search: UNVERIFIED (Anubis blocked the fetch).
  The patch thread itself has no stable nomination.
- [Phase 5] Call chain: ALSA prepare →
  `drm_connector_hdmi_audio_prepare` →
  `drm_bridge_connector_audio_prepare` → `dw_hdmi_qp_audio_prepare` →
  `dw_hdmi_qp_set_sample_rate`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Buggy tables are in the
  working tree. `git apply --check` of the v3 diff: three hunks
  succeeded at offset -2.
- [Phase 6] Kconfig: `DRM_DW_HDMI_QP` selects `DRM_DISPLAY_HDMI_HELPER`.
  Header include is already in the .c file.
- [Phase 8] Failure mode verified in code: CTS 0 disables override at
  every TMDS rate above 148.5 MHz, including 4K60.

**YES**

 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 209 +------------------
 1 file changed, 1 insertion(+), 208 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index cfd1b18c06e62..c9568aea98dc8 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -40,88 +40,6 @@
 
 #define SCRAMB_POLL_DELAY_MS	3000
 
-/*
- * Unless otherwise noted, entries in this table are 100% optimization.
- * Values can be obtained from dw_hdmi_qp_compute_n() but that function is
- * slow so we pre-compute values we expect to see.
- *
- * The values for TMDS 25175, 25200, 27000, 54000, 74250 and 148500 kHz are
- * the recommended N values specified in the Audio chapter of the HDMI
- * specification.
- */
-static const struct dw_hdmi_audio_tmds_n {
-	unsigned long tmds;
-	unsigned int n_32k;
-	unsigned int n_44k1;
-	unsigned int n_48k;
-} common_tmds_n_table[] = {
-	{ .tmds = 25175000,  .n_32k = 4576,  .n_44k1 = 7007,  .n_48k = 6864, },
-	{ .tmds = 25200000,  .n_32k = 4096,  .n_44k1 = 6272,  .n_48k = 6144, },
-	{ .tmds = 27000000,  .n_32k = 4096,  .n_44k1 = 6272,  .n_48k = 6144, },
-	{ .tmds = 28320000,  .n_32k = 4096,  .n_44k1 = 5586,  .n_48k = 6144, },
-	{ .tmds = 30240000,  .n_32k = 4096,  .n_44k1 = 5642,  .n_48k = 6144, },
-	{ .tmds = 31500000,  .n_32k = 4096,  .n_44k1 = 5600,  .n_48k = 6144, },
-	{ .tmds = 32000000,  .n_32k = 4096,  .n_44k1 = 5733,  .n_48k = 6144, },
-	{ .tmds = 33750000,  .n_32k = 4096,  .n_44k1 = 6272,  .n_48k = 6144, },
-	{ .tmds = 36000000,  .n_32k = 4096,  .n_44k1 = 5684,  .n_48k = 6144, },
-	{ .tmds = 40000000,  .n_32k = 4096,  .n_44k1 = 5733,  .n_48k = 6144, },
-	{ .tmds = 49500000,  .n_32k = 4096,  .n_44k1 = 5488,  .n_48k = 6144, },
-	{ .tmds = 50000000,  .n_32k = 4096,  .n_44k1 = 5292,  .n_48k = 6144, },
-	{ .tmds = 54000000,  .n_32k = 4096,  .n_44k1 = 6272,  .n_48k = 6144, },
-	{ .tmds = 65000000,  .n_32k = 4096,  .n_44k1 = 7056,  .n_48k = 6144, },
-	{ .tmds = 68250000,  .n_32k = 4096,  .n_44k1 = 5376,  .n_48k = 6144, },
-	{ .tmds = 71000000,  .n_32k = 4096,  .n_44k1 = 7056,  .n_48k = 6144, },
-	{ .tmds = 72000000,  .n_32k = 4096,  .n_44k1 = 5635,  .n_48k = 6144, },
-	{ .tmds = 73250000,  .n_32k = 11648, .n_44k1 = 14112, .n_48k = 6144, },
-	{ .tmds = 74250000,  .n_32k = 4096,  .n_44k1 = 6272,  .n_48k = 6144, },
-	{ .tmds = 75000000,  .n_32k = 4096,  .n_44k1 = 5880,  .n_48k = 6144, },
-	{ .tmds = 78750000,  .n_32k = 4096,  .n_44k1 = 5600,  .n_48k = 6144, },
-	{ .tmds = 78800000,  .n_32k = 4096,  .n_44k1 = 5292,  .n_48k = 6144, },
-	{ .tmds = 79500000,  .n_32k = 4096,  .n_44k1 = 4704,  .n_48k = 6144, },
-	{ .tmds = 83500000,  .n_32k = 4096,  .n_44k1 = 7056,  .n_48k = 6144, },
-	{ .tmds = 85500000,  .n_32k = 4096,  .n_44k1 = 5488,  .n_48k = 6144, },
-	{ .tmds = 88750000,  .n_32k = 4096,  .n_44k1 = 14112, .n_48k = 6144, },
-	{ .tmds = 97750000,  .n_32k = 4096,  .n_44k1 = 14112, .n_48k = 6144, },
-	{ .tmds = 101000000, .n_32k = 4096,  .n_44k1 = 7056,  .n_48k = 6144, },
-	{ .tmds = 106500000, .n_32k = 4096,  .n_44k1 = 4704,  .n_48k = 6144, },
-	{ .tmds = 108000000, .n_32k = 4096,  .n_44k1 = 5684,  .n_48k = 6144, },
-	{ .tmds = 115500000, .n_32k = 4096,  .n_44k1 = 5712,  .n_48k = 6144, },
-	{ .tmds = 119000000, .n_32k = 4096,  .n_44k1 = 5544,  .n_48k = 6144, },
-	{ .tmds = 135000000, .n_32k = 4096,  .n_44k1 = 5488,  .n_48k = 6144, },
-	{ .tmds = 146250000, .n_32k = 11648, .n_44k1 = 6272,  .n_48k = 6144, },
-	{ .tmds = 148500000, .n_32k = 4096,  .n_44k1 = 6272,  .n_48k = 6144, },
-	{ .tmds = 154000000, .n_32k = 4096,  .n_44k1 = 5544,  .n_48k = 6144, },
-	{ .tmds = 162000000, .n_32k = 4096,  .n_44k1 = 5684,  .n_48k = 6144, },
-
-	/* For 297 MHz+ HDMI spec have some other rule for setting N */
-	{ .tmds = 297000000, .n_32k = 3073,  .n_44k1 = 4704,  .n_48k = 5120, },
-	{ .tmds = 594000000, .n_32k = 3073,  .n_44k1 = 9408,  .n_48k = 10240,},
-
-	/* End of table */
-	{ .tmds = 0,         .n_32k = 0,     .n_44k1 = 0,     .n_48k = 0,    },
-};
-
-/*
- * These are the CTS values as recommended in the Audio chapter of the HDMI
- * specification.
- */
-static const struct dw_hdmi_audio_tmds_cts {
-	unsigned long tmds;
-	unsigned int cts_32k;
-	unsigned int cts_44k1;
-	unsigned int cts_48k;
-} common_tmds_cts_table[] = {
-	{ .tmds = 25175000,  .cts_32k = 28125,  .cts_44k1 = 31250,  .cts_48k = 28125,  },
-	{ .tmds = 25200000,  .cts_32k = 25200,  .cts_44k1 = 28000,  .cts_48k = 25200,  },
-	{ .tmds = 27000000,  .cts_32k = 27000,  .cts_44k1 = 30000,  .cts_48k = 27000,  },
-	{ .tmds = 54000000,  .cts_32k = 54000,  .cts_44k1 = 60000,  .cts_48k = 54000,  },
-	{ .tmds = 74250000,  .cts_32k = 74250,  .cts_44k1 = 82500,  .cts_48k = 74250,  },
-	{ .tmds = 148500000, .cts_32k = 148500, .cts_44k1 = 165000, .cts_48k = 148500, },
-
-	/* End of table */
-	{ .tmds = 0,         .cts_32k = 0,      .cts_44k1 = 0,      .cts_48k = 0,      },
-};
-
 struct dw_hdmi_qp_i2c {
 	struct i2c_adapter	adap;
 
@@ -213,130 +131,6 @@ static void dw_hdmi_qp_set_cts_n(struct dw_hdmi_qp *hdmi, unsigned int cts,
 		       AUDPKT_ACR_CONTROL1);
 }
 
-static int dw_hdmi_qp_match_tmds_n_table(struct dw_hdmi_qp *hdmi,
-					 unsigned long pixel_clk,
-					 unsigned long freq)
-{
-	const struct dw_hdmi_audio_tmds_n *tmds_n = NULL;
-	int i;
-
-	for (i = 0; common_tmds_n_table[i].tmds != 0; i++) {
-		if (pixel_clk == common_tmds_n_table[i].tmds) {
-			tmds_n = &common_tmds_n_table[i];
-			break;
-		}
-	}
-
-	if (!tmds_n)
-		return -ENOENT;
-
-	switch (freq) {
-	case 32000:
-		return tmds_n->n_32k;
-	case 44100:
-	case 88200:
-	case 176400:
-		return (freq / 44100) * tmds_n->n_44k1;
-	case 48000:
-	case 96000:
-	case 192000:
-		return (freq / 48000) * tmds_n->n_48k;
-	default:
-		return -ENOENT;
-	}
-}
-
-static u32 dw_hdmi_qp_audio_math_diff(unsigned int freq, unsigned int n,
-				      unsigned int pixel_clk)
-{
-	u64 cts = mul_u32_u32(pixel_clk, n);
-
-	return do_div(cts, 128 * freq);
-}
-
-static unsigned int dw_hdmi_qp_compute_n(struct dw_hdmi_qp *hdmi,
-					 unsigned long pixel_clk,
-					 unsigned long freq)
-{
-	unsigned int min_n = DIV_ROUND_UP((128 * freq), 1500);
-	unsigned int max_n = (128 * freq) / 300;
-	unsigned int ideal_n = (128 * freq) / 1000;
-	unsigned int best_n_distance = ideal_n;
-	unsigned int best_n = 0;
-	u64 best_diff = U64_MAX;
-	int n;
-
-	/* If the ideal N could satisfy the audio math, then just take it */
-	if (dw_hdmi_qp_audio_math_diff(freq, ideal_n, pixel_clk) == 0)
-		return ideal_n;
-
-	for (n = min_n; n <= max_n; n++) {
-		u64 diff = dw_hdmi_qp_audio_math_diff(freq, n, pixel_clk);
-
-		if (diff < best_diff ||
-		    (diff == best_diff && abs(n - ideal_n) < best_n_distance)) {
-			best_n = n;
-			best_diff = diff;
-			best_n_distance = abs(best_n - ideal_n);
-		}
-
-		/*
-		 * The best N already satisfy the audio math, and also be
-		 * the closest value to ideal N, so just cut the loop.
-		 */
-		if (best_diff == 0 && (abs(n - ideal_n) > best_n_distance))
-			break;
-	}
-
-	return best_n;
-}
-
-static unsigned int dw_hdmi_qp_find_n(struct dw_hdmi_qp *hdmi, unsigned long pixel_clk,
-				      unsigned long sample_rate)
-{
-	int n = dw_hdmi_qp_match_tmds_n_table(hdmi, pixel_clk, sample_rate);
-
-	if (n > 0)
-		return n;
-
-	dev_warn(hdmi->dev, "Rate %lu missing; compute N dynamically\n",
-		 pixel_clk);
-
-	return dw_hdmi_qp_compute_n(hdmi, pixel_clk, sample_rate);
-}
-
-static unsigned int dw_hdmi_qp_find_cts(struct dw_hdmi_qp *hdmi, unsigned long pixel_clk,
-					unsigned long sample_rate)
-{
-	const struct dw_hdmi_audio_tmds_cts *tmds_cts = NULL;
-	int i;
-
-	for (i = 0; common_tmds_cts_table[i].tmds != 0; i++) {
-		if (pixel_clk == common_tmds_cts_table[i].tmds) {
-			tmds_cts = &common_tmds_cts_table[i];
-			break;
-		}
-	}
-
-	if (!tmds_cts)
-		return 0;
-
-	switch (sample_rate) {
-	case 32000:
-		return tmds_cts->cts_32k;
-	case 44100:
-	case 88200:
-	case 176400:
-		return tmds_cts->cts_44k1;
-	case 48000:
-	case 96000:
-	case 192000:
-		return tmds_cts->cts_48k;
-	default:
-		return -ENOENT;
-	}
-}
-
 static void dw_hdmi_qp_set_audio_interface(struct dw_hdmi_qp *hdmi,
 					   struct hdmi_codec_daifmt *fmt,
 					   struct hdmi_codec_params *hparms)
@@ -456,8 +250,7 @@ static void dw_hdmi_qp_set_sample_rate(struct dw_hdmi_qp *hdmi, unsigned long lo
 {
 	unsigned int n, cts;
 
-	n = dw_hdmi_qp_find_n(hdmi, tmds_char_rate, sample_rate);
-	cts = dw_hdmi_qp_find_cts(hdmi, tmds_char_rate, sample_rate);
+	drm_hdmi_acr_get_n_cts(tmds_char_rate, sample_rate, &n, &cts);
 
 	dw_hdmi_qp_set_cts_n(hdmi, cts, n);
 }
-- 
2.53.0

