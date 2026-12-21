Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873348;
	b=wsFog43qovQgPTyKUXsJUfq8Dzh3cTILjsdtfPYxnpHnu0LOwZ7vQSQvfpAsK/08ukED
	 H/h2XQnE+PmWG+WDjM8dLElOn8hi8SC7AO65YRVGF5eRPgrjpJ3fz5N7ENxeuGYBwDvLP
	 HUBsAs92+LudXXpf5/tMa+8+KBc6zv7p/CPjH2y1W0UXIAJVYaz5/7muKWwJjeygpA10X
	 r5zNLOio3pbQELxelCnqJwDrBa3Bq2AxmOWcp6pIhlLXdiG7BWk7EGH4Umww2IBVNc8LX
	 o7MNsp8m6bZmNtJXG//8kUTbf0QPYc5MEZ8SB6vDH7P1BgwiMvVdNmZHNER09OlzCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fNiUolvw6rxEhJUgjE1UikS6jtNb+xHkHgVShGSFEz4=;
	b=uirJyjE3mw9ZQuoD2aVVtGW0qqkMaezRxzvqbEztR9HVFKmRBZZ6C6YtNBxIaG+JMJb6
	 bqtH12GYb2ivlIZKcxk9tcQ5gkzV9LYq7YbA+Wu/Ikh1dTDZ17gFONh9zOuUNbKQGoAqt
	 ja9/GWT8zpComzbe8CqttGQrO7Zj5gXn/FQ9Mqo7GnAfxUdO/HHYxGj2UN/Brn64tyYnR
	 0M37qj8UURs9khzUEkMM38WW8x3ppc2NcRPxGK52xZvrGH1ioRhT6n33PDzE3KMfGzLxI
	 gw7IQVa7r3LUNOtOn2ESBE/juENpEZUxtYUDfXc/N13J5DMzKpt7x8rgo3XCaOhhn0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8PGjfQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7545C6073535;
	Mon, 21 Dec 2026 17:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8PGjfQt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399221F000DB;
	Mon, 21 Dec 2026 17:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873348;
	bh=fNiUolvw6rxEhJUgjE1UikS6jtNb+xHkHgVShGSFEz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e8PGjfQtyiQXUt46c37L94n6CmVQGuq3NRhH8kTQg99b2T2HKHgmyPYeY8Yi7p6zz
	 iTN3MoZ3u7u9b71rVpYkDEwDP1/f36gMwqjh/HYLdx4hWvnTry5+hfqeOQ7JGOP2x+
	 VphXG3fjHwRbruiiZl/eKz9L5dQflj/TuM6FWqn6aihrhZxUEcEWBsy6DeblzuRMeh
	 w3gvTkwwTSP6suoiaOpGObUuGt5KdDoLZwVH3kY9xYyxX9O/l5+/BSD1GWNzWpFbxD
	 DWsn4MeaU3coDpSC421Mraoach+fbLXG0Gx6oCSH9bZNP78aE4tKB9e/OT9VT7ZGCz
	 MDr3bpSPNEtHw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/panel-edp: Add Sharp LQ138P1JX61 (Surface Laptop 8th Ed.)
Date: Mon, 21 Dec 2026 11:49:58 -0500
Message-ID: <20261221171316.1184659-83-sashal@kernel.org>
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

From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

[ Upstream commit 7cf88d0a3f5324eb44c2ae9840568adb2374ec10 ]

The internal eDP panel of the Microsoft Surface Laptop 13.8" 8th Edition
is not in edp_panels[], so panel-edp falls back to conservative timings.

EDID, read over the panel's DP AUX DDC bus:

  00 ff ff ff ff ff ff 00 4d 10 72 15 a1 31 05 54
  31 23 01 04 b5 1d 13 78 03 7d 77 ad 50 46 ad 26
  0f 50 53 00 00 00 01 01 01 01 01 01 01 01 01 01
  01 01 01 01 01 01 60 b6 00 a0 90 00 2b 60 30 20
  3a 00 23 c2 10 00 00 18 60 b6 00 a0 90 00 56 66
  30 20 3a 00 23 c2 10 00 00 18 00 00 00 fd 00 18
  78 be be 2f 01 00 00 00 00 00 00 00 00 00 00 fc
  00 4c 51 31 33 38 50 31 4a 58 36 31 0a 20 01 4e

  02 03 0f 00 e3 05 80 00 e6 06 05 01 73 6a 0b 00
  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 aa

  Manufacturer: SHP
  Model: 0x1572
  Made in: week 49 of 2025
  Display Product Name: 'LQ138P1JX61'
  DTD 1: 2304x1536 120.000329 Hz 3:2 (291 mm x 194 mm)
  DTD 2: 2304x1536  60.000164 Hz 3:2 (291 mm x 194 mm)

No datasheet is available, so use delay_200_500_e200: it keeps the
200 ms enable delay of the conservative fallback, but uses the 500 ms
unprepare delay of the real panels in the table. This matches the entry
for the closely related Sharp LQ120P1JX51 (SHP 0x15a7).

Assisted-by: LLM
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20261006-mahua-surface-laptop-v1-4-406fc042162a@oss.qualcomm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7cf88d0a3f53` to the checked-out Linux v7.3.6 tree.** Its
existing eDP driver warns when it reads this Sharp panel’s EDID and
falls back to a 2,000 ms minimum power-off interval. The candidate adds
one verified device ID, selects an existing 500 ms profile, and applies
cleanly. The laptop’s board device tree is absent from v7.3.6, so the
benefit on that machine requires a separately supplied device tree that
exposes the panel. The driver change itself stands alone. [Local probe
and fallback](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
edp.c:755) · [Stable device-ID rule](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identified the subsystem as `drm/panel-
  edp`, the action as **Add**, and the intent as recognizing the Sharp
  LQ138P1JX61 in the 13.8-inch Surface Laptop 8th Edition.
- **1.2 Record:** The complete trailers are `Assisted-by: LLM`, `Signed-
  off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>`,
  `Reviewed-by: Douglas Anderson <dianders@chromium.org>`, `Signed-off-
  by: Douglas Anderson <dianders@chromium.org>`, and the `Link:` to the
  submission. There are no `Fixes:`, `Reported-by:`, `Tested-by:`,
  `Acked-by:`, or stable `Cc:` trailers. [Submission and Link
  trailer](https://patch.msgid.link/20261006-mahua-surface-
  laptop-v1-4-406fc042162a@oss.qualcomm.com)
- **1.3 Record:** I independently decoded the 256 supplied EDID bytes.
  Both 128-byte blocks pass checksum. The base block identifies `SHP`,
  product `0x1572`, name `LQ138P1JX61`, and 2304×1536 modes at
  approximately 120 and 60 Hz. The author reports fallback timings and
  explains that the profile was chosen by analogy because a datasheet
  was unavailable. The message specifies no affected kernel version or
  measured delay. [Original
  patch](https://patch.msgid.link/20261006-mahua-surface-
  laptop-v1-4-406fc042162a@oss.qualcomm.com)
- **1.4 Record:** This is a device-ID addition with a concrete
  corrective effect. The local probe explicitly executes
  `WARN_ON(!panel->detected_panel)` after successfully reading an
  unrecognized EDID. The new entry resolves that condition for this ID.
  [Warning branch](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:820)

### Phase 2 — Diff and behavior

- **2.1 Record:** `git show --stat --patch` found **one insertion, zero
  deletions**, in `drivers/gpu/drm/panel/panel-edp.c`. The sole hunk
  adds a row to `edp_panels[]`. It changes no function.
- **2.2 Record:** Before the change, the successful EDID read leads to a
  lookup miss, warning, and fallback values of 2,000 ms unprepare and
  200 ms enable. With the row, the probe copies `delay_200_500_e200`,
  which sets 500 ms unprepare, 200 ms enable, and 200 ms `hpd_absent`.
  The row supplies no display-mode override. [Probe](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:774) · [Delay
  profile](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:1840)
  · [Mode selection](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:595)
- **2.3 Record:** The mechanism is missing hardware identification.
  `panel_edp_suspend()` records when power was removed.
  `panel_edp_prepare_once()` waits for the remaining minimum interval
  before restoring it. The change can therefore remove **up to 1,500 ms
  of enforced waiting** during a quick power cycle. Once the panel has
  been off for two seconds, both profiles have satisfied that minimum.
  [Elapsed-time check](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:388) · [Power-on
  path](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:454)
- **2.4 Record:** The EDID verifies the match, and the adjacent Sharp
  `0x15a7` entry uses the same profile. The residual risk is specific to
  power sequencing on matching hardware. In particular, the driver
  copies the whole delay structure, and `hpd_absent` can determine the
  hot-plug-detect timeout. The EDID alone cannot validate those limits.
  [Sharp entries](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:2192) · [HPD handling](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:475)

### Phase 3 — Git history

- **3.1 Record:** Range-limited `git blame`, `git show`, and ancestry
  checks traced generic EDID detection, the warning, and the 2,000 ms
  fallback to `5540cf8f3e8d`, first released in v5.16. The reused
  profile came from `f6ff4570e567`, and the sibling Sharp entry from
  `6ed8d820cea9`. All three are ancestors of local `HEAD`. The history
  dates the fallback mechanism. It does not establish when this
  particular laptop first encountered it.
- **3.2 Record:** There is no `Fixes:` target to follow. The original
  detection commit deliberately chose a conservative fallback for
  unknown hardware.
- **3.3 Record:** Path-limited file logs showed earlier panel-ID
  additions, including the sibling Sharp panel, and a separate
  `pre_unprepare` change. The candidate references no symbol introduced
  by another patch in the Surface series.
- **3.4 Record:** The path-limited author log through the candidate
  found this as Gopikrishna Garmidi’s only commit under
  `drivers/gpu/drm/panel` in that history. He submitted the board
  series. Local `MAINTAINERS` names Douglas Anderson as the reviewer for
  this exact driver. [Reviewer entry](/home/sasha/linux-
  cve/MAINTAINERS:8139)
- **3.5 Record:** The function-name history search and direct source
  inspection confirmed that v7.3.6 provides the entry macro, lookup
  implementation, and delay object. The driver patch needs no
  prerequisite commit. [Entry macro](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:1929) ·
  [Lookup](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:2211)

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig -c` found an exact patch-ID match for v1 patch
  4/5. `b4 dig -a` found v1 for the panel patch. A separate archive
  search found a v2 **board series** whose cover letter explicitly drops
  the panel patch. The saved thread contains Anderson’s review with no
  requested changes, objection, or stable nomination for this row.
  Direct web retrieval failed and the Atom endpoint returned HTTP 403.
  `b4 dig -m` and `lei` successfully retrieved the evidence. [Panel
  review](https://lore.kernel.org/all/CAD=FV=Vh-
  GRYtuGM+By9BfpO4X7skp9QOYeHRj7Rzc_tgQ0KEA@mail.gmail.com/) · [v2 cover
  letter](https://lore.kernel.org/all/20261027-mahua-surface-
  laptop-v2-0-7dd903a12d22@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Anderson, panel maintainer
  Neil Armstrong, panel reviewer Jessica Zhang, and `dri-devel` received
  the patch. Anderson supplied the recorded review. [Panel
  maintainers](/home/sasha/linux-cve/MAINTAINERS:9082) · [Review
  reply](https://lore.kernel.org/all/CAD=FV=Vh-
  GRYtuGM+By9BfpO4X7skp9QOYeHRj7Rzc_tgQ0KEA@mail.gmail.com/)
- **4.3 Record:** The linked mail is the submission. The author reports
  booting the series to a desktop with the internal panel enabled. A
  subsequent reply describes link-training tests on the named Sharp
  panel and a separate HBR2 limitation. I found no independent user
  report, measured power-cycle latency, or repeated suspend/resume test
  of the 500 ms interval. The number of affected users is unverified.
  [Hardware bring-up report](https://lore.kernel.org/all/20261006-mahua-
  surface-laptop-v1-0-406fc042162a@oss.qualcomm.com/) · [Link-training r
  esults](https://lore.kernel.org/all/a60bc242-e132-4d92-9f04-
  5d234ba4979e@oss.qualcomm.com/)
- **4.4 Record:** The other v1 patches cover the board binding, QSEECOM,
  Surface Aggregator registry, and board DTS. The author explicitly
  identifies the panel change as independently mergeable. The submitted
  DTS places an `edp-panel` node on the AUX bus, which explains how the
  laptop reaches the existing driver. [Series
  cover](https://lore.kernel.org/all/20261006-mahua-surface-
  laptop-v1-0-406fc042162a@oss.qualcomm.com/) · [Board DTS
  submission](https://lore.kernel.org/all/20261006-mahua-surface-
  laptop-v1-5-406fc042162a@oss.qualcomm.com/)
- **4.5 Record:** Stable-archive searches with `lei` for `LQ138P1JX61`,
  `0x1572` with `SHP`, and the Surface Laptop 8th Edition subject
  returned no matching discussion. I found no stable-specific technical
  objection or nomination.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** No function is modified. Semcode was unavailable, so I
  traced the array and its consumers with `git grep` and source reads.
- **5.2 Record:** `find_edp_panel()` reads the table. Its caller is
  `generic_edp_panel_probe()`, reached from
  `panel_edp_dp_aux_ep_probe()` through `panel_edp_probe()` for an `edp-
  panel` device. This is device-enumeration code. [AUX
  probe](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:2274) ·
  [Generic-probe dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:931)
- **5.3 Record:** The generic probe runtime-resumes the device, reads
  its EDID base block, extracts the ID, and calls the lookup. The lookup
  first tries the ID and display name together, then the numeric ID
  alone. The scope therefore follows `SHP 0x1572` wherever this driver
  sees it. [Lookup implementation](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:2211) · [EDID identity
  comparison](/home/sasha/linux-cve/drivers/gpu/drm/drm_edid.c:5580)
- **5.4 Record:** Ordinary display power transitions consume the
  selected delays. The DRM panel bridge calls `drm_panel_prepare()`, the
  panel callback requests runtime resume, and `panel_edp_resume()` calls
  `panel_edp_prepare_once()`. Userspace modesetting can exercise that
  path with DRM modesetting authority. The unknown-ID warning itself
  occurs at probe. [Bridge callback](/home/sasha/linux-
  cve/drivers/gpu/drm/bridge/panel.c:113) · [Runtime
  resume](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:524) ·
  [Atomic ioctl permissions](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_ioctl.c:714)
- **5.5 Record:** A search of neighboring entries found the same profile
  on Sharp `LQ120P1JX51` and several other identified panels. The new
  row follows the table’s vendor/product sort order. [Table and sorting
  rule](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:1950)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. The driver, warning, fallback,
  and profile are present. Searches of the local table found neither
  `0x1572` nor `LQ138P1JX61`. `git ls-files` and a Qualcomm DTS search
  also confirmed that this checkout lacks the Surface Laptop 8 board
  DTS. A matching device description is a runtime requirement for the
  laptop. [Kernel version](/home/sasha/linux-cve/Makefile:2) · [Driver’s
  generic binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/display/panel/panel-edp.yaml:87)
- **6.2 Record:** `git apply --check --verbose` accepted the upstream
  diff at a five-line offset. I applied it to a temporary copy of the
  v7.3.6 source and compiled `panel-edp.o` against the checkout’s
  headers. An x86-64 compile with OF enabled for the object retained
  `edp_panels`, `delay_200_500_e200`, and the new panel name, verified
  with `nm` and `strings`. This was a compile check. I did not boot the
  patched stable kernel on the laptop.
- **6.3 Record:** The local table and path-limited history showed no
  equivalent entry or alternate fix. The nearby Surface Pro entry has a
  different product ID, `0x15a7`, and cannot match the submitted EDID.
  [Local Sharp table](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:2192)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this change. The subsystem is DRM’s
  generic eDP panel driver, and the changed behavior is scoped to one
  manufacturer/product ID. `CONFIG_DRM_PANEL_EDP` depends on OF,
  backlight support, and power management. [Kconfig](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/Kconfig:1248)
- **7.2 Record:** The last 20 local commits under
  `drivers/gpu/drm/panel` show active maintenance, including device IDs,
  timing adjustments, dependency corrections, and probe fixes. The exact
  file’s recent history includes the comparable Sharp addition
  `6ed8d820cea9`.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using this panel ID
  through the generic eDP driver. The author verified the panel’s
  identity on the 13.8-inch Surface. I could not verify how many v7.3.6
  installations supply the required board description. [Hardware
  identification](https://patch.msgid.link/20261006-mahua-surface-
  laptop-v1-4-406fc042162a@oss.qualcomm.com)
- **8.2 Record:** A successful EDID read on the matching hardware
  reaches the warning on each generic probe. The delay difference
  matters on sufficiently quick power cycles. I found no timing race or
  unrestricted userspace operation that selects the ID. [Probe
  condition](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:810) · [Power-cycle wait](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:462)
- **8.3 Record:** **MEDIUM** for affected hardware. The verified
  consequences are a kernel warning and a longer enforced power-off
  interval. The submission and review provide no evidence of a crash,
  corruption, or security failure caused by the missing entry.
- **8.4 Record:** **Modest benefit, low regression risk.** The warning
  disappears and short power cycles can complete sooner for a verified
  ID. The material uncertainty is whether every unit tolerates the
  inferred power-off and HPD limits. The same-vendor precedent and the
  author’s successful desktop bring-up support the choice. [Existing
  profile](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:1840)
  · [Bring-up report](https://lore.kernel.org/all/20261006-mahua-
  surface-laptop-v1-0-406fc042162a@oss.qualcomm.com/)

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting is the checked EDID, the
  reproducible-by-inspection lookup miss and warning, the existing
  timing profile, hardware bring-up, driver review, clean application,
  and successful object build. The case is limited by the missing in-
  tree board DTS, absence of a datasheet, and lack of a dedicated rapid-
  cycle test. Measured latency and field prevalence remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local stable rules explicitly allow a device-ID addition as an
  independent qualification. [Stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | EDID verifies the row, the
author reports desktop operation with the series, and the patched object
compiles. Timing stress coverage remains unverified. |
| Fixes a real user-facing issue | PASS | A recognized physical panel
otherwise takes the warning and conservative-delay path. |
| Important failure under the crash/security/corruption/deadlock
criterion | FAIL | The verified impact is a warning and conditional
latency. |
| Small and contained | PASS | One initializer, one file, zero
deletions. |
| No new feature or API | PASS | Uses the existing ID table, matching
code, and delay profile. |
| Applies to this tree | PASS | The upstream hunk applies cleanly to
v7.3.6 and the patched driver object compiles. |

- **9.3 Record:** The applicable exception is **a new device ID in an
  existing driver**.
- **9.4 Record:** The verified hardware ID, concrete probe behavior, and
  standalone one-line change justify backporting to this checkout. The
  recommendation covers the panel entry alone.

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 5d7d696b7725b..3d002d75ad73f 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2198,6 +2198,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x1523, &delay_80_500_e50, "LQ140M1JW46"),
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x153a, &delay_200_500_e50, "LQ140T1JH01"),
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x154c, &delay_200_500_p2e100, "LQ116M1JW10"),
+	EDP_PANEL_ENTRY('S', 'H', 'P', 0x1572, &delay_200_500_e200, "LQ138P1JX61"),
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x158f, &delay_200_500_p2e100, "LQ134Z1"),
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x1593, &delay_200_500_p2e100, "LQ134N1"),
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x15a7, &delay_200_500_e200, "LQ120P1JX51"),
-- 
2.53.0

