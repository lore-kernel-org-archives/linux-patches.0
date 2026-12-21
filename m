Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874996;
	b=HtD2N90G1rgofOUASwvntwer95ynwjZX1PVGY+a2x0yfI7sUidDhcLedpobL63f03Hxi
	 Iaf2sGWoKzj90AQlR2MeKvvP7bhtao277UTdwPE39yoe8ZXARGIO0fnWNa8+mtDiKsDab
	 VNnqeyP310H8IuIQXzXRpUzrfxflzsRZWhvEEtVwYw7rn6W0Dp/AFTOSB3IkUVbmtKZZ5
	 U8UWghkVh8PmO0GG2sGNBd3tAcqjzIFQ1XS04ICv7QaQNkzWDe8b1PZvoT2/z2+da1IFf
	 dVpl/wBDY6oxGq0ZG3hRKblsk7R1STZHsoZv0eaqkpegp0UTwq7JzTAxI3qduCNYCkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=sY1ND6Qf94C7BrsdnqDJbsuRm/XY0khXFEPUaUFu+AE=;
	b=AEe+1oWmBvzz05jWFGG6E25/PDWZOotIFahrvN2efxIRZACL8od0oxG+cbaDEYy0xsUc
	 r1cWSGjMCTdSJFQ8GkodOL7u2LexcfspLa9/JsqCnSNEQW5xLy+4bxQWT3F0+etpzoLgZ
	 ox5VjyaZZ6Bwb9c6ydJmRktBwGhpeGNTTNs/wWXf4JoBWz2P0eDqjeXGyZ4XYphp3GF0C
	 EC3HCjrG99FHw9YC8rPK93xIP6R89LX7fFw5H1vcqKn3t9XuXMn2HnS6yTuQWcwnkR+zQ
	 SvRBYe6ZJlI1XLeaT9nXwbF2Q1O2vpfyj1j+4KZQGTCQVPqPO4WXSKV5aipTU3HXaDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY1zc158;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99202616D1B8;
	Mon, 21 Dec 2026 17:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY1zc158
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1391F000DA;
	Mon, 21 Dec 2026 17:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874996;
	bh=sY1ND6Qf94C7BrsdnqDJbsuRm/XY0khXFEPUaUFu+AE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mY1zc158+A02NxAkJyc2JGPZ/A9tWQuCscIKMCG1GMOK5DdMsdtPA1CIJaK7QC/CK
	 mZoqm3EFnl+Ons4gYg2YEeDddo0A/jNgXaruJEDGWxxu4wh9jEeTbUqj70SqEQ+EDq
	 setKhD+fI0kqlTOuswMAtj3GUQXLONY76fCsQu5qeim/6FLj/ityCndIF0myGbtifN
	 rlHdkbAmpvEfrdXeDABIkYpJ/Se/U5jc4RAfP776H8P5g74xf+2Ydpc9JQh0ZLUNp9
	 mbtcCtvJwHZcX39kzIMyQKxBEdycprYPo1/Kty+LVT7c61M7JnHmnYmDW1zUl0Ib7v
	 3/sblXxDszMtQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dale Whinham <daleyo@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	luzmaximilian@gmail.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/surface: aggregator_registry: Add performance profile and fan support for Surface Pro 11
Date: Mon, 21 Dec 2026 12:04:58 -0500
Message-ID: <20261221171316.1184659-983-sashal@kernel.org>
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

From: Dale Whinham <daleyo@gmail.com>

[ Upstream commit 6a0380e794ad71126518ea5a4ad17d2e0814209a ]

The EC on the Surface Pro 11 exposes the performance profile and fan
interfaces. Enable their associated drivers.

Signed-off-by: Dale Whinham <daleyo@gmail.com>
Link: https://patch.msgid.link/20260918-surface-pro-11-aggregator-registry-fixes-v2-3-c4ed9335814a@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: Surface Pro 11 performance profile and fan support
(upstream 6a0380e794ad7), for v7.3.6

### Phase 1: Commit message
- **1.1** Subsystem `platform/surface: aggregator_registry`. Verb is
  "Add". It turns on two existing client drivers for Surface Pro 11
  (Qualcomm).
- **1.2** Tags: SoB from Dale Whinham, who also wrote the original SP11
  enablement. Link points to the v2 3/3 posting. Reviewed-by and SoB
  from Ilpo Järvinen (pdx86 maintainer). There is no Fixes:, Reported-
  by: or Tested-by:.
- **1.3** The SP11 EC exposes the performance-profile and fan
  interfaces, but the registry never created device nodes for them. So
  `surface_platform_profile` and `surface_fan` never bind on this
  machine. SP11 owners have no platform_profile control (power-profiles-
  daemon) and no fan hwmon. Nothing crashes.
- **1.4** This is not a hidden bug fix. It is hardware enablement
  through a per-model device table.

### Phase 2: Diff
- **2.1** One file, +2 lines. Only the `ssam_node_group_sp11[]` array
  changes.
- **2.2** Two existing static software nodes are added to the SP11
  group: `ssam_node_tmp_perf_profile_with_fan` and
  `ssam_node_fan_speed`. Both are already used by the SP9, SL5, SL6,
  SLS2 and other groups.
- **2.3** Category: hardware enablement, in the same class as a device-
  ID or quirk table entry.
- **2.4** Obviously correct. Both nodes are reused unchanged. Neither
  driver's probe talks to the EC:
  - `surface_platform_profile_probe()` reads the `has_fan` property and
    registers the profile.
  - `surface_fan_probe()` registers hwmon.

  The EC is only queried when userspace reads or writes. Blast radius is
limited to machines matching `microsoft,denali`.

### Phase 3: Git history
- **3.1** The SP11 group comes from c4a069095395e ("Add Surface Pro 11
  (QCOM)"), first in v7.0. It is in this tree.
- **3.2** There is no Fixes: tag to follow.
- **3.3** This is patch 3/3 of "SSAM registry fixes for Surface Pro 11".
  Patches 1/3 (f1db1b80190b6, as e21ef74d28e2f here) and 2/3
  (ee2e7315dedcd, as f599eae255a21 here) are already in 7.3.6. With them
  present, the context matches exactly.
- **3.4** The author wrote the SP11 QCOM enablement. The maintainer
  reviewed and applied the patch.
- **3.5** No new prerequisites. Both node definitions (lines 86 and 99)
  and both drivers exist in this tree.

### Phase 4: Mailing list
- **4.1** `b4 dig` found only v2 0/3 (2026-09-18). The applied version
  is the latest one.
  - The v1 review is Ilpo's reply on the 2/3 thread, fetched with lei:
    "Please add Fixes tags to this and patch 1 and send v2."
  - So the maintainer deliberately left patch 3 without a Fixes tag,
    treating it as enablement rather than a fix.
  - There were no NAKs or objections.
- **4.2** The original To/Cc covered Maximilian Luz (SSAM maintainer),
  Hans de Goede, Ilpo, platform-driver-x86 and LKML. Ilpo replied and
  applied the series.
- **4.3** There is no bug report. The cover letter calls the series
  "important fixes" for SP11.
- **4.4** The series is one file, +3/-2 overall. Patch 3 is independent
  of patches 1 and 2 except for the diff context.
- **4.5** Stable precedent, checked in ~/stable-queue:
  - 002adda09bc1c ("Add fan and thermal sensor support for Surface
    Laptop 5") is the same kind of change: nodes added to an existing
    model group. It shipped in 6.10.11.
  - Several "Add support for <model>" registry patches also shipped,
    including SP11 itself in 6.13.11.

### Phase 5: Semantics
- **5.1** No functions change, only a static data table.
- **5.2** The group is selected through `ssam_platform_hub_of_match`
  "microsoft,denali" (line 512). The registry instantiates the nodes and
  SSAM bus matching binds the drivers: TMP SAM 0x00/0x01 for the
  profile, and FAN 01:05:01:01:01 for the fan.
- **5.3/5.4** The EC is reached only through the sysfs platform_profile
  write path and the hwmon read path, both triggered by userspace.
- **5.5** The same two-node pattern is used in at least five other
  groups (lines 269–380).

### Phase 6: Local tree
- **6.1** v7.3.6. The SP11 group, both nodes and both drivers are
  present.
- **6.2** `git apply --check` of the upstream diff against HEAD succeeds
  cleanly.
- **6.3** Nothing equivalent is already applied.

### Phase 7: Subsystem
- **7.1** Surface platform drivers. This is peripheral: only one machine
  model is affected.
- **7.2** The area is active, with three SP11 patches this cycle.

### Phase 8: Impact and risk
- **8.1** Only Surface Pro 11 (Snapdragon X) users are affected.
- **8.2** Without the patch, users cannot switch performance profiles or
  see fan speed. This applies on every boot of that device.
- **8.3** Severity is low to medium: missing hardware functionality, no
  crash or corruption.
- **8.4** Risk is very low: two table entries for one DT compatible,
  reusing nodes proven on other Surface models, with probes that never
  touch the EC. The worst case is a sysfs write error on SP11. The
  benefit is moderate for those users.

### Phase 9: Synthesis
- **For:**
  - Tiny, data-only enablement of existing drivers on hardware this tree
    already supports. This is the device-ID/quirk-table exception class.
  - Applies cleanly, and the sibling patches 1 and 2 are already in
    7.3.6.
  - Reviewed by the maintainer.
  - There is direct stable precedent (the Surface Laptop 5 fan/thermal
    enablement in 6.10.11).
- **Against:**
  - Not a bug fix. The maintainer asked for Fixes tags on patches 1 and
    2 only.
  - No Tested-by.
- **Stable rules:**

| Rule | Result |
|---|---|
| Obviously correct | PASS |
| Real issue | PASS (missing hardware functionality, not a defect) |
| Important | Borderline, enablement only |
| Small | PASS (+2 lines) |
| No new API | PASS (existing drivers and interfaces) |
| Applies | PASS |

- **Exception category:** enabling already-supported hardware on a
  device this tree supports, like a device-ID or quirk entry.
- **Decision:** On balance YES. The risk is near zero and confined to
  one machine. It completes a 3-patch series whose other two patches are
  already in this tree. Prior stable practice accepted identical changes
  to this table.

### Verification
- [Phase 1] Read upstream 6a0380e794ad7 with `git show` on
  origin/master: the tags are as listed above, with no Fixes: or
  Reported-by:.
- [Phase 2] Diff is +2 lines in `ssam_node_group_sp11[]`. Both node
  definitions are at lines 86 and 99 and used in 5+ other groups.
- [Phase 2] Read `surface_platform_profile_probe()` and
  `surface_fan_probe()`: neither sends EC requests at probe.
- [Phase 3] `git describe --contains c4a069095395e` gives platform-
  drivers-x86-v7.0-1, so SP11 QCOM support is in v7.0+.
- [Phase 3] Series patches 1/3 and 2/3 are already in this tree
  (f599eae255a21, e21ef74d28e2f), checked with `git log` on the file.
- [Phase 4] `b4 dig -a`: only v2 found. `b4 dig -m` thread: Ilpo's b4-ty
  "applied" reply.
- [Phase 4] lei fetch of v1: Ilpo asked for Fixes tags on patches 1 and
  2 only.
- [Phase 4] ~/stable-queue: 6.10.11 carries 002adda09bc1c (SL5
  fan/thermal nodes), and 6.13.11 carries the SP11 registry addition.
- [Phase 5] OF match "microsoft,denali" selects `ssam_node_group_sp11`
  (line 512).
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream diff is clean.
- [Phase 6] Kconfig: `SURFACE_PLATFORM_PROFILE` depends on ACPI and
  SURFACE_AGGREGATOR_REGISTRY. `SENSORS_SURFACE_FAN` depends on
  SURFACE_AGGREGATOR and SURFACE_AGGREGATOR_BUS. Both exist in this
  tree.
- UNVERIFIED: no Tested-by. Correct behaviour on SP11 hardware is
  assumed from the author's statement that the EC exposes these
  interfaces.

**YES**

 drivers/platform/surface/surface_aggregator_registry.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index 2cb8278d98eac..061d4a567a061 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -410,7 +410,9 @@ static const struct software_node *ssam_node_group_sp11[] = {
 	&ssam_node_hub_kip,
 	&ssam_node_bat_ac,
 	&ssam_node_bat_main,
+	&ssam_node_tmp_perf_profile_with_fan,
 	&ssam_node_tmp_sensors,
+	&ssam_node_fan_speed,
 	&ssam_node_hid_kip_keyboard,
 	&ssam_node_hid_kip_penstash,
 	&ssam_node_hid_kip_touchpad,
-- 
2.53.0

