Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874297;
	b=xQa4b+DU7RmwCT+L3C69OQr0Pi/JWN00Ce3dDqf7a4OXFMLMWTxm8Y8jNMHqukaC/l+x
	 9Di1vb8CXbQa0YUngPYXa3/eAdAQ+eHKInSxaion8jD9tMRq4qa+FUANfOi+R0RKZ1My1
	 54EbTGcIlFMjPrX6PyBlxB37R3+bnVcKy7CqNii4KEBCJ3kiDUpR+7TDg/DNHjLeHj+Lg
	 ojsBza6dzbKMd+wDCBStbL5nQVXBGIW59Ca+zE9yrMOZBewp1gN9caEijiViWDE7OG+a2
	 UoyX4grVA/EAx5TkeYTJeg3LW3qTI1kZ1sQ9a6KaSuaw/DmUvCeEG4GUszPm8i9rw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pihZGv4br+tQIMxCKj0vuAYfzzdhtwDqpuezRTap73U=;
	b=F6+0YkqpxdHZ+QPVBgP80oU5DXUkv4m1k1jv6JRZPf0PAsygdIci0kGAJ7KwRvO40HK1
	 58v915a0+x9hFuD6mHx30AsYmDxtBwL/4gHSUpiep4HzBYIoKasK+CVT1ZBywCiuZEH54
	 7zDiPftsAHicJtEmiJCa/t+kGKfLJAyTcTCFyWTpvAdhh/ZnHF12pfr3jDRLdkMvrTMXA
	 rFyIqGpYB2+YEO6fEN1Gx75O5ytBdfGWS0J9nzbbnhldyd2GyeJ4/j/oapqkqQgUk9NEB
	 9vU3+rXXMwU1l06pXLcYrox0Mv1QZl1awts6dae9DwG/qG389+3rM6zhXVVQ/wnl2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNgmTrlJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390E0606A665;
	Mon, 21 Dec 2026 17:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNgmTrlJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034DE1F000E7;
	Mon, 21 Dec 2026 17:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874296;
	bh=pihZGv4br+tQIMxCKj0vuAYfzzdhtwDqpuezRTap73U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LNgmTrlJPiv0Y8nVPgwzk7bfm0K0wTRZTe8S27U+ZT9bgFSKF/F3WRYrRnpyaaGZ/
	 Y5iUCqz1hbCuTdcdOPN3HnSln/G7xUynL6UqpVPcH6OB5L+8sCViZQkNFpu8YGFsYR
	 pDHtf3Lf6sXopp2vyE037waMT44EiCZe/1u8lgg4CUYOphVvTWMzvnGZSy/1dWojih
	 NUf8ZiCMsR/8ZrzkSNq6LiJEDW4mLPkURcJtH04PDvX2qXBBgixBfEMJ5jIE0DzTXd
	 Ysos8q823lKwpPA8KXDUIS24YewPsZdDmwVNptjR5IVtiBKPMcDn2Np2JcoyA0Uudr
	 92BHHmjWwUrWw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fangzhi Zuo <jerry.zuo@amd.com>,
	Roman Li <roman.li@amd.com>,
	Chenyu Chen <chen-yu.chen@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Force DSC to 8bpp for SST DP tunneling over USB4
Date: Mon, 21 Dec 2026 11:58:21 -0500
Message-ID: <20261221171316.1184659-586-sashal@kernel.org>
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

From: Fangzhi Zuo <jerry.zuo@amd.com>

[ Upstream commit c30b9813bce1d9e2361dc80ef40208b045bde8ca ]

A 4K144 display attached through a USB4 (Thunderbolt) dock does not light
up on DCN4.2.  The native DP link bandwidth reported for the sink is far
larger than the USB4 tunnel can carry, so DSC is sized to the link and the
resulting stream overflows the tunnel's granted bandwidth.  The bandwidth
allocation request fails and the display stays dark.

When the endpoint is a USB4 DPIA with BW allocation enabled, force DSC and
cap the target to 8 bpp in SST mode. This keeps the compressed stream within
the tunnel budget and reserves headroom for other DP tunnels
sharing the same host router.

Reviewed-by: Roman Li <roman.li@amd.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `c30b9813bce1` to the checked-out **v7.3.6** tree. Its AMD
display driver enables USB4 bandwidth allocation on DCN4.2, yet its
single-stream DisplayPort path still chooses compression using the
native DP link bandwidth. AMD reported that this leaves a dock-connected
4K 144 Hz display dark. The six-line fix applies cleanly and works
independently of the adjacent MST patch. [Original
patch](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150989.html)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `drm/amd/display` · **Force** · Enable Display Stream
Compression (DSC) and cap its target at 8 bits per pixel for single-
stream transport (SST) over a bandwidth-managed USB4 tunnel. |
| 1.2 Tags | `Reviewed-by: Roman Li <roman.li@amd.com>` · `Signed-off-
by: Fangzhi Zuo <jerry.zuo@amd.com>` · `Signed-off-by: Chenyu Chen
<chen-yu.chen@amd.com>` · `Tested-by: Daniel Wheeler
<daniel.wheeler@amd.com>` · `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. These are all the trailers. |
| 1.3 Body | The author reports a dark 4K 144 Hz display on DCN4.2
through a USB4/Thunderbolt dock. The stream sized for the native DP link
exceeds the tunnel grant, and the allocation request fails. The report
identifies the hardware generation but gives no kernel release,
bandwidth measurements, or stack trace. |
| 1.4 Hidden fix | The subject describes a policy change. The body
identifies the concrete failure it corrects during ordinary display use.
|

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk, **6 additions, 0 deletions**, in
`apply_dsc_policy_for_stream()` in
[amdgpu_dm_connector.c](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:1266). |
| 2.2 Before and after | Previously, the helper took its target-bpp
override from the connector and passed the DP link bandwidth to the DSC
calculator. The patch keeps that calculation and, for a USB4 DPIA whose
`bw_alloc_enabled` flag is set, sets the per-stream maximum to `8 * 16`
and `force_dsc_when_not_needed` to `true`. This affects normal stream
setup. |
| 2.3 Mechanism | This is a bandwidth-accounting mismatch. When the
native link can carry the uncompressed timing, the calculator can leave
DSC off. When compression is needed, it can choose a higher bitrate than
the tunnel can carry. The two assignments address those two cases. [DSC
target selection](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c:1530) |
| 2.4 Quality and risk | The caller requires a DSC-capable sink and
honors an explicit DSC disable. The calculator still checks encoder and
decoder capabilities. The trade-off is that a qualifying tunnel with
ample bandwidth can also get compression at the lower target. The code
uses a fixed ceiling, so it cannot guarantee that every possible tunnel
grant will suffice. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `0e967e086e75` moved the helper into the connector file.
Blame in its former location traces the native-link calculation to
`998b7ad2efd4`, present by v5.14. The relevant hardware enablement came
later. `a6713b890c79` enabled DCN4.2 USB4 bandwidth allocation and
`bd096a56da7c` added its display resources. Both first appear in the
v7.1 release lineage. The first observed failing kernel is unverified. |
| 3.2 Fixes target | No `Fixes:` trailer. The attribution above comes
from blame, the original changes, and release ancestry. |
| 3.3 Related history | `c96d79332efa` added the local null-link guard.
The candidate’s parent, `cd53dcd2a7d7`, fixes the separate MST bandwidth
calculation. A later change, `0d7ee3341609`, extends the cap to tunnels
with allocation disabled and explicitly preserves this candidate’s
behavior when allocation is enabled. [Follow-up commit](https://linux.go
oglesource.com/linux/kernel/git/torvalds/linux.git/+/0d7ee3341609151ceb6
071e85e102e9b1806b6dc) |
| 3.4 Author | Fangzhi Zuo authored the earlier SST policy refactor,
this fix, and its MST companion. Local history also shows other DSC
fixes from Zuo. `MAINTAINERS` lists Harry Wentland and Leo Li for AMD
Display Core and Alex Deucher for AMDGPU. |
| 3.5 Prerequisites | The endpoint type, allocation flag, both DSC
options, and their consumers exist in v7.3.6. The MST companion changes
a different function in a different file. The SST fix stands alone. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig`, `-a`, and `-w` returned
archive errors. I recovered the original message from a lore mirror and
verified that its patch ID matches the commit. The AMD-GFX subject
search returned one posting, dated September 8, 2026. The archived
thread shows no direct reply to patch 36, NAK, or requested revision.
[Original message and thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20260908113338.2433445-37-chen-yu.chen@amd.com/) |
| 4.2 Review and testing | The original went to `amd-gfx`, with both
Display Core maintainers, reviewer Roman Li, and tester Daniel Wheeler
copied. Wheeler reported series testing on four systems, including 4K
144 Hz SST DSC and USB4 dock configurations. The report lists those
cases separately, so it does not establish a retest of the precise
failing combination. [Series test report](https://mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151294.html) |
| 4.3 Bug report | The author’s submission documents the failure. There
is no separate `Reported-by:` or `Link:` trailer. I could not establish
an independent report or affected-user count. |
| 4.4 Series | This was patch **36/66**. Patch **35/66** handles docks
that fan out through an internal MST hub, whose DSC policy is computed
separately. [MST companion](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg150910.html) |
| 4.5 Stable discussion | The stable archive mirror returned no matches
for the subject fragment or commit ID. A broader symptom search hit an
anti-bot page. I found no verified stable nomination or objection in the
material reviewed. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `apply_dsc_policy_for_stream()` is the only
modified function. |
| 5.2 Callers | Its sole direct caller is `create_stream_for_sink()`,
under `CONFIG_DRM_AMD_DC_FP`. Connector mode validation and AMD’s atomic
modeset check both reach stream creation. [Caller and capability
guard](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:1585) |
| 5.3 Callees | `dc_link_get_link_cap()` supplies the preferred or
verified DP link settings. On direct SST DP, `dc_dsc_compute_config()`
uses the options and sets a valid target before the caller marks the
stream compressed. The later USB4 allocation path computes its request
from the resulting stream timing, including DSC bits per pixel. [DSC
calculation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c:1992) · [USB4
allocation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/link_dpms.c:2360) |
| 5.4 Reachability | A DRM atomic modeset reaches
`amdgpu_dm_atomic_check()` → `dm_update_crtc_state()` →
`amdgpu_dm_create_validate_stream_for_sink()` →
`create_stream_for_sink()` → the changed helper. `DRM_IOCTL_MODE_ATOMIC`
requires DRM master access. Ordinary display configuration by a
compositor is sufficient. |
| 5.5 Similar code | The eDP helper already uses `8 * 16` for its own
target policy. MST computes its range separately in
`compute_mst_dsc_configs_for_link()`. Neither supplies the missing USB4
SST policy. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. Local DCN4.2 initialization enables USB4 allocation
support. Link detection can set `bw_alloc_enabled`, and the SST helper
still passes native-link bandwidth without the tunnel override.
[Platform enablement](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:605) · [Allocation
flag](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia_bw.c:228)
|
| 6.2 Clean application | `git apply --check --index --verbose`
succeeded at line 1289 with a 22-line offset. The whitespace check also
passed. No backport edits are needed. |
| 6.3 Equivalent fix | Local source inspection and path-limited history
found no equivalent SST override. The local tunnel validator can reject
an oversized request, but that happens after stream sizing. [Tunnel
validation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/link_validation.c:720) |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, driver-specific. The affected path
controls whether an AMD-connected external display can operate at the
requested mode. |
| 7.2 Activity | The latest 20 local AMD display changes include DCN4.2,
connector, and stream-validation fixes. The relevant policy and platform
support are present in the checkout. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | AMD Display Core users with a DSC-capable SST display
behind a USB4 DPIA operating in bandwidth-allocation mode. DCN4.2 is the
reported platform. |
| 8.2 Trigger | Requesting a mode whose selected stream bandwidth
exceeds the tunnel budget. The documented example is 4K at 144 Hz
through a dock. It occurs in mode selection and allocation. Frequency
across devices is unverified. |
| 8.3 Severity | **HIGH for the affected configuration.** The requested
mode produces no usable display output. The evidence establishes a
display failure, with no reported system crash or data loss. |
| 8.4 Balance | **High benefit for affected users, low regression
risk.** Six guarded lines restore a usable output in the reported case.
The main cost is potentially unnecessary compression on other qualifying
tunnels. |

### Phase 9 — Decision

**9.1 Record:** The strongest evidence for backporting is the reported
loss of display output, the reachable local code path, the matching
reviewed patch, the series test report, and the clean application. The
main reservation is the fixed 8 bpp policy. The exact failing hardware
combination was not independently tested in this checkout.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** — both options have the
required effect in the local calculator. The commit carries a tester’s
sign-off backed by a public series test report. |
| 2. Fixes a real user-visible bug | **PASS** — AMD documented a dark
dock-connected display. |
| 3. Important issue | **PASS** — loss of the requested display output
is a significant hardware compatibility failure. |
| 4. Small and contained | **PASS** — six additions in one existing
helper. |
| 5. No new feature or API | **PASS** — the patch sets two existing,
internal per-stream options. |
| 6. Applies to this tree | **PASS** — indexed dry-run application
succeeded against v7.3.6. |

**9.3 Record:** Hardware-specific workaround for an existing supported
display path, consistent with the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

**9.4 Record:** Take the SST fix as written for this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject against the upstream Git ref and read
the commit body, author, parent, and complete trailers with `git show`.
Confirmed upstream ancestry. |
| 2 | Inspected the diff, `--numstat`, surrounding connector branches,
DSC defaults, target selection, and capability checks. Confirmed one
guarded hunk and both policy effects. |
| 3 | Blamed the helper before and after its file move, inspected the
platform enablement commits, tested release ancestry, and searched path-
limited file and author history. Read both the MST companion and later
USB4 follow-up. |
| 4 | Tried all three `b4 dig` modes and retried through a mirror. After
the lookup errors, fetched the raw message, checked its recipients, and
matched its `git patch-id --stable` value,
`6a4afbc48a88a88f37d9b27a955e635b3cd433b8`. Checked the thread, series
test reply, AMD-GFX search, and stable archive searches. |
| 5 | Traced the connector and atomic callers, DRM access check, DSC
calculator, USB4 bandwidth request, and sibling eDP/MST policies in the
local sources. |
| 6 | Checked `HEAD`, the Makefile version, DCN4.2 initialization,
allocation-flag assignment, local source and history, ancestry, and dry-
run patch application. Confirmed the original hunk fits without
modification. |
| 7 | Read the Display Core and AMDGPU `MAINTAINERS` entries and the
latest 20 path-limited display commits. |
| 8 | Cross-checked the reported symptom against local router-budget
validation and stream bandwidth calculation. The local `.config`
disables AMDGPU. I did not build or run the fix on the affected
hardware. |
| 9 | Compared the findings with `Documentation/process/stable-kernel-
rules.rst`. The exact first failing release, number of affected users,
and a before/after test on the specific dock remain unverified. |

**YES**

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index a2dd197eee53a..646be46bae724 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -1294,6 +1294,12 @@ static void apply_dsc_policy_for_stream(struct amdgpu_dm_connector *aconnector,
 	link_bandwidth_kbps = dc_link_bandwidth_kbps(aconnector->dc_link,
 							dc_link_get_link_cap(aconnector->dc_link));
 
+	if (aconnector->dc_link->ep_type == DISPLAY_ENDPOINT_USB4_DPIA &&
+	    aconnector->dc_link->dpia_bw_alloc_config.bw_alloc_enabled) {
+		dsc_options.max_target_bpp_limit_override_x16 = 8 * 16;
+		dsc_options.force_dsc_when_not_needed = true;
+	}
+
 	/* Set DSC policy according to dsc_clock_en */
 	dc_dsc_policy_set_enable_dsc_when_not_needed(
 		aconnector->dsc_settings.dsc_force_enable == DSC_CLK_FORCE_ENABLE);
-- 
2.53.0

