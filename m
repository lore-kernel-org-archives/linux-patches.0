Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874649;
	b=zkjLDbHI0O8F/Fq5118E3SsWOIBgMHq4IUiCjIrkxrDilJ2ROZhGvN4eVev2T/dTccf6
	 N+97K7ccMc83/MEaw08+Eot8CGmy0Hbu/wuUN+gRLaBb/fg13U185xM2TrZ/zV6IpTiFA
	 cxEByZcAF/IM8YXlwA6GHiuix3DB7iNT7UeNc10I9DZIZMtPZ/iq9450C/1earvwaHK5b
	 Fr3CcewaI/2PI2Lon0VRajiuQ1oTvQw0R9QrxmvtbiGUb+GX7KbvSv7aSNxWnrNNBJZ0m
	 V0rh3nDfJWn9BogJEQKqRuHsVBqrBOhTh00UL9OPIeZ8NOOnjgz/+hhPn4OfdDSBYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=EgA2Y1wzqFoP23xm9thaUFfxYlFae4W6A99S8nKZUUc=;
	b=c8GzMoytbYcYmGnI8QSkAMyWoN9hw1OQ5lnnl9t4kPaQ5KpemMILbZ4FRSevk3ua8AlA
	 EWzBGafu9yo2lkXmbEL4Msd3V6dm5VlJ6fuJcnI0b+fTw6ibBa/M7Mqjs2p/xtV58aljX
	 6Hnt0DYOWx9G7LZZ2w54uVeUjHooPSlfnZUixDTTwzS0UJl6yXOlgnr6MfZwQe/tuuAn1
	 BrYnk96gHK25F+EfqyN1L1mBtO5QXsRotnNSQ+ePm+nfjRgCcZVJtW8IzqCZJyABXtL1K
	 cS8FEK1sPZSlMp2acLT0JazNuaf5AWZHH8nCwEaDAce4kmObNNON/n6n+pJ/NVBXkfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BydsSFbL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219DD6137B80;
	Mon, 21 Dec 2026 17:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BydsSFbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF3A1F000E8;
	Mon, 21 Dec 2026 17:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874648;
	bh=EgA2Y1wzqFoP23xm9thaUFfxYlFae4W6A99S8nKZUUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BydsSFbLLe42tgN5wemM4egqVig8x1BHPcdrWWdPiuod52XI6n3bG8rMXY/0py9gc
	 QWL5Gr+4YKr5KumOZS9aW3dWpWmaTwxVeGQRWVamm/iu5wMo9w1eGD7AdczuRrlg18
	 dtJFt/SBWY2UtFkrKS41fzavSjpKbzNtKo4gckz8jQKobtqpzrbIvtm23544Hh6HCn
	 pxWbWysESjjbVktK3q37OnYQrKHORuTr3fZoenveRgukeNwRYZsCo/bE2bYF1nGRyc
	 GZnLvyofPoCWi9llNLU6Bqu6VeVth7dH7nGAZLRqjCjmGvi1pNWb5UeONhTPUp2iNT
	 0lG8MQOfwAxjg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/panel-edp: add CSOT MNE007QB1-1 entry
Date: Mon, 21 Dec 2026 12:01:39 -0500
Message-ID: <20261221171316.1184659-784-sashal@kernel.org>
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

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

[ Upstream commit 8a43738e56d9eb76a573cabab4c9c0e73eab23b2 ]

14" 1920x1200 IPS panel used on Lenovo ThinkPad T14s Gen 7 (Mahua).
The panel identifies as CSW 0x1465 over eDP AUX and is not in
edp_panels[] today, so probe falls back to conservative timings.

EDID, read over the panel's DP AUX DDC bus:

  00 ff ff ff ff ff ff 00 0e 77 65 14 00 00 00 00
  00 23 01 04 a5 1e 13 78 07 37 3a a3 55 4d 9c 25
  0c 50 55 00 00 00 01 01 01 01 01 01 01 01 01 01
  01 01 01 01 01 01 35 3c 80 a0 70 b0 23 40 30 20
  66 00 2d bc 10 00 00 18 00 00 00 fd 00 1e 3c 4a
  4a 10 01 0a 20 20 20 20 20 20 00 00 00 fe 00 43
  53 4f 54 20 54 33 0a 20 20 20 20 20 00 00 00 fc
  00 4d 4e 45 30 30 37 51 42 31 2d 31 0a 20 01 6a

  70 20 79 02 00 20 00 0c 40 8b f6 65 14 00 00 00
  00 00 19 00 21 00 1d c8 0b 5d 07 80 07 b0 04 00
  3d 7a 54 cc 94 99 66 52 0f 02 35 54 00 80 00 80
  00 80 12 78 26 00 09 02 00 00 00 00 00 01 00 00
  22 00 14 0f 5a 02 05 7f 07 9f 00 2f 00 1f 00 af
  04 22 00 05 00 05 00 81 00 15 74 1a 00 00 03 51
  1e 3c 00 00 00 00 00 00 3c 00 00 00 00 8d 00 00
  00 00 00 00 00 00 00 00 00 00 00 00 00 00 11 90

  Manufacturer: CSW
  Model: 0x1465
  Made in: 2025
  Display Product Name: 'MNE007QB1-1'
  ASCII String: 'CSOT T3'
  DTD 1: 1920x1200 60.006199 Hz 16:10 (302 mm x 189 mm)

Datasheet was not available, so timings are not datasheet-derived.
The delay_200_500_e50 preset matches the sibling CSOT MNE007QB/QS
entries already in the file.

Assisted-by: Claude:claude-opus-4-7
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20260918120515.595782-3-srinivas.kandagatla@oss.qualcomm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8a43738e56d9` to the checked-out v7.3.6 tree.** The supplied
EDID identifies a real panel that this tree treats as unknown. On a
successful EDID read, the missing entry triggers `WARN_ON()` and selects
a 200 ms enable delay. The one-line entry recognizes the panel and
selects an existing 50 ms enable preset. The commit applies cleanly with
normal Git context, and I cross-compiled the patched arm64 driver.
[Local probe](﻿/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
edp.c:820) · [Timing preset](/home/sasha/linux-
cve/drivers/gpu/drm/panel/panel-edp.c:1787)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `drm/panel-edp` · `add` · Recognize the CSOT MNE007QB1-1
by its EDID identity. |
| 1.2 Tags | `Assisted-by: Claude:claude-opus-4-7`. `Signed-off-by:
Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>`. `Reviewed-
by: Abel Vesa <abel.vesa@oss.qualcomm.com>`. `Reviewed-by: Douglas
Anderson <dianders@chromium.org>`. `Signed-off-by: Douglas Anderson
<dianders@chromium.org>`. The `Link` trailer points to the [v2 submissio
n](https://patch.msgid.link/20260918120515.595782-3-
srinivas.kandagatla@oss.qualcomm.com). |
| 1.3 Body | The author identifies the panel in the ThinkPad T14s Gen 7
LCD and reports that probe selects conservative power-sequencing delays.
I decoded the supplied EDID and confirmed `CSW 0x1465`, `MNE007QB1-1`,
1920×1200, and both block checksums. The message gives no affected
kernel version, crash report, or measured latency. The author had no
datasheet. |
| 1.4 Hidden fix | The subject accurately describes a device-ID
addition. Its additional effect is visible in the local source:
recognizing the ID also avoids the unknown-panel kernel warning.
[Warning branch](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
edp.c:829) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/gpu/drm/panel/panel-edp.c`, **+1/−0**. One
initializer in `edp_panels[]`. No function changes. |
| 2.2 Before and after | With a readable EDID, this ID currently misses
the table. Probe warns, sets `enable = 200` and `unprepare = 2000`, and
returns success. With the entry, probe copies `delay_200_500_e50`, with
`enable = 50`, `unprepare = 500`, and `hpd_absent = 200`, all in
milliseconds. The unprepare value sets the minimum interval before
powering up again. It is not a fixed sleep on every shutdown.
[Fallback](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:755)
· [Power-up wait](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
edp.c:455) |
| 2.3 Mechanism | Missing hardware identity in an existing lookup table.
The new row supplies a name and a power-delay preset. Display modes
still come from EDID. [Entry macro](/home/sasha/linux-
cve/drivers/gpu/drm/panel/panel-edp.c:1929) |
| 2.4 Quality | The EDID verifies the identity. Both immediate neighbors
use the same preset. The remaining technical risk is whether the shorter
delays meet this particular panel’s requirements across all power
cycles. The author’s hardware test supports the choice, but the
datasheet limits are unverified. [Neighboring
entries](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:2141) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `5540cf8f3e8d` introduced generic EDID probing, the
unknown-panel warning, and the preset in the v5.16 development cycle.
`518867b09394` added the two adjacent CSOT IDs. The omission of this
later panel has no separate bug-introducing commit identified. |
| 3.2 Fixes target | No `Fixes:` trailer. There is no nominated
introducing commit to follow. |
| 3.3 File history | Related changes include identity-aware matching in
`bf201127c1b8`, extraction of the fallback helper in `2cbee8ae55f5`, and
other panel-ID additions. The candidate was submitted in a board series
and is independently applicable. |
| 3.4 Author | The panel-directory author search found the candidate on
its upstream history and no earlier match on local `HEAD`. Srinivas
Kandagatla also authored the ThinkPad board DTS. `MAINTAINERS` names
Douglas Anderson as the generic eDP reviewer and Neil Armstrong as the
panel subsystem maintainer. [Maintainer entries](/home/sasha/linux-
cve/MAINTAINERS:8139) |
| 3.5 Prerequisites | The macro, matcher, preset, and generic AUX probe
all exist locally. Neither the board binding nor its DTS supplies a
symbol or data structure needed by this row. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the upstream commit by
patch ID. The panel patch was v1 2/4 and v2 2/3, with identical diffs.
Abel Vesa requested the EDID. Douglas Anderson also requested it and
asked whether a datasheet could confirm the delays. V2 supplied the EDID
and disclosed the missing datasheet. I found no panel NAK or stable
nomination in either thread. [v1 review](https://lore.kernel.org/all/CAD
=FV=X-Te1fieogNaMuyFAa2q33RKUCVXAUFcce_r7csXAwVg@mail.gmail.com/) · [v2
submission](https://lore.kernel.org/all/20260918120515.595782-3-
srinivas.kandagatla@oss.qualcomm.com/) |
| 4.2 Reviewers | `b4 dig -w` confirmed Anderson, Armstrong, Vesa,
Jessica Zhang, and `dri-devel` among the recipients. Vesa explicitly
reviewed v2. The commit records reviews from Vesa and Anderson. [Vesa’s
reply](https://lore.kernel.org/all/wgj5qfghiglcwzg5ouhjr4hv7mgsb5zlerwrm
ouq4kt2o3ywsl@wkt7trsfjygh/) |
| 4.3 Report and testing | The v1 cover lists the internal eDP display
among the functions tested on the platform. V2 reports it working. The
symptom search returned the v2 series and replies. I found no separate
failure report, timing measurement, or count of affected users. [v1
hardware test](https://lore.kernel.org/all/20260913201835.250085-1-
srinivas.kandagatla@oss.qualcomm.com/) · [v2 hardware status](https://lo
re.kernel.org/all/20260918120515.595782-1-
srinivas.kandagatla@oss.qualcomm.com/) |
| 4.4 Series | V2 comprised the board binding, panel entry, and board
DTS. The later v3 board series explicitly dropped the panel patch. V2 is
the last panel revision found. V1 also identified Qualcomm PHY work for
platform bring-up. The panel entry itself builds independently on this
checkout. [v3 cover](https://lore.kernel.org/all/20260928145122.1337186-
1-srinivas.kandagatla@oss.qualcomm.com/) |
| 4.5 Stable discussion | Direct stable-list searches for `MNE007QB1-1`
and `CSW 0x1465` both returned “No results found.” No stable-specific
endorsement or objection was identified. [Stable archive
search](https://lore.kernel.org/stable/?q=MNE007QB1-1) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Only `edp_panels[]` changes. Its direct consumer is
`find_edp_panel()`. |
| 5.2 Callers | `generic_edp_panel_probe()` calls the matcher.
`panel_edp_probe()` calls generic probe for the `edp-panel` compatible.
The DP AUX endpoint probe reaches this path. The platform probe
explicitly skips that generic compatible. [Probe
dispatch](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:2235)
|
| 5.3 Callees | Generic probe powers the panel, reads the EDID base
block, extracts the ID, and calls the matcher. The matcher tries ID plus
name first, then ID alone. A power or EDID-read failure separately
selects conservative timings. [Generic probe](/home/sasha/linux-
cve/drivers/gpu/drm/panel/panel-edp.c:774) ·
[Matcher](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:2211)
|
| 5.4 Reachability | Device enumeration performs identification. Later
DRM display operations reach `panel_edp_enable()` through the panel
bridge and consume the selected delay. No direct unprivileged syscall
trigger for identification was identified. [Bridge
enable](/home/sasha/linux-cve/drivers/gpu/drm/bridge/panel.c:148) ·
[Panel enable](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-
edp.c:557) |
| 5.5 Similar cases | CSW `0x1462` and `0x1468` use the proposed preset.
CSW `0x146e` uses different delays. The neighboring entries support the
choice while showing why the missing datasheet still matters. [CSOT
table](/home/sasha/linux-cve/drivers/gpu/drm/panel/panel-edp.c:2141) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138e`. The generic driver and warning branch are present. The
table lacks `CSW 0x1465`. This checkout also lacks the ThinkPad Gen 7
LCD board DTS, so the stock tree does not describe the reported laptop.
A system supplying a suitable device tree can use this driver entry. |
| 6.2 Application | The actual upstream commit passed `git apply
--check` against the worktree and index, with a two-line offset. The
**20-line-context diff in the request** fails because it includes the
unrelated `0x1487` row, which is absent locally. Using the commit’s
normal context requires no code adjustment. The patched arm64 `panel-
edp.o` compiled successfully. |
| 6.3 Equivalent fixes | The local file history search found no fix
naming this model or ID. Inspection of the table and both lookup passes
confirmed the missing match. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. Its scope is one
hardware identity in the DRM generic eDP panel driver. |
| 7.2 Activity | The most recent 20 panel-directory commits include
panel additions, timing changes, dependency fixes, and driver fixes. The
local driver also has recent additions using the same table mechanism. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems with this panel, a generic `edp-panel`
endpoint, and `CONFIG_DRM_PANEL_EDP` enabled. The arm64 defconfig builds
the driver as a module. [Kconfig](/home/sasha/linux-
cve/drivers/gpu/drm/panel/Kconfig:1248) · [arm64
defconfig](/home/sasha/linux-cve/arch/arm64/configs/defconfig:1032) |
| 8.2 Trigger | A successful probe-time EDID read returning this
identity reaches the warning on local `HEAD`. It requires neither a race
nor an error injection. The delay also matters on subsequent panel
enables and sufficiently rapid power cycles. |
| 8.3 Severity | **MEDIUM under default settings.** Probe emits a kernel
warning and continues with longer delays. The fixed enable sleep drops
by 150 ms. A system explicitly configured with `panic_on_warn=1` can
panic on this warning, but no such incident was reported. [Warning
policy](/home/sasha/linux-cve/Documentation/admin-
guide/sysctl/kernel.rst:893) |
| 8.4 Trade-off | **Favorable, with narrow benefit and low regression
risk.** Matching systems avoid the warning and excess waits. The one
model-specific uncertainty is timing margin. End-to-end resume
improvement and repeated power-cycle reliability were not measured in
the material reviewed. |

### Phase 9 — Synthesis

**9.1 Record:** The verified EDID, deterministic local warning, existing
preset, on-device display test, two reviews, clean application, and
successful arm64 compilation favor inclusion. The missing board DTS
limits immediate benefit for stock configurations. The unavailable
datasheet and lack of repeated-cycle results limit confidence in the
timing margins.

**9.2 Record:**

| Stable criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS.** The ID matches the
hardware dump, the series author tested the internal display, and the
patched local driver compiles. |
| 2. Fixes a real issue | **PASS.** The observed hardware identity
demonstrably enters the local unknown-panel warning and fallback
branches. |
| 3. Important failure | **FAIL** as a demonstrated serious incident.
The ordinary effect is a warning and additional delay. No crash,
corruption, or deadlock was reported. |
| 4. Small and contained | **PASS.** One inserted table entry in one
driver. |
| 5. No new feature or API | **PASS.** Uses the existing identity and
delay mechanism. |
| 6. Applies to this tree | **PASS.** Normal-context application and
patched arm64 object build both succeeded. |

**9.3 Record:** The local stable rules explicitly admit a device-ID
addition as an independent basis for inclusion. This EDID identity
qualifies. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

**9.4 Record:** The device-ID exception, verified local effect, and
successful build support taking this commit on v7.3.6 independently of
the board series.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited upstream history, read the
commit and trailers, and decoded the 256-byte EDID. Both block checksums
passed. |
| 2 | Inspected `git show --numstat --patch`, the entry macro, fallback
helper, preset, and delay consumers. Confirmed one insertion and the
before/after delay values. |
| 3 | Blamed the preset, warning, and adjacent rows. Inspected the
originating commits and checked ancestry against release tags and
`HEAD`. Ran file-, function-, and author-scoped history searches and
checked `MAINTAINERS`. |
| 4 | Ran `b4 dig`, `-a`, and `-w`. Read the archived v1, v2, and v3
threads and compared the v1/v2 patch IDs. Initial web and archive
requests returned access or server errors. Direct mbox retrieval and
archive searches succeeded. The fault-term search found eight messages
in the v2 thread. Both stable-list searches returned no results. |
| 5 | Semcode was unavailable. Used `git grep` and source reads to trace
AUX dispatch, EDID decoding and matching, DRM panel callbacks, and
neighboring table entries. |
| 6 | Verified the tag, Makefile version, board-DTS absence, local
history, standard-context application, and wide-context failure. Cross-
compiled a patched copy of local `HEAD` with arm64 defconfig. Initial
partial-source builds lacked generated-header inputs. After supplying
the required source files, the object built successfully. Binutils
confirmed one encoded `0x0e771465` in the compiled table. The checkout
and index retained the original driver. |
| 7 | Read the panel maintenance entries and inspected the 20 most
recent path-limited subsystem commits. |
| 8 | Checked the Kconfig gate, arm64 defconfig, enable sleep, minimum
power-off interval, and warning policy. **Unverified:** datasheet
minima, repeated-cycle behavior, measured end-to-end latency, and
affected installation count. |
| 9 | Checked the six criteria against the local stable rules and
verified the candidate’s upstream ancestry. The recommendation relies on
the device-ID exception and behavior verified in this checkout. |

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index b66751df502c4..29f250e6e64dc 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2141,6 +2141,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x144b, &delay_200_500_e80, "MNE001BS1-4"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1457, &delay_80_500_e80_p2e200, "MNE007QS3-8"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1462, &delay_200_500_e50, "MNE007QS5-2"),
+	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1465, &delay_200_500_e50, "MNE007QB1-1"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1468, &delay_200_500_e50, "MNE007QB2-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x146e, &delay_80_500_e50_d50, "MNE007QB3-1"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x147c, &delay_200_500_e50_d100, "MNE007QB3-1"),
-- 
2.53.0

