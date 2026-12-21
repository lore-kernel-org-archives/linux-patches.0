Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874815;
	b=oeecQH8x7NPNEIOVQe5pQjALUgPulzylKUJ0DQiMdXQGJnfHfutKwwmKU0wlRR6EK26x
	 CWU1/rqoyIYk0aJsiJa8MFIlMki52N/hrWq5XBhM8fJXXLYs1GujNI36a403veMul6O2z
	 YGxQpSPaxQbuvABZ8EJ8ZxaaPbmmpqY6dRi1UMhXRywVJrUWjUCC1Kqa1irr2BjvMGh1d
	 01em1ECUoMuXOJPxJwwQxSEWs1RzeQ5O7QMgZQHG0VPi5xmzCL19ml7+AI/6Jx3EcOz+o
	 q/wPUod+qmzeMoKy8hU2Xps61S7yQZ1/00deZykzBa7hz55jkHNmaRqGfb2+9ADTTRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=hMa+8NlSWQkTKYadpZ5SqlXQGTAp49Rg0OFji46xxO8=;
	b=G9f5uqeDLY/3tkakU0A4Y6yqpF6PdSAWtyHvd4Fk9vGFgL+KZQ4Cp61NV633YMQLkA9L
	 KRZeS5y1rNze+0h9aZA78tFJYYiFrcHsZLO6dbjDcdvvqvBRItRqHrYaNoLeKeTyhdCJp
	 NPizTPzEXxbVrMnA1rUiD2e4/o8c/dHaU+ABcLA3rrpZBf7EIEzBOJV9uWmNToWXHo+II
	 HG5wj4nx8pF6ePeIRrPigxV0mhhbQwXg4+sBVHNy/Jin5bdSmK/RAZjkbC7TW+hF7qkBN
	 qhNFmFrjiRePEjSU7G7vR/nnBWgYkrR3H0Yd6nu/kr5JnCSCinuGk4k5q5+APb9eh6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmiHbJTN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085DD6084240;
	Mon, 21 Dec 2026 17:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmiHbJTN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502421F000D9;
	Mon, 21 Dec 2026 17:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874814;
	bh=hMa+8NlSWQkTKYadpZ5SqlXQGTAp49Rg0OFji46xxO8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BmiHbJTNtL514ZzYE8nj1Kpcp5janVlaf7XTXdxce/H/LdZ3YJaxqGwbFArhwkpMr
	 CO+FwVT1fKP6L2+5HZBvjWX+iEctka2m59Cmwh8PXrNJXsL1PgKPJEuZEqamZfd9lV
	 9ydkkdLiE6kLHfqJ5oBQCKmDLhLIo1O1aZCtRs3rqcgm/nPFIgVlHq+ItOBXcUxId6
	 /ieb+5zg2YR7g7TIdi5YFgpnY6xpo6Oom9IuOm+2dSN1F6VB++gT19yjCmyab6vl7P
	 C4RSbodh660EbfczNvvhXXZIcuI25MLZiYvVg+NOoD88rGS5TjmFe0zpTnIbIrt1n7
	 v3z8F5c2uQG4g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Maud Spierings <maud_spierings@hotmail.com>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	=?UTF-8?q?Robin=20R=C3=A4ber?= <robin.raebi@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/display: bridge_connector: Use cached connector status in .get_modes()
Date: Mon, 21 Dec 2026 12:03:10 -0500
Message-ID: <20261221171316.1184659-875-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

[ Upstream commit 4cf0eae2fc53b6933fe930450b46b20b0cfac4f2 ]

Replace the active drm_bridge_connector_detect() call in get_modes()
with a read of the already-cached connector->status.

The .get_modes() callback is only invoked from
drm_helper_probe_single_connector_modes(), which has already retrieved
the connector status.  Calling detect again is redundant and triggers a
duplicate hotplug event.  This is also a prerequisite for switching to
the .detect_ctx() hook, which requires a drm_modeset_acquire_ctx not
available in the .get_modes() path.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Tested-by: Maud Spierings <maud_spierings@hotmail.com>
Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS, Rock 5B
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588 Orange Pi 5 Plus, dual HDMI
Tested-by: Robin Räber <robin.raebi@gmail.com>
Link: https://patch.msgid.link/20260901-dw-hdmi-qp-scramb-v11-17-bc12954a0688@collabora.com
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `4cf0eae2fc53b` to the checked-out **v7.3.6** tree. On an
ordinary mode probe, DRM has already determined whether the display is
connected. The EDID helper detects it again, which repeats bridge
hotplug callbacks. On the in-tree Lontium LT9611UXC driver, that means
another EDID read and another HDMI-audio plug notification. The patch
removes that second call, applies cleanly, and compiles against this
checkout. [Bridge connector](/home/sasha/linux-
cve/drivers/gpu/drm/display/drm_bridge_connector.c:325) · [LT9611UXC
callback](/home/sasha/linux-cve/drivers/gpu/drm/bridge/lontium-
lt9611uxc.c:430)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identified the subsystem as `drm/display:
  bridge_connector`, the action as `Use`, and the intent as using the
  connector status already established for the current mode probe.
- **1.2 Record:** The upstream commit contains these trailers, including
  the hardware annotations. It contains no `Fixes`, `Reported-by`,
  `Acked-by`, or stable `Cc` trailer.

  | Trailer | Value |
  |---|---|
  | `Reviewed-by` | Dmitry Baryshkov
  \<dmitry.baryshkov@oss.qualcomm.com\> |
  | `Tested-by` | Maud Spierings \<maud_spierings@hotmail.com\> |
  | `Tested-by` | Diederik de Haas \<diederik@cknow-tech.com\> —
  NanoPC-T6 LTS, Rock 5B |
  | `Tested-by` | Igor Paunovic \<royalnet026@gmail.com\> — RK3588
  Orange Pi 5 Plus, dual HDMI |
  | `Tested-by` | Robin Räber \<robin.raebi@gmail.com\> |
  | `Link` | [Original patch
  submission](https://patch.msgid.link/20260901-dw-hdmi-qp-
  scramb-v11-17-bc12954a0688@collabora.com) |
  | `Signed-off-by` | Cristian Ciocaltea
  \<cristian.ciocaltea@collabora.com\> |

- **1.3 Record:** The author describes duplicate hotplug handling within
  one probe. The body also explains that the later `.detect_ctx()`
  callback needs an acquire context unavailable to `.get_modes()`. It
  gives no affected version, crash trace, or standalone hardware
  reproduction.
- **1.4 Record:** There is a standalone correctness fix behind the
  neutral subject. Reading the local detect function confirmed that it
  calls each participating bridge’s `.hpd_notify()` callback when a
  detection bridge exists. The side effect is observable in driver code.
  [Detect implementation](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_bridge_connector.c:212)

### Phase 2 — Diff

- **2.1 Record:** `git show --stat --patch` found one hunk in one file,
  `drivers/gpu/drm/display/drm_bridge_connector.c`, with **one insertion
  and three deletions**. The only modified function is
  `drm_bridge_connector_get_modes_edid()`.
- **2.2 Record:** Previously the helper called
  `drm_bridge_connector_detect(connector, false)` and tested its return
  value. The replacement tests `connector->status`. A connected status
  proceeds to EDID read, validation, and mode enumeration. Other
  statuses take the existing `no_edid` path. [Changed
  function](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_bridge_connector.c:325)
- **2.3 Record:** The bug is repeated execution of a callback with side
  effects. The local detect routine broadcasts the result down the
  bridge chain. The explicit DRM userspace hotplug call is in a separate
  HPD handler. The code establishes duplicate **bridge callbacks** on
  this probe path. I found no evidence that this call alone emits two
  userspace hotplug uevents. [Notification and HPD
  paths](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_bridge_connector.c:143)
- **2.4 Record:** The cached read is valid for the current probe. The
  probe helper checks that `mode_config.mutex` is held, acquires
  `connection_mutex`, and assigns the detected or forced status before
  enumerating modes. The connector definition identifies
  `mode_config.mutex` as the lock protecting `status`. The forced-on
  case is the material behavior difference discussed in phase 8. [Probe
  helper](/home/sasha/linux-cve/drivers/gpu/drm/drm_probe_helper.c:559)
  · [Status field](/home/sasha/linux-
  cve/include/drm/drm_connector.h:2211)

### Phase 3 — Git history

- **3.1 Record:** Line-limited `git blame` traced both the EDID helper’s
  second detect and the detect routine’s bridge notification to
  `5e20bdf3d3ded`, *drm: Add helper to create a connector for a chain of
  bridges*. I verified both calls in the original file. Ancestry checks
  placed the introduction after v5.6 and by v5.7-rc1, and confirmed it
  is an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. The original commit and
  its local ancestry were verified independently through blame and `git
  merge-base --is-ancestor`.
- **3.3 Record:** The last 20 local file commits include
  `3c05e956b85e7`, which changed how the chain chooses its EDID or modes
  provider. The second detect is still present. Upstream file history
  places the candidate immediately before `a23d96ee6afbe`, the
  `.detect_ctx()` conversion.
- **3.4 Record:** Path-limited author history showed repeated DRM bridge
  contributions from Cristian Ciocaltea, including DW HDMI QP audio and
  InfoFrame changes. The local bridge-maintainer entry names Andrzej
  Hajda, Neil Armstrong, and Robert Foss.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:8738)
- **3.5 Record:** Comparing the two upstream diffs established the
  dependency direction. `a23d96ee6afbe` removes the old detect function.
  This candidate removes its direct caller and uses a field already
  present in v7.3.6. It can stand alone.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` found the patch ID, but the broad lookup and
  `-a` timed out amid archive errors. `b4 dig -w`, direct `b4 mbox`
  retrieval, and a patch-ID comparison recovered the evidence. The cover
  letter traces the series from v1 to v11. This change became a separate
  patch in v5, and its patch ID is identical in every revision from v5
  through the committed v11. Dmitry Baryshkov reviewed it in v5. I found
  no objection specific to this hunk or later replacement in the
  searches performed. [Cover
  letter](https://lore.kernel.org/all/20260901-dw-hdmi-qp-
  scramb-v11-0-bc12954a0688@collabora.com/) · [Dmitry’s review](https://
  lore.kernel.org/all/4zvprx4mytr22ylibmoj2rsrjzkrnnuumucohodrl75cwntxcj
  @5wixqw74n6cs/)
- **4.2 Record:** `b4 dig -w` confirmed all three listed bridge
  maintainers, original helper author Laurent Pinchart, reviewer Dmitry
  Baryshkov, and `dri-devel` received the submission. [Original
  submission](https://lore.kernel.org/all/20260901-dw-hdmi-qp-
  scramb-v11-17-bc12954a0688@collabora.com/)
- **4.3 Record:** In the retrieved 123-message v11 thread, Igor Paunovic
  reported 119–194 detect/modeset cycles per hour with a standby Sony
  display on his prior stack and none during 20 minutes with the full
  series. He explicitly left attribution open. The local DW HDMI QP
  driver advertises `DRM_BRIDGE_OP_HDMI`, which sends mode enumeration
  down a branch that bypasses this hunk. I did not count the reported
  storm, desktop stutter, or audio panic as effects fixed by this
  commit. The number of users affected by this hunk alone is unverified.
  [Tester’s report](https://lore.kernel.org/all/20260902152838.5771-1-
  royalnet026@gmail.com/) · [DW HDMI QP flags](/home/sasha/linux-
  cve/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c:1323)
- **4.4 Record:** This was patch **17/74** of the HDMI 2.0 series. Patch
  18 changes the connector detection hook. Neither that conversion nor
  the scrambling support is needed to remove the duplicate callback in
  v7.3.6. [Patch 18](https://lore.kernel.org/all/20260901-dw-hdmi-qp-
  scramb-v11-18-bc12954a0688@collabora.com/)
- **4.5 Record:** Direct web requests and initial `lei` queries
  encountered archive errors. Subsequent scoped `lei` searches of the
  stable list by subject terms and by helper name plus `hotplug`
  completed with no hits. I found no stable-specific nomination or
  objection in the retrieved discussion.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** Hunk inspection identified
  `drm_bridge_connector_get_modes_edid()` as the sole changed function.
  Semcode was unavailable, so I traced the local source with `git grep`
  and inspected the callback tables.
- **5.2 Record:** The sole direct caller is
  `drm_bridge_connector_get_modes()`. It selects this helper when the
  chain has an EDID provider and has passed the earlier `bridge_hdmi`
  branch. The connector helper table registers it through `.get_modes`,
  dispatched by `drm_helper_probe_get_modes()`. [Bridge
  dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_bridge_connector.c:353) · [Probe
  dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_probe_helper.c:420)
- **5.3 Record:** The removed call performs bridge detection and
  notification. The remaining calls read and validate the EDID, update
  connector information, add modes, and free the EDID. The error path
  clears the connector’s EDID and returns zero. [EDID
  helper](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_bridge_connector.c:325)
- **5.4 Record:** `DRM_IOCTL_MODE_GETCONNECTOR` reaches `.fill_modes()`
  when the caller is the current DRM master and requests a probe with
  `count_modes == 0`. The bridge’s `.fill_modes` is
  `drm_helper_probe_single_connector_modes()`, which stores status
  before calling `.get_modes()`. A non-master request through this ioctl
  is read-only. Kernel DRM-client probing and connector sysfs reprobes
  also call `.fill_modes()`. [Ioctl](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_connector.c:3543) · [Kernel
  client](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_client_modeset.c:867) ·
  [Sysfs](/home/sasha/linux-cve/drivers/gpu/drm/drm_sysfs.c:188)
- **5.5 Record:** The sibling HDMI branch adds modes from EDID already
  collected during detection. The generic
  `drm_connector_helper_get_modes()` also reads EDID without repeating
  connector detection. Searching `.hpd_notify` implementations
  identified the LT9611UXC as a concrete driver on which the duplicate
  call does hardware work. [Generic helper](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_probe_helper.c:1202) · [Lontium
  callback](/home/sasha/linux-cve/drivers/gpu/drm/bridge/lontium-
  lt9611uxc.c:430)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, `HEAD` is
  `1a0388846138e`, and the Makefile agrees. The original second detect
  is present at line 332. [Local source](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_bridge_connector.c:332)
- **6.2 Record:** `git apply --check --verbose` accepted the upstream
  diff with a three-line offset and no edits. I applied it to a
  temporary copy and compiled `drm_bridge_connector.o` against the
  configured v7.3.6 checkout. Kbuild produced an x86-64 object. I did
  not run a hardware test.
- **6.3 Record:** Ancestry, path-limited history searches, and
  inspection of the local function found no equivalent fix. The tracked
  source matched `HEAD` after the checks.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — the affected code is shared DRM
  display-bridge connector infrastructure. Its reach is limited to
  display pipelines using the relevant EDID branch. [Bridge connector
  dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_bridge_connector.c:353)
- **7.2 Record:** The last 20 commits under `drivers/gpu/drm/display`
  showed active DP, HDMI and connector work. Blame independently
  established that this particular call pattern dates to the original
  bridge connector helper.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is driver- and configuration-
  specific. The LT9611UXC advertises `DETECT`, `EDID`, and `HDMI_AUDIO`
  and implements `.hpd_notify`. One in-tree hardware example is the
  Qualcomm RB5 board, whose device tree connects this bridge to MSM DSI.
  [Driver flags](/home/sasha/linux-cve/drivers/gpu/drm/bridge/lontium-
  lt9611uxc.c:839) · [RB5 device tree](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/qrb5165-rb5.dts:577) · [MSM connector
  setup](/home/sasha/linux-
  cve/drivers/gpu/drm/msm/dsi/dsi_manager.c:487)
- **8.2 Record:** A normal full probe of a connected display on such a
  chain is sufficient. No timing race is required. The userspace ioctl
  trigger requires DRM-master access.
- **8.3 Record:** **MEDIUM** on the verified path. The connected
  LT9611UXC callback reads EDID and reports audio plugged. Its EDID-
  ready wait has a 500 ms timeout, so the redundant callback can incur
  an additional wait during a synchronous probe. The audio helper also
  invokes a registered plug callback even when the reported state is the
  same. The timeout is a code-level bound, not a measured delay. [EDID
  wait](/home/sasha/linux-cve/drivers/gpu/drm/bridge/lontium-
  lt9611uxc.c:380) · [Audio notification](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_hdmi_audio_helper.c:115)
- **8.4 Record:** **Moderate benefit, low regression risk.** The
  ordinary path eliminates a repeated hardware operation and
  notification. Forced-on probing deserves separate attention: the core
  sets `connected` without calling detect, so the patch makes the EDID
  helper honor that forced status and removes the only detect-side
  notification from that probe. The remaining EDID validation handles a
  failed read. Forced-on behavior on hardware remains unverified. [Force
  handling](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_probe_helper.c:588) · [Bridge force
  callback](/home/sasha/linux-
  cve/drivers/gpu/drm/display/drm_bridge_connector.c:244)

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the reachable
  duplicate callback, its concrete I/O and audio effects, and the
  successful standalone application and build. The main limitations are
  the forced-on behavior change and the absence of an isolated hardware
  test. The decision does not depend on attributing any whole-series
  result to this patch.
- **9.2 Record:** I checked the six requested criteria against the local
  stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Status assignment precedes use
  under the documented locking. The change was reviewed, carries
  hardware test reports from the series, and compiled locally. |
  | Fixes a real bug | PASS | One ordinary probe can issue the same
  bridge notification twice. |
  | Important issue | PASS | Duplicate hardware I/O, a possible
  additional EDID timeout, and repeated audio notification in a
  userspace-requested probe constitute a concrete driver correctness
  issue. |
  | Small and contained | PASS | One function, one insertion, three
  deletions. |
  | No new feature or API | PASS | Uses the existing connector status
  field and callback interfaces. |
  | Applies to this tree | PASS | Clean dry-run application and
  successful compilation against v7.3.6. |

- **9.3 Record:** No exception category is needed. This is an ordinary
  runtime bug fix.
- **9.4 Record:** The verified benefit on the local EDID bridge path
  justifies taking this commit independently of the HDMI 2.0 series.

**YES**

 drivers/gpu/drm/display/drm_bridge_connector.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index 8b54069fa53a4..419b1bb38a908 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -325,12 +325,10 @@ static const struct drm_connector_funcs drm_bridge_connector_funcs = {
 static int drm_bridge_connector_get_modes_edid(struct drm_connector *connector,
 					       struct drm_bridge *bridge)
 {
-	enum drm_connector_status status;
 	const struct drm_edid *drm_edid;
 	int n;
 
-	status = drm_bridge_connector_detect(connector, false);
-	if (status != connector_status_connected)
+	if (connector->status != connector_status_connected)
 		goto no_edid;
 
 	drm_edid = drm_bridge_edid_read(bridge, connector);
-- 
2.53.0

