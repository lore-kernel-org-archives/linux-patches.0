Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873515;
	b=jpp8dv5LPKPpvq6qpU0KRkaze6XNmVtjVHd5JmiMFU6ea7R4edbVttQWAnt/8Uh9qzxn
	 tQzd/3EfA1Eq7N0SMBtRNk6yYd5unXzUrLHgzKvTGFoz8lVfXfbqKJLqsk1L7lbdMW3db
	 vIa5Ruyax1rgM/lho53NPXw4CFpaW1IyRpPkqKmwLRtZFEamCdYG78P5mpqgq5uIBr7rA
	 hznbyfOlFAOXBYTKkb4nkrEMaYc4Ny2VM+VlPPgBYxBZhNW6ov3zCwDfSVe6E8MatN0s4
	 XQ6ctW3kEDV8wpJS3+2/aCOQOUOASEuGepNC4/3Q8nKAkd0lhHXhyE6rMDj0pz+zbJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=22X1t+wqENqYVhf/CwpxTZN31+ytdD/zfZIGB1SnjnQ=;
	b=D4MxZhD2Fe+JgyLwC5dXXenD1l/jrPMrkN93G9fidgLEyQ0HYFH9V1JAwCrJrnOfoPKw
	 4RGx/H5euHi1forR4oxTUYcWz6IGCb4yDEFcyjG207usZBhtaJEoOq/LX1a/yMZAbAypO
	 +30CfNh1THQHuCE5sju5qZ9EXrca0GTSgHFJ6lHNQ7CJO4G3tHiMTm0yGkU8FW+zI463Z
	 CsDvy2Ek+gr9hRArBbOy1ez/qhDjUZjHVsJg+HGqMAGX1TQV5kJHfIkuGI6KmYhXAwhf8
	 VTILmwrjrP25Onwej5U2AVg0K0jCSJyCFdPc0aYA+K3VnQjoATUNTAe0C9NpsXxKglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn1qQBpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C20A606AB31;
	Mon, 21 Dec 2026 17:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn1qQBpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3340A1F00ACA;
	Mon, 21 Dec 2026 17:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873515;
	bh=22X1t+wqENqYVhf/CwpxTZN31+ytdD/zfZIGB1SnjnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jn1qQBpwXOTV3MbZxa41WrEjdN7RGorNRlp4yohJhZlkfYndi5RoAOM4qPwIfeZyf
	 aVXs4jOaG7QtSZ0+bOxGeznSiloBDn1AVvnzV2uqENnueoHP9HmccCDQYMplr3CNcC
	 kLVQiiIOXOZ8Xgi7EJ8lZNrJUkb2or0i9J0bGlDQ6pEVlDFwxu+cSqcKI/UUnCDvwB
	 YQKAfLg6MpO66fQr7c+KFjTGhRV73mtvneedY16c6Wa6U0f40EeeNfQiC63qe0ZiyC
	 usGCOPHWhDvp0pXbBRHF3V8djpARw1PkfSWdYhEEMnOWt10TsZnloUTI3oKN09SQVu
	 +wgUmSWNfxqJA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Terry Hsiao <terry_hsiao@compal.corp-partner.google.com>,
	Douglas Anderson <dianders@chromium.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/panel-edp: Add BOE NV140FHM-T0A
Date: Mon, 21 Dec 2026 11:51:27 -0500
Message-ID: <20261221171316.1184659-172-sashal@kernel.org>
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

From: Terry Hsiao <terry_hsiao@compal.corp-partner.google.com>

[ Upstream commit 45c7da8b15f6716f43143214eeb350d97623a608 ]

The raw EDID:

BOE NV140FHM-T0A
00 ff ff ff ff ff ff 00 09 e5 ea 38 00 00 00 00
1c 24 01 04 95 1f 11 78 03 28 65 97 59 54 8e 27
1e 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 c0 39 80 18 71 38 28 40 30 20
35 00 35 ae 10 00 00 1a 80 26 80 18 71 38 28 40
30 20 35 00 35 ae 10 00 00 1a 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02
00 0d 40 ff 0a 3c 7d 0c 10 21 7d 00 00 00 01 38

70 20 79 02 00 25 01 09 7f 41 02 7f 41 02 28 3c
80 81 00 10 6f 1a 00 00 03 01 28 3c 00 00 4a 5a
4a 5a 3c 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 c8 90

Signed-off-by: Terry Hsiao <terry_hsiao@compal.corp-partner.google.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20260910030432.1009658-1-terry_hsiao@compal.corp-partner.google.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `45c7da8b15f6` to the checked-out Linux v7.3.6 tree.** The
supplied EDID identifies BOE product `0x38ea`. On this tree, probing
that ID through the generic eDP driver raises `WARN_ON` and selects
conservative power-sequencing delays. The candidate adds one device ID,
applies cleanly, and selects an existing timing profile. I verified the
ID and profile in the compiled driver object. Physical-panel timing
remains unverified.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/panel-edp`, action `Add`, intent to
  recognize the BOE NV140FHM-T0A panel.
- **1.2 Record:** `git show` identified four trailers. `Signed-off-by:
  Terry Hsiao <terry_hsiao@compal.corp-partner.google.com>`, `Reviewed-
  by: Douglas Anderson <dianders@chromium.org>`, `Signed-off-by: Douglas
  Anderson <dianders@chromium.org>`, and the `Link:` to the [original su
  bmission](https://patch.msgid.link/20260910030432.1009658-1-
  terry_hsiao@compal.corp-partner.google.com). There are no `Reported-
  by`, `Tested-by`, `Acked-by`, `Fixes`, or stable `Cc` trailers.
- **1.3 Record:** The body supplies a raw EDID. It gives no observed
  failure, reproduction steps, or affected kernel version. I decoded the
  manufacturer bytes `09 e5` as BOE and the little-endian product bytes
  `ea 38` as `0x38ea`. Both 128-byte EDID blocks pass their checksums.
- **1.4 Record:** This is an explicit device-ID addition. Its additional
  effect is visible in the local driver, where a missing table entry
  triggers a warning and fallback timing. [Generic
  probe](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:820)

### Phase 2 — Diff and behavior

- **2.1 Record:** `git show --numstat --patch` reports **one insertion
  and zero deletions** in `drivers/gpu/drm/panel/panel-edp.c`. The sole
  hunk modifies the static `edp_panels[]` table. It changes no function.
- **2.2 Record:** Before the patch, a successful EDID read for this ID
  finds no entry. The probe warns, sets `unprepare = 2000` and `enable =
  200` milliseconds, and returns success. With the row present, the
  probe copies `delay_200_500_e50`, which sets `hpd_absent = 200`,
  `unprepare = 500`, and `enable = 50` milliseconds. [Fallback and
  probe](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:755) ·
  [Selected profile](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:1787)
- **2.3 Record:** The mechanism is a missing hardware identifier in the
  power-sequencing lookup. The new row supplies a name and delay
  profile. Display modes continue to come from EDID. [Entry
  definition](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:1929)
- **2.4 Record:** The row is in vendor/product sort order, and its ID
  matches the supplied bytes. The change is surgical. The residual risk
  is whether the shorter delays suit this physical panel under repeated
  power cycles. The submission and review provide no timing
  measurements.

### Phase 3 — Git history and prerequisites

- **3.1 Record:** Line-limited `git blame` attributes the adjacent BOE
  rows to `d4ae726fc080` and the generic lookup, fallback warning, and
  reused timing profile to `5540cf8f3e8d`. Ancestry checks place that
  infrastructure’s first release at v5.16 and confirm it is in `HEAD`.
  The new model’s omission has no identifiable introducing commit.
- **3.2 Record:** There is no `Fixes:` target to investigate.
- **3.3 Record:** The last 20 file commits include other independent
  panel IDs, a timing adjustment, and I²C adapter fixes. Comparing the
  candidate’s parent with local `HEAD` found just three unrelated panel
  rows of difference in this file. None supplies a prerequisite.
- **3.4 Record:** An author-filtered panel history shows Terry Hsiao
  repeatedly contributed panel identities and timing corrections,
  including the adjacent BOE IDs in `d4ae726fc080` and a related BOE
  model in `a58ff7da4835`.
- **3.5 Record:** Path-limited history searches and inspection of the
  local definitions confirmed that `EDP_PANEL_ENTRY`,
  `find_edp_panel()`, and `delay_200_500_e50` are present. The candidate
  stands alone.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c 45c7da8b15f6` matched the submission by
  patch ID. `b4 dig -a` found one revision, v1. I read the two messages
  retrieved by `b4 dig -m`. Douglas Anderson gave `Reviewed-by` and
  identified the patch as `[1/1]`. His reply contains no objection,
  change request, stable nomination, or hardware-test result. [Original
  submission](https://lists.openwall.net/linux-kernel/2026/09/10/237) ·
  [Review reply](https://lists.openwall.net/linux-
  kernel/2026/09/10/2461)
- **4.2 Record:** `b4 dig -w` confirmed that Douglas Anderson, Neil
  Armstrong, Jessica Zhang, `dri-devel`, and `linux-kernel` received the
  patch. Local `MAINTAINERS` lists Anderson as the generic eDP reviewer
  and Armstrong as a DRM panel maintainer. Anderson supplied the review.
  [Generic eDP entry](/home/sasha/linux-cve/MAINTAINERS:8139) · [DRM
  panel entry](/home/sasha/linux-cve/MAINTAINERS:9082)
- **4.3 Record:** The commit link leads to the submission. Neither
  message reports a black screen, failed resume, crash, or number of
  affected users. A model-and-symptom archive search surfaced pull
  summaries and did not establish a separate bug report.
- **4.4 Record:** The revision search, author/subject search, and
  `[1/1]` review reply agree that this was a single patch. No companion
  change was identified.
- **4.5 Record:** The original thread contains no stable-specific
  discussion. Direct archive searches returned HTTP errors, and the web
  search did not establish a separate stable discussion. The wider
  stable-list history is **unverified** and has no weight in the
  verdict.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** No function changes. With semcode unavailable, I used
  `git grep` and read the definitions and call sites for the table’s
  consumer, `find_edp_panel()`, and its caller,
  `generic_edp_panel_probe()`.
- **5.2 Record:** The generic path runs from
  `panel_edp_dp_aux_ep_probe()` through `panel_edp_probe()` for an `edp-
  panel` firmware node, then through `generic_edp_panel_probe()` to
  `find_edp_panel()`. The platform probe explicitly skips the generic
  match. [Driver probe paths](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:2239)
- **5.3 Record:** The generic probe powers the panel, reads the EDID
  base block, extracts the ID, and looks up the table.
  `find_edp_panel()` tries identity matching first, then vendor/product
  ID. Thus the numeric ID suffices even without a matching monitor-name
  descriptor. [Table lookup](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:2211) · [EDID match
  implementation](/home/sasha/linux-cve/drivers/gpu/drm/drm_edid.c:5580)
- **5.4 Record:** Device probing reaches the warning. Later,
  `panel_edp_prepare_once()` enforces the minimum interval since power-
  off, and `panel_edp_enable()` consumes the enable delay. This explains
  why the fallback matters during display power transitions. I found no
  direct unprivileged syscall trigger for the identification path.
  [Power-on wait](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:462) · [Enable delay](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/panel-edp.c:562)
- **5.5 Record:** Nearby BOE models NT140WHM-T05 (`0x0b85`) and
  NV140FHM-N40 (`0x0c6f`) already use this exact profile. Other BOE rows
  use different delays, which makes the exact product match important.
  [BOE table entries](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
  edp.c:2067)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile confirms `7.3.6`. `git grep` at `HEAD`
  found neither `0x38ea` nor `NV140FHM-T0A` in the driver. The generic
  fallback is present. [Kernel version](/home/sasha/linux-
  cve/Makefile:2)
- **6.2 Record:** The original diff passed `git apply --check --index`
  without adjustment. I also applied it to a temporary copy of the local
  source. A before/after check using the submitted EDID found zero
  matching rows before and one afterward. The patched driver object
  compiled against the prepared v7.3.6 tree with OF and DP AUX enabled
  for that compilation, since the workspace `.config` disables OF.
  Inspection of the compiled table confirmed exactly one encoded
  `0x09e538ea` entry pointing to `NV140FHM-T0A` and the expected
  200/500/50 ms profile. This was an object build and data check,
  without a hardware run.
- **6.3 Record:** A path-limited history search for the model and ID
  found no equivalent fix. Direct table inspection confirms the missing
  match. The tracked driver source remained unchanged during
  verification.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by reach. This change affects a
  specific display panel handled by `CONFIG_DRM_PANEL_EDP`. The driver
  depends on OF, backlight support, and power management. [Driver
  configuration](/home/sasha/linux-
  cve/drivers/gpu/drm/panel/Kconfig:1248)
- **7.2 Record:** `git log -20` limited to `drivers/gpu/drm/panel/`
  shows active maintenance, including device additions, delay
  corrections, and a November dependency fix.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using the BOE
  NV140FHM-T0A through the generic eDP driver. The match is specific to
  BOE product `0x38ea`.
- **8.2 Record:** The condition is deterministic when generic probe
  successfully reads that EDID. The warning occurs at probe. Subsequent
  power transitions use the selected timing values. The 500 ms
  `unprepare` value is a **minimum interval since power-off**, so the
  change does not imply a fixed 1.5-second saving on every resume.
- **8.3 Record:** **MEDIUM** severity. The code establishes a kernel
  warning and unnecessarily conservative delays for a known panel. Probe
  continues. A display outage, data loss, or security impact is
  unverified.
- **8.4 Record:** **Moderate benefit for affected hardware, low
  regression risk.** The row removes a predictable warning and reduces
  the configured enable wait from 200 to 50 ms. Exact-ID matching
  confines the timing change. On-device verification of those waits is
  the remaining material uncertainty.

### Phase 9 — Synthesis and stable criteria

- **9.1 Record:** The evidence for backporting is the checksummed EDID,
  the verified local warning path, the existing timing profile,
  subsystem review, clean application, and compiled-table check. The
  limitations are the lack of a documented hardware timing test and the
  absence of a reported severe failure. Wider stable-list history is
  inconclusive.
- **9.2 Record:** The requested criteria evaluate as follows.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS for the ID mapping | The submitted
EDID resolves to the intended row and profile in the compiled object.
Physical timing remains unverified. |
| Fixes a real issue affecting users | PASS | The local driver warns and
selects fallback waits for this identifiable panel. |
| Fixes a serious failure | FAIL | The verified effects are a warning
and longer delays. |
| Small and contained | PASS | One row, one file, zero deletions. |
| No new feature or API | PASS | Uses the existing device table,
matching logic, and timing profile. |
| Applies to this tree | PASS | Clean index applicability check and
successful patched-object build. |

- **9.3 Record:** The **device-ID exception** applies directly. The
  checked-out stable rules explicitly accept a patch that “just add[s] a
  device ID.” [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** The verified device identity, concrete improvement to
  probe behavior, and isolated one-line change justify the backport to
  v7.3.6.

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index bfb49b647b961..b66751df502c4 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2084,6 +2084,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3879, &delay_200_500_e80, "NT116WHM-N21"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388b, &delay_200_500_e80, "NV116FH1-M31"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388c, &delay_200_500_e80, "NV116FH1-M30"),
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
 
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1132, &delay_200_500_e80_d50, "N116BGE-EA2"),
-- 
2.53.0

