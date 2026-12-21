Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875027;
	b=eb5HqpzZUlMZ+TFtMdyaYbnPzxujfHIce93ceX9WL4mDTpi1ZsEDHWAwl7D3im/kfKrP
	 ZYHg0y6RSHvjPHWpKxQ88oufpv3Z/jyBNeEA1KZzVk5WH8Fm6GojYhdEyur+vvfR2NBAi
	 Bag5n1X/tU7AdIlppbcAjk4RXZM9p9rxAVP6L7bH/6pqOBVnZ42V3vuD+FLXk9vkdnlN6
	 KXTHXRcYNtpSK1KEum+UG3mfTAqg4U9JdrQ6F7XT+RBA1AdgvraB31liqs+L7ZvcMZrQZ
	 dY2XSS8nZEGK+8FjQ2v9A5N+kdRUQP6vrwktlc8+1pfLh0o+uf0aUDpXNctgmzNWEfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0K/Z5p6yUEzfRWf6HCOg7a/kWlFk8TAUnZt+Wwn0efU=;
	b=kqjiog4PpYLZKJcOwYHWQPydRt22ZtSjLdaJX8SsE4XrMJLvgvsur5lsEu+PPCe+nkEX
	 +4pbrgNEolpI0zqHkff+/v/Ux0qElxBVbz1HlrpUcxJwMgS1IT1kMvOjU6iLt9tpG6BTa
	 8SqsWJBnmmFniXJS2PvYFVUywNHdRhl8CZ4kU9fgNC/GK16bdq/uPJs4V+woQ18R05dt7
	 fdaCRBG0OdEKlj6YzLML03lRkjzQ4FPMw99NRfrJuOjMSM/buluYwvOegwwCc2ATAVq4a
	 y9RvEOUWGXYCZD5RdSI46OzJasUiXlFkhJpeDVLaqtVepFfu+iFePQEUfHABNlXi+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M3tes0n/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDFF6170FA9;
	Mon, 21 Dec 2026 17:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3tes0n/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90B31F000DA;
	Mon, 21 Dec 2026 17:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875026;
	bh=0K/Z5p6yUEzfRWf6HCOg7a/kWlFk8TAUnZt+Wwn0efU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M3tes0n/aLjASKtITx4Qbti2eeG3cjlCwo2KjyX1xGuaZPaIjDsVlxz8nEACzdsq9
	 Twbf4U7A6P+YkIyVdQabyCLxovFfRWi+BE6cigjVq9HQmb/c3BBnTYZfQvSsQOpSVb
	 c4pPjXniPxba3JcndRFeuscALAQa0mfBuUS8KMovhKca9OUIFxFh3nCUBhmhf0zmUX
	 LsOBC4oxr4zKBpMvFJOdH0NV3vVCAoP2t82ouOOP/UpXE62HhB6ORbafCScuYlh5OW
	 K9M3190KeJ9lw7qCUC3f654ul00q4P/b3d7ENIEUdVUyO5Dwjo9j0i8YXiqotqhlG4
	 bHENSpGZuopcA==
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
Subject: [PATCH AUTOSEL 7.3-6.6] drm/amd/display: Force DSC to 8bpp for MST DP tunneling over USB4
Date: Mon, 21 Dec 2026 12:05:14 -0500
Message-ID: <20261221171316.1184659-999-sashal@kernel.org>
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

[ Upstream commit cd53dcd2a7d733162d8e23472d65995ca0b58902 ]

Commit "drm/amd/display: Force DSC to 8bpp for SST DP tunneling over USB4"
forces DSC and caps the target to 8 bpp for SST streams on a USB4 DPIA
link with bandwidth allocation enabled.  The MST DSC fairness path does
not honor that policy: it derives the bpp range purely from the timing's
DSC policy and picks the highest bpp the native DP link can carry, which
overflows the smaller USB4 tunnel budget on a dock that fans out via an
internal MST hub.

Apply the equivalent policy in compute_mst_dsc_configs_for_link(): when
the link is a USB4 DPIA with BW allocation enabled, force DSC on
(so the fairness pass does not leave a stream uncompressed just because
the native link looks large enough) and pin the target to the minimum
bpp (so the compressed stream fits the tunnel and reserves headroom for
the other tunnels on the same host router).

Reviewed-by: Roman Li <roman.li@amd.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `cd53dcd2a7d7` to the checked-out **Linux
v7.3.6** tree. It fixes a specific failure in AMD’s DisplayPort Multi-
Stream Transport (MST) allocator. When the native link already requires
Display Stream Compression (DSC), the allocator can spend spare link
capacity raising the bits per pixel beyond what the USB4 tunnel can
carry. In a controlled two-stream test of the local allocator, the patch
reduced both streams from 16 to 8 bpp.

**The fix is partial.** When both streams fit the native link
uncompressed, the allocator returns success before the new force setting
takes effect. I reproduced that behavior before and after the patch. The
recommendation rests on the verified improvement to the compressed path.

### Phase 1 — Commit message

- **1.1 Record:** `drm/amd/display`, action **Force**. The stated intent
  is to enable DSC and limit its target bpp for MST streams on a USB4
  DPIA link with bandwidth allocation enabled.
- **1.2 Record:** `Reviewed-by: Roman Li <roman.li@amd.com>`, `Signed-
  off-by: Fangzhi Zuo <jerry.zuo@amd.com>`, `Signed-off-by: Chenyu Chen
  <chen-yu.chen@amd.com>`, `Tested-by: Daniel Wheeler
  <daniel.wheeler@amd.com>`, `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`. These are all five trailers. The commit
  has no `Fixes`, `Reported-by`, `Acked-by`, `Link`, or stable `Cc`
  trailer.
- **1.3 Record:** The author describes a dock with an internal MST hub.
  The driver sizes streams against native DP capacity, which can exceed
  the USB4 tunnel budget. The MST submission gives no affected release,
  exact display mode, crash trace, or observed screen symptom. [Original
  patch submission](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150910.html)
- **1.4 Record:** This is an explicit hardware-interoperability fix. The
  change reduces the bandwidth demanded by existing display modes.

### Phase 2 — Diff and control flow

- **2.1 Record:** One file, one function, **8 insertions and 1
  deletion** across two Git hunks. Both edit
  `compute_mst_dsc_configs_for_link()`. [Local function](
  /home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:1308)
- **2.2 Record:** The first hunk replaces the effective connector force
  setting with `DSC_CLK_FORCE_ENABLE` for a DSC-capable sink on the
  qualifying tunnel. The second passes the policy minimum as both bounds
  of the DSC bandwidth calculation on that tunnel. Both changes run
  during normal atomic display configuration.
- **2.3 Record:** This is a bandwidth-selection error. After an initial
  `-ENOSPC`, the allocator enables compression, tries to raise bpp, then
  tries to disable compression on eligible streams. The equal bounds
  remove the ordinary DP stream’s room to raise bpp. The force setting
  excludes it from the final disable pass. The policy minimum is 8 bpp
  for RGB and 6 for YCbCr 4:2:0. [Bpp policy](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c:2100) · [Disable-pass
  eligibility](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:1160)
- **2.4 Record:** The compressed-path change is small and verifiable.
  Its principal limitation is the initial uncompressed trial. That trial
  clears `dsc_enabled`, and its success path returns before the
  compression pass. The patch also overrides an explicit debugfs force-
  disable on matching links. An explicit debugfs bpp setting still takes
  precedence when the driver programs DSC. [Early
  return](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:1407)
  · [Final bpp selection](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:975)

### Phase 3 — Git history

- **3.1 Record:** Blame and release-tag ancestry place the fairness
  allocator, `8c20a1ed9b4f`, in v5.6 and the present bpp argument
  scaling, `dad6bd779a6f`, in v5.13. USB4 bandwidth requests for MST
  streams arrived in `5f3bce13266e` in v6.8. The local DCN4.2
  enablement, `a6713b890c79`, first appears in v7.1. These establish the
  component history. The first failing hardware configuration has no
  independently verified release.
- **3.2 Record:** There is no `Fixes` target to follow. I checked the
  SST commit named in the body separately.
- **3.3 Record:** Recent local file history includes HDMI FRL
  integration, KUnit work, and MST validation fixes. Upstream
  `0371432a8f0e` added per-link tests, including expectations for the
  uncompressed early return and forced DSC after slot exhaustion. The
  candidate uses no API introduced by those tests.
- **3.4 Record:** Fangzhi Zuo is a recurring AMD display contributor.
  The path-limited author history includes DSC capability fixes and the
  companion SST change. `MAINTAINERS` lists Harry Wentland and Leo Li
  for AMD Display Core and Alex Deucher for AMDGPU. [Display
  maintainers](/home/sasha/linux-cve/MAINTAINERS:1112)
- **3.5 Record:** The SST change, `c30b9813bce1`, is a **child** of the
  MST candidate and modifies a different function. It supplies no
  prerequisite. Later commit `0d7ee3341609` extends the cap to links
  with bandwidth allocation unavailable. It retains the enabled-
  allocation policy assessed here. [Follow-up patch](https://www.mail-
  archive.com/amd-gfx@lists.freedesktop.org/msg153746.html)

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig`, `-a`, and `-w` returned server errors. I
  recovered the original email and its 68-message thread from a lore
  mirror. The posted diff and Git commit have the same patch ID,
  `c14a6b4d376004a30b5bc794e0ee37b3ee94501e`. The AMD archive returned
  one exact-subject posting, dated September 8, 2026. The thread
  contained no direct reply to patch 35, NAK, or patch-specific stable
  nomination. [Original posting](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150910.html)
- **4.2 Record:** The raw headers confirm submission to `amd-gfx`, with
  both Display Core maintainers, reviewer Roman Li, and tester Daniel
  Wheeler copied. Wheeler’s series report covers four systems and
  includes MST DSC configurations and two USB4 multi-display docks. It
  does not record the negotiated bpp for this patch’s specific case.
  [Series test report](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg151294.html)
- **4.3 Record:** I found no independent MST bug report or affected-user
  count. The companion SST report documents a dark 4K144 display. That
  observation applies to SST. [Companion submission](https://mail-
  archive.com/search?f=1&l=amd-
  gfx%40lists.freedesktop.org&o=newest&q=date%3A20260908)
- **4.4 Record:** MST was patch **35/66**, SST **36/66**. The posted
  series and commit ordering agree. The MST change builds independently.
  [Series cover letter](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150888.html)
- **4.5 Record:** Indexed searches found no stable-specific technical
  objection or nomination. Direct stable-archive queries were blocked or
  timed out, so the stable-list history is incomplete.

### Phase 5 — Code semantics

- **5.1 Record:** The sole modified function is
  `compute_mst_dsc_configs_for_link()`.
- **5.2 Record:** It has two direct local callers,
  `pre_compute_mst_dsc_configs_for_state()` during DSC prevalidation and
  `compute_mst_dsc_configs_for_state()` during atomic state validation.
  Both check for MST, a usable connector and port, DSC support, and a
  need to recompute. [State computation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:1612)
  · [Precomputation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:1682)
- **5.3 Record:** The function gets the timing policy and bandwidth
  range, assigns MST time slots, checks topology capacity, then calls
  `increase_dsc_bpp()`, `try_disable_dsc()`, and
  `set_dsc_configs_from_fairness_vars()`. The local slot divider derives
  from DP link capability. Separately, the USB4 request path sums MST
  sink requirements and clamps an oversized request to estimated tunnel
  bandwidth. [Slot divider](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:906) ·
  [MST tunnel request](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/link/link_dpms.c:2305) · [Request
  clamp](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/link/proto
  cols/link_dp_dpia_bw.c:205)
- **5.4 Record:** A userspace atomic modeset reaches DRM atomic
  checking, `amdgpu_dm_atomic_check()`, and the MST computation. The
  ioctl requires DRM master access. A display server can exercise the
  path during ordinary mode changes. [DRM ioctl
  registration](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:714) ·
  [AMDGPU atomic check](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:6522)
- **5.5 Record:** The closest sibling is the SST change, which sets a
  literal 8-bpp ceiling and `force_dsc_when_not_needed`. MST uses its
  own fairness passes and the timing-dependent minimum. The two
  implementations have different force-on behavior.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The Makefile agrees. This tree has the native-link bpp
  calculation, the USB4 endpoint type, bandwidth-allocation enablement,
  and the MST request path. [DCN4.2 enablement](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:605)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks with
  an eight-line offset. I applied the patch to a temporary copy and
  compiled the complete translation unit against the checkout’s headers
  with AMDGPU and Display Core FP enabled. `nm` confirmed the affected
  function was compiled. The checkout’s saved `.config` disables AMDGPU.
  This was an isolated object build.
- **6.3 Record:** Direct inspection and path-limited history found no
  equivalent MST tunnel cap in `HEAD`. Both the uncapped maximum and the
  default force handling are present in the target file.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, AMDGPU Display Core. The affected
  operation is display configuration for a specific graphics and dock
  topology.
- **7.2 Record:** The latest 20 local display-subsystem commits include
  active work on DCN4.2, display timing, programming, and error
  handling. The file history independently establishes the age of the
  affected allocator.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population uses AMD Display Core with
  `CONFIG_DRM_AMD_DC_FP`, a DSC-capable MST display path, and a USB4
  DPIA link with bandwidth allocation enabled.
- **8.2 Record:** The verified benefit occurs when the first
  uncompressed MST check exhausts capacity and the later fairness pass
  would otherwise raise compressed bpp beyond the tunnel budget. It is a
  deterministic allocation decision. Field frequency is unknown.
- **8.3 Record:** **HIGH for an affected display configuration.** The
  driver can configure a stream that requires more bandwidth than it can
  request for the tunnel. The author identifies this mismatch on an MST
  dock. The exact visible MST failure was not independently measured.
  [MST submission](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150910.html)
- **8.4 Record:** Benefit outweighs the localized risk. I exercised the
  original and patched allocator with two modeled RGB streams, using the
  actual fairness functions and mocked bandwidth, topology, and hardware
  services. The results below are allocator outputs.

| Controlled case | v7.3.6 | With candidate |
|---|---:|---:|
| Qualifying USB4 link, native capacity requires DSC | 16 bpp per stream
| 8 bpp per stream |
| Qualifying USB4 link, both streams fit uncompressed | Both
uncompressed | Both uncompressed |
| USB4 bandwidth allocation disabled | 16 bpp per stream | 16 bpp per
stream |
| Native DP | 16 bpp per stream | 16 bpp per stream |
| Qualifying USB4 link, DSC required, debugfs forces DSC off | `-ENOSPC`
| 8 bpp per stream |

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the verified bandwidth
  reduction on an existing hardware path, clean application, successful
  object build, subsystem review, and published dock testing. The
  substantive concerns are the uncompressed early return and the debugfs
  override. Exact MST field frequency, patch-specific hardware
  measurements, and complete stable-list history remain unverified.
- **9.2 Record:** The six requested criteria are assessed against the
  checked-out tree. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6)

| Criterion | Assessment |
|---|---|
| Obviously correct and tested | **PASS** for the compressed-path
correction. The controlled test verifies it, and AMD tested the series
on docks. The unconditional force-on claim fails its control-flow check.
|
| Fixes a real user-affecting bug | **PASS**. Native-link and tunnel
capacity are accounted for separately, and the MST submission identifies
the resulting over-budget stream. |
| Important issue | **PASS**. The bandwidth mismatch affects whether the
requested display configuration can be carried. |
| Small and contained | **PASS**. One function, +8/−1 lines. |
| No new feature or API | **PASS**. It changes policy inputs to the
existing allocator. |
| Applies to this tree | **PASS**. Both hunks applied and the patched
object compiled. |

- **9.3 Record:** This qualifies as a hardware-interoperability
  workaround for existing USB4 MST docks.
- **9.4 Record:** Backport the candidate for its compressed-path
  correction. A separate correction would be needed to enforce DSC when
  the native link initially accepts an uncompressed configuration.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched subject and blob IDs to `cd53dcd2a7d7`. Read the full Git
message and all five trailers. |
| 2 | Checked `git show --numstat`, both diff hunks, the local early
returns, policy minima, debugfs precedence, and the final DSC
programming path. |
| 3 | Used bounded blame, path-limited file and author logs, direct
commit inspection, and `git merge-base --is-ancestor` against release
tags and `HEAD`. Confirmed the relevant component history and SST
parentage. |
| 4 | Tried all three `b4 dig` forms against lore and a mirror.
Recovered the raw email and thread separately, compared patch IDs,
checked recipients, exact-subject results, series order, review, and
AMD’s test report. Stable-archive coverage remained incomplete. |
| 5 | Semcode was unavailable. Traced both callers, DRM access checks,
MST slot accounting, DSC selection, and USB4 bandwidth requests with
source searches and direct reads. |
| 6 | Verified the tag, Makefile version, and original source in `HEAD`.
Dry-ran the patch, compiled a patched temporary copy, confirmed the
function symbol, and checked that the tracked source had no diff. |
| 7 | Read the applicable `MAINTAINERS` entries, build guards, and 20
most recent subsystem commits. |
| 8 | Ran all five controlled cases against both source versions. All
ten executions met their assertions. No local dock modeset or physical
bandwidth measurement was performed. |
| 9 | Compared the verified behavior, test coverage, scope, and
limitations with the checkout’s stable rules. |

**YES**

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c  | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 7261317d4c0f4..9804050043151 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1367,6 +1367,10 @@ static int compute_mst_dsc_configs_for_link(struct drm_atomic_commit *state,
 		params[count].num_slices_v = aconnector->dsc_settings.dsc_num_slices_v;
 		params[count].bpp_overwrite = aconnector->dsc_settings.dsc_bits_per_pixel;
 		params[count].compression_possible = stream->sink->dsc_caps.dsc_dec_caps.is_dsc_supported;
+		if (params[count].compression_possible &&
+		    dc_link->ep_type == DISPLAY_ENDPOINT_USB4_DPIA &&
+		    dc_link->dpia_bw_alloc_config.bw_alloc_enabled)
+			params[count].clock_force_enable = DSC_CLK_FORCE_ENABLE;
 		dc_dsc_get_policy_for_timing(params[count].timing, 0, &dsc_policy, dc_link_get_highest_encoding_format(stream->link));
 		is_frl_endpoint_present = get_conv_frl_bw(aconnector, &frl_conv_bw_in_kbps, &frl_conv_dsc_bw_in_kbps);
 		if (stream->sink->dsc_caps.dsc_dec_caps.is_dsc_supported &&
@@ -1378,7 +1382,10 @@ static int compute_mst_dsc_configs_for_link(struct drm_atomic_commit *state,
 				stream->sink->ctx->dc->res_pool->dscs[0],
 				stream->sink->ctx->dc->debug.dsc_min_slice_height_override,
 				dsc_policy.min_target_bpp * 16,
-				dsc_policy.max_target_bpp * 16,
+				(dc_link->ep_type == DISPLAY_ENDPOINT_USB4_DPIA &&
+				 dc_link->dpia_bw_alloc_config.bw_alloc_enabled) ?
+					dsc_policy.min_target_bpp * 16 :
+					dsc_policy.max_target_bpp * 16,
 				&stream->sink->dsc_caps.dsc_dec_caps,
 				&stream->timing,
 				dc_link_get_highest_encoding_format(dc_link),
-- 
2.53.0

