Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874001;
	b=U39F6CyVhc55YYUfA3qmvSsvVEBYGH3HyGFmmbL/XM/dCXzjSVRckeA/4dtT6LRhJt2w
	 QNVXQRmWYPfHyFx3cyhAzIkrl5uOnxSAQ0tbfKg/iF13p17v8NZU7LYRgLTn4n4XM1hJV
	 jcgWYUhlSwzv0mKupw0GHPNmGt4Oqg/fHepbikdIYg73VSD11fPN9UWA2Yi9zGuWLxW2x
	 f/iM5sOsvi9QZKUvJ9MgnjT61rMPNX7vmTvTn0ssYTyQ502ktMDnv3Ay3UTTDKr52rx66
	 4NP/V+zYdiLpYqFiDFGhO5hbKxbFC0OKvIqGWXJ3uiROQuFjA23Yj3g1+FzFVKM/+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tWdKGPLATcVzzKOYZTPE2x3qm653zMXR2LRooHRr4Gs=;
	b=fd1U33UIXCapT9CFGPEjxDx8uqH0z9lOcR1/7ezHom1mrVzyCTNc8neMy1w0UYyx9DSk
	 gWooV4lPJBNwa2rQtsXsRDiekJxl5VwtR1Z0tejbUV6h39DMmGLp+QQYnGqmW1OgApyG2
	 FotgUPi7eJdnNtK/9HBctTbhZ4ptcqNoRZOJYmCoBrfUa2M93PWkYgHSKU2r39hPvqiFn
	 cG8cBVmFZA+1xaB1a4HX6axCR/AtMAlQENA8WjK97f0oqX5wux5E/4r8xajKhXh7aECTv
	 RbFVzM26h55Cihvbh3x1yMjx8tEtbQa2TrJjhn2F4wPuSxVDNZYLqwQRzHxfXz58SAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc2vxBS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98E4608D3E9;
	Mon, 21 Dec 2026 17:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc2vxBS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920EC1F000DD;
	Mon, 21 Dec 2026 17:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874001;
	bh=tWdKGPLATcVzzKOYZTPE2x3qm653zMXR2LRooHRr4Gs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fc2vxBS3mKw6/FAFV76G064KDKoefE0TODYJZ699m5vDNxRrV3WA+6QyhDIH83nA5
	 1xVHafqQUYtWDjTNmB40pyjatEO2ZDDxsUE9RhHVy1FPyy0bvf9jZoYp7lPEajbf3e
	 6NM0dXuaWM2MIyfwJ1zeSnRB1wR3DZthn4iJS0rw0wAXmZUK0NwR9MX2gW/mTdpaun
	 bUi01DQYhjY9hqM+ZQKTtn96IXOMNfJEVFzylMl/r8Y/+Zz/xBiC+OInlm4qKcsauo
	 XOcQW5+ikZ6BaAGw4SBllDS/vC/LpJOO38YnD1Bss47joi3Ai73cYCCb57zqWv7qTW
	 IN2As/PTwxEPQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/panel: ilitek-ili9882t: Set prepare_prev_first
Date: Mon, 21 Dec 2026 11:55:42 -0500
Message-ID: <20261221171316.1184659-427-sashal@kernel.org>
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

From: Marek Vasut <marek.vasut+renesas@mailbox.org>

[ Upstream commit 20f01db1545252cf81a39202920d0b032fb4501a ]

Sending DSI commands from the prepare() callback requires DSI link to be
up at that point. For DSI hosts is guaranteed only if the panel driver
sets the .prepare_prev_first flag. Set it to let these panels work with
the DSI hosts which don't power on the link in their .mode_set callback.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
Link: https://patch.msgid.link/20260910181918.31551-3-marek.vasut+renesas@mailbox.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `20f01db154525` to the checked-out `v7.3.6` tree.** Both
panels supported by this driver send a DSI command before releasing
reset. The driver currently leaves the host-first ordering flag clear,
so a host that powers its link during bridge pre-enable can receive that
command too early. A failed command aborts panel preparation before the
display-on sequence. The one-line backport compiled, and a test using
the local DRM bridge functions verified the corrected callback order.
Physical-panel operation remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `drm/panel: ilitek-ili9882t`, verb **Set**. The claimed
intent is to prepare the preceding DSI host before the panel sends
commands. |
| 1.2 Tags | `Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>` ·
`Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>` ·
`Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>` · `Link:` to
the [original submission](https://patch.msgid.link/20260910181918.31551-
3-marek.vasut+renesas@mailbox.org). These are all the commit trailers. |
| 1.3 Body | The author identifies hosts that defer link power-up past
`.mode_set()`. The panel already needs the link in `.prepare()`. The
message gives no affected version, named failing board, crash trace, or
test result. |
| 1.4 Hidden fix | The subject names an assignment, but its effect is
functional. It corrects the order of two hardware operations on which
panel initialization depends. |

### Phase 2 — Diff and failure mechanism

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/gpu/drm/panel/panel-ilitek-
ili9882t.c`, **+1/−0**. The only changed function is `ili9882t_add()`. |
| 2.2 Before and after | The panel allocation is zeroed. The existing
driver registers it with `prepare_prev_first` clear. The patch sets the
field immediately before registration, so the panel bridge sees the
requested order when it is created. |
| 2.3 Mechanism | This is a hardware sequencing bug.
`ili9882t_prepare()` sends `mipi_dsi_dcs_nop()` before releasing reset
because the panel needs LP-11. If the NOP fails, the driver logs `Failed
to send NOP`, takes its power-down path, and returns before calling the
panel-specific initialization routine. Both initialization routines
contain the display-on command. [Panel prepare path](/home/sasha/linux-
cve/drivers/gpu/drm/panel/panel-ilitek-ili9882t.c:634) |
| 2.4 Quality and risk | The assignment uses the DRM field documented
for precisely this LP-11 requirement. Its other observable effect is the
inverse shutdown order: panel unprepare runs before host post-disable.
Both orderings were exercised in the local test. [Panel flag
contract](/home/sasha/linux-cve/include/drm/drm_panel.h:262) · [Bridge
ordering contract](/home/sasha/linux-
cve/drivers/gpu/drm/drm_bridge.c:169) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Starry support already requested LP-11
before reset in `8716a6473e6c5`, first present in v6.5. The standalone
driver inherited the NOP and omitted the flag in `e2450d32e5fb5`, first
present in v6.7. Blame attributes the current NOP error check to
`6a7bd6cde73f0`. |
| 3.2 `Fixes:` target | The candidate has no `Fixes:` trailer. The
introduction and ancestry findings above come from inspecting the
earlier driver, the split, and release tags. |
| 3.3 File history | `6a7bd6cde73f0` made the NOP failure visible.
`2b1ffe042c476` added the Tianma panel on the same prepare path.
Upstream later converted panel registration to a managed helper in
`44b944ab41afd`; this explains the patch-context difference. |
| 3.4 Author | Marek Vasut is a recurring DRM panel contributor. His
earlier `406dd4c7984a4` used the same ordering flag to fix ST7701
operation on an i.MX8MP DSI host. Neil Armstrong is the listed DRM panel
maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:9082) |
| 3.5 Prerequisites | The local tree has the flag, the panel-to-bridge
propagation, and the bridge traversal that honors it. Neither the
managed-registration conversion nor the adjacent optional-GPIO change is
required. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID to **v3,
patch 3/4**. It found v1 on August 9, v2 on August 20, and v3 on
September 10, 2026. Neil reviewed v1. V2 carried his review, and v3
recorded no change to this patch. I found no objection or stable
nomination for this hunk in the retrieved threads. [V1 review](https://l
ore.kernel.org/all/d0c1f707-4d44-4d0c-a45b-5a78c94f286a@linaro.org/) ·
[V3 thread](https://lore.kernel.org/all/20260910181918.31551-3-
marek.vasut+renesas@mailbox.org/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Neil Armstrong, panel
reviewer Jessica Zhang, and `dri-devel` were included, along with Dave
Stevenson, DRM and DT maintainers, `devicetree`, and `linux-renesas-
soc`. Neil supplied the review trailer. |
| 4.3 Bug report | The commit link is a patch submission. A lore search
for the driver and its exact NOP error found patches and quoted code. I
could not verify a field failure, affected-user count, or physical test
for either locally supported panel. |
| 4.4 Series | The other three patches document the 10-inch Raspberry Pi
Touch Display 2, make the enable GPIO optional, and add IL79600A
support. Patch 3 changes the shared registration path used by the
existing Starry and Tianma panels. It works independently. [Series threa
d](https://lore.kernel.org/all/20260910181918.31551-1-
marek.vasut+renesas@mailbox.org/) |
| 4.5 Stable discussion | The exact-subject stable archive search
returned “No results found.” A broader driver search returned 47
messages and surfaced no matching ordering-patch subject. I found no
stable-specific technical objection. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `ili9882t_add()` is the sole modified
function. `ili9882t_prepare()` is where the ordering has its effect. |
| 5.2 Caller | `ili9882t_probe()` is the only direct caller of
`ili9882t_add()`. It runs during MIPI-DSI device probe, before
`mipi_dsi_attach()`. [Probe](/home/sasha/linux-
cve/drivers/gpu/drm/panel/panel-ilitek-ili9882t.c:817) |
| 5.3 Callees and consumers | `ili9882t_add()` obtains the regulators
and GPIO, reads orientation, sets up the backlight, and registers the
panel. `drm_panel_bridge_add_typed()` subsequently copies
`panel->prepare_prev_first` to `bridge.pre_enable_prev_first`. [Flag
propagation](/home/sasha/linux-cve/drivers/gpu/drm/bridge/panel.c:302) |
| 5.4 Reachability | An active DRM modeset reaches bridge pre-enable,
then `panel_bridge_atomic_pre_enable()`, `drm_panel_prepare()`, and
`ili9882t_prepare()`. The panel core leaves `prepared` clear if the
callback fails. A concrete local host implementation, MSM DSI, powers on
in pre-enable and returns `-EINVAL` for a transfer while powered off.
This verifies the failure mechanism; a deployed MSM pairing with either
panel was not established. [Modeset path](/home/sasha/linux-
cve/drivers/gpu/drm/drm_atomic_helper.c:1651) · [Panel
callback](/home/sasha/linux-cve/drivers/gpu/drm/drm_panel.c:156) · [MSM
transfer check](/home/sasha/linux-
cve/drivers/gpu/drm/msm/dsi/dsi_host.c:1782) |
| 5.5 Similar fixes | The sibling ILI9881C and ST7701 drivers set the
same flag. In the former shared BOE driver, `42a7a16bedc99` documents
two other panels that stopped coming up after MSM ceased powering the
host at modeset. That is field evidence for the mechanism on other
panels. [BOE fix discussion](https://lore.kernel.org/r/20240216123111.1.
I71c103720909790e1ec5a3f5bd96b18ab7b596fa@changeid) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138e`. The shared prepare path, both panel descriptors, and
the missing assignment are present. [Local registration
site](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-ilitek-
ili9882t.c:809) |
| 6.2 Backport difficulty | **Clean three-way merge.** The upstream diff
fails plain `git apply --check` because this tree calls
`drm_panel_add()`. A three-way file merge produced exactly the one added
assignment. The reviewed v1 diff also passed `git apply --check`
directly against this checkout. |
| 6.3 Equivalent fix | Scoped history and current source showed no
equivalent ordering fix in this driver. The NOP error check detects
failure after the transfer is attempted. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** under the requested classification.
The change is confined to one DRM panel driver, although failure can
prevent the affected display from coming up. |
| 7.2 Activity | The local 20-commit panel history shows active
maintenance, including the closely related EBBG FT8719 host-order fix
`0a08168d2ddba`. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_DRM_PANEL_ILITEK_ILI9882T` with
`starry,ili9882t` or `tianma,tl121bvms07-00`. The local Starmie SKU0
device tree identifies a real Starry user. MediaTek also has a separate
DSI power-on path during display-pipeline startup, so the board
description alone does not establish a failure on Starmie. [Driver
matches](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-ilitek-
ili9882t.c:867) · [Starmie SKU0](/home/sasha/linux-
cve/arch/arm64/boot/dts/mediatek/mt8186-corsola-starmie-sku0.dts:17) |
| 8.2 Trigger | A display-enable modeset prepares the panel while its
host link is still unavailable. The condition depends on host
sequencing. Userspace can reach it through an authorized KMS modeset;
the atomic ioctl requires DRM master access. [Ioctl
registration](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:714) |
| 8.3 Severity | **HIGH for the affected display.** Failure of the first
command skips the entire panel-specific initialization sequence,
including display-on. Frequency on deployed systems is unverified. |
| 8.4 Trade-off | **High benefit on affected pairings, low regression
risk.** One assignment establishes the required startup order. The
corresponding shutdown-order change is intentional and tested at the
bridge level. The residual uncertainty is physical-panel timing. |

### Phase 9 — Stable rules and decision

**9.1 Record:** The strongest evidence for backporting is the panel’s
explicit LP-11 requirement, a host implementation that rejects early
commands, the verified callback order, and an exact one-line local
merge. The limitations are the absence of a target-panel hardware test
or verified field report and the change in shutdown order.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** The documented flag matches
the requirement. The patched driver object compiled, and a two-bridge
test exercised enable and shutdown ordering. Hardware validation remains
open. |
| Fixes a real user-facing bug | **PASS.** A rejected NOP exits before
either supported panel can run its display-on sequence. |
| Important issue | **PASS.** Loss of display initialization is a
functional hardware failure. |
| Small and contained | **PASS.** One added line in one panel driver. |
| No new features or APIs | **PASS.** Uses an existing internal DRM
field. |
| Applies to this tree | **PASS.** Three-way merge verified byte-for-
byte; the reviewed v1 hunk also applies directly. |

**9.3 Record:** This qualifies as a hardware sequencing correction for
existing panels under the local stable rules. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

**9.4 Record:** Take the single assignment before the local
`drm_panel_add()` call. The other Raspberry Pi series patches are
unnecessary for this fix.

### Verification

- **Phase 1.** `git show --format=fuller --numstat` verified the
  upstream SHA, author, committer, subject, body, trailers, and line
  count.
- **Phase 2.** Read the function-context diff, allocation path, both
  panel initializers, error path, flag documentation, and bridge
  traversal. Confirmed that a NOP failure skips both display-on
  sequences.
- **Phase 3.** Used line-limited blame, path-limited file and author
  logs, the original Starry and driver-split diffs, and `git merge-base
  --is-ancestor` against release tags and `HEAD`. Compared the managed-
  registration and optional-GPIO changes and checked the maintainer
  entry.
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`. Browser and ordinary
  archive requests encountered access errors. Direct lore mailbox
  downloads returned all three revision threads and Neil’s original
  review. Mailbox search returned six NOP-related messages, no exact
  stable-subject result, and 47 broader stable matches.
- **Phase 5.** Semcode was unavailable. Scoped `git grep`, `rg`, and
  source reads traced probe, bridge creation, atomic modeset, panel
  preparation, host power-on, and transfer rejection. Compared sibling
  drivers and the earlier BOE field report.
- **Phase 6.** Checked the Makefile, release tag, ancestry, file
  history, and source at `HEAD`. Tested the default diff, reduced-
  context diff, reviewed v1 diff, and three-way merge. Compared the
  merged file byte-for-byte with the expected one-line edit. The tracked
  driver remained unchanged.
- **Phase 7.** Read the DRM panel `MAINTAINERS` entry and the latest 20
  path-limited subsystem commits.
- **Phase 8.** Checked Kconfig, OF matches, the Starmie device tree,
  MediaTek startup paths, and DRM ioctl permissions. Ran the checkout’s
  actual pre-enable and post-disable traversal functions with two mock
  bridges. With the flag clear, the panel ran first and the mock
  transfer returned `-EINVAL`. With it set, the host ran first, the
  transfer succeeded, and the panel shut down first.
- **Phase 9.** Compared the result with the checked-out stable rules.
  Compiled the patched driver object against the generated `7.3.6`
  headers with OF enabled for that object. The sandbox and initial
  patch-copy attempt encountered exhausted `/tmp` inodes; the isolated
  build succeeded using workspace temporary storage. **Unverified:**
  physical display operation and field incidence for the two target
  panels.

**YES**

 drivers/gpu/drm/panel/panel-ilitek-ili9882t.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9882t.c b/drivers/gpu/drm/panel/panel-ilitek-ili9882t.c
index 6d07fe901357e..1fb542ef3b9ed 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9882t.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9882t.c
@@ -808,6 +808,7 @@ static int ili9882t_add(struct ili9882t *ili)
 
 	ili->base.funcs = &ili9882t_funcs;
 	ili->base.dev = &ili->dsi->dev;
+	ili->base.prepare_prev_first = true;
 
 	drm_panel_add(&ili->base);
 
-- 
2.53.0

