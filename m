Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874330;
	b=VzO8wagYXF2S/+elf8g5xlu/S93XFcgn78FV0rMM+gLf4PHj6UaBJc6/VVzR1s4wJpLM
	 uYTJUikN67x58OxLpEHtayKu2LTMUTdoKQonOop0pw3yvd3+oIV5qbDndpeFcytVsv31U
	 MwTOneHAekIBCA6WL9AzBKDDmNm7EyJRi1o/e5F+AQdDKunrUfuZxS/+N9+hvpOGJrLK4
	 NUHCgRZvClA8tqtIouW8Mb8vXk33BUNIOJKV+K/akrsxF6MO2FlYR27ywwG6aRa84z3V+
	 B/MXMofrHA5WnkywhwORSRQuFtIFkIWLVAdeOgncWlwuTLYjwOGKMhSCCv3poHaspjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=GSLIXdJ2aqnVSNk6KTH0Oz1rZ/gRrXopR/6Xin/JVrY=;
	b=hclHhTaBlgPDKZp4r5NriEoAWAAheOUSqUxZtBaY1dfNI+LXwEUzeYksbtBRTvpwhJCc
	 eG5nmLo99cB4LN5uCg4OuEYtpevK6Q0Q3KF/kZiohqR9SgiD8iGGjpq4HQ3d04ng2PmdR
	 t3iNkCTnweMYtWfqrvRAf6atBsqZBb3BJrfjMtm192X7yGj8Rfr1MEKEMWDSCFi3M23Bu
	 wzOK5VwtFadUg7qfraculng/t29SlDv5TFg+eUpU/1ND7QoTt0L3hUnlLlzYyEliLO8Hx
	 nDj66LM2ffaq3LoYKQooSfsRYSH7ftkxJzxhtDJBL11sSHMxhAGgj1fKwKL/bKumNwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzxQ3ELs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DEC6108ED3;
	Mon, 21 Dec 2026 17:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzxQ3ELs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65371F000DE;
	Mon, 21 Dec 2026 17:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874329;
	bh=GSLIXdJ2aqnVSNk6KTH0Oz1rZ/gRrXopR/6Xin/JVrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LzxQ3ELsd5MA2A1RLEFaLp6e/XHQveEm5RcoVuRVZXlP1QdZW/JM8nGqucbNRgzkt
	 dmjZFBHoro0/nrYIUcMfUmmr9lLpKnjd91N/2ZURefpeIv1R7XluNb4VRFlGXPOFJy
	 wglNRC7qsKTlim/qdHanb0rH0q+YThQd4TxmBRT9vsOI+eoWCQRj2376qkzOTtkCYK
	 k0Adig8AzHuP219LZn+qX66MKhyi5q5zIOGe4RBtlDuJEiNeTqlMehU3SPuDb+xSpB
	 2C+E+zmCx/UV/T70qEk/M7/w4ff93743/gqWqk3S1JG31iH7zNel8LENYnJGhmfVgJ
	 aoZMNf90cwSUg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Antheas Kapenekakis <lkml@antheas.dev>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] platform/x86: oxpec: Add OneXPlayer 3 quirk
Date: Mon, 21 Dec 2026 11:58:38 -0500
Message-ID: <20261221171316.1184659-603-sashal@kernel.org>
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

From: Antheas Kapenekakis <lkml@antheas.dev>

[ Upstream commit 493f34eacd779e6551e5405440008ea5488c22b0 ]

The OneXPlayer 3 is a new Intel device by OneXPlayer. It uses the same
registers as the G1 Intel edition. So, add a quirk for it. Battery
bypass, capacity limits, fan curves, fan tachometer, and turbo button
override were confirmed to work.

Signed-off-by: Antheas Kapenekakis <lkml@antheas.dev>
Reviewed-by: Derek J. Clark <derekjohn.clark@gmail.com>
Link: https://patch.msgid.link/20260920190438.3444923-2-lkml@antheas.dev
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# platform/x86: oxpec: Add OneXPlayer 3 quirk (upstream 493f34eacd779),
checked against v7.3.6

**Verdict: YES.** This is a 7-line DMI table entry for an existing
driver, and it applies cleanly here.

## Phase 1: Commit message
- **1.1** Subsystem `platform/x86: oxpec`. Verb "Add". It adds a DMI
  match so the OneXPlayer 3 (Intel) uses the existing `oxp_g1_i`
  register layout.
- **1.2** Tags:
  - SoB: Antheas Kapenekakis (author).
  - Reviewed-by: Derek J. Clark (regular reviewer for this driver).
  - Reviewed-by and SoB: Ilpo Järvinen (pdx86 maintainer).
  - Link: patch.msgid.link/20260920190438.3444923-2-lkml@antheas.dev.
  - No Reported-by, Fixes: or Cc: stable.
- **1.3** The OneXPlayer 3 uses the same EC registers as the G1 Intel.
  The author lists what was confirmed working: battery bypass, charge
  limits, fan curves, fan tachometer and turbo button override.
- **1.4** Not a hidden bug fix. It is hardware enablement through a DMI
  quirk entry.

## Phase 2: Diff
- **2.1** One file, +7/-0, a single hunk in `dmi_table[]`. No code logic
  changes.
- **2.2** Before: `dmi_first_match()` in `oxp_platform_init` finds no
  entry for board "ONEXPLAYER 3" and returns -ENODEV, so the driver
  doesn't load. After: the board matches with `driver_data = oxp_g1_i`.
- **2.3** Category (h): a DMI quirk or ID table addition.
- **2.4** `DMI_EXACT_MATCH` on board name plus a vendor match is the
  same pattern as about 30 sibling entries. Only that DMI board is
  affected, so regression risk is close to zero.

## Phase 3: Git history
- **3.1** `oxp_g1_i` came in with b369395c895bf ("Add support for the
  OneXPlayer G1"), which is in this tree. The neighbouring entries are
  all in v7.3: Super X (0b6573e23acc7, v7.2) and X2 Mini Pro
  (1b3c0028dc060, v7.3).
- **3.2** There is no Fixes: tag. This is patch 2/2 of a series. Patch
  1/2 ("Fix Apex charge limit control", upstream 0ccdf9a1381c7) is
  already in this tree as 8b6c2c832b99f (v7.3.4).
- **3.3 / 3.5** `git diff HEAD 493f34eacd779 --
  drivers/platform/x86/oxpec.c` shows only the 7 added lines. The local
  file is identical to the upstream parent, so there are no missing
  prerequisites.
- **3.4** The author has written most of the recent oxpec device
  additions, and the driver has many prior "Add support for <device>"
  commits.

## Phase 4: Mailing list
- **4.1** `b4 dig` found a single v1 revision, posted as 2/2 on
  2026-09-20. Derek Clark gave Reviewed-by on this patch. Ilpo applied
  the series as-is, with a non-blocking remark: future variants should
  use a struct in `.driver_data` instead of growing switch/case blocks.
- **4.2** Recipients: platform-driver-x86, LKML, Derek Clark, Joaquín
  Aramendía, Hans de Goede, and a OneXPlayer (one-netbook.com) contact.
  There were no NAKs.
- **4.3** Not applicable: no bug report.
- **4.4** Patch 1/2 is already in 7.3.y. This patch doesn't depend on
  it, since only context lines differ.
- **4.5** A lei search found only the original thread and the v7.4-1
  pdx86 pull. There was no stable-list discussion.

## Phase 5: Semantic analysis
`dmi_table` is read by `dmi_first_match()` during init and used by
`MODULE_DEVICE_TABLE(dmi)` for autoload. The `oxp_g1_i` paths (hwmon
pwm/fan, charge behaviour and threshold, turbo toggle) all exist in this
tree; there are 10 `case oxp_g1_i:` sites. Those paths can only be
reached on hardware whose DMI matches.

## Phase 6: Local tree
- **6.1** v7.3.6. The driver, the `oxp_g1_i` enum value and all its
  handling are present.
- **6.2** Applies cleanly (`git apply --check` passed).
- **6.3** No earlier OneXPlayer 3 entry exists in the tree.

## Phase 7: Subsystem
Peripheral: an x86 handheld platform EC driver. It is actively
developed, and device-ID additions to it are routine.

## Phase 8: Impact and risk
- **Who is affected:** only OneXPlayer 3 owners. Without the entry they
  get no fan control, charge limiting or turbo button handling under
  Linux.
- **Severity:** hardware enablement (missing functionality), not a
  crash.
- **Risk:** very low. It is a data-only table entry, exact-matched on
  board name.

## Phase 9: Synthesis
- **For:** this is the device-ID/quirk exception, adding an entry to an
  existing driver that reuses an existing, fully supported board
  profile. It is tested on real hardware, reviewed by two people
  including the maintainer, applies cleanly, and its sibling patch is
  already in 7.3.y.
- **Against:** it fixes no bug in the strict sense, and it is new
  hardware.
- **Stable rules:**
  1. Obviously correct and tested: PASS.
  2. Real user issue: PASS, the hardware doesn't work without it.
  3. Important: PASS under the device-ID exception.
  4. Small: PASS, 7 lines.
  5. No new API: PASS.
  6. Applies here: PASS.
- **Exception category:** device ID / DMI quirk for an existing driver.

## Verification
- [Phase 1] `git show 493f34eacd779`: tags as listed. It is the 7-line
  upstream commit.
- [Phase 2] Read `dmi_table` and the board enum in the local `oxpec.c`.
  `oxp_g1_i` exists with 10 case sites, and init returns -ENODEV when
  `dmi_first_match` fails.
- [Phase 3] `git describe --contains`: Super X is in v7.2, X2 Mini Pro
  in v7.3. The Apex fix 8b6c2c832b99f is in v7.3.4 with upstream
  0ccdf9a1381c7.
- [Phase 3] `git diff HEAD 493f34eacd779 -- oxpec.c` = +7 only. No
  missing prerequisites.
- [Phase 4] `b4 dig -a`: single v1 revision. `b4 dig -m`: Derek R-b on
  2/2, Ilpo applied as-is with a style remark, no NAKs.
- [Phase 4] lei search: only the original thread and the v7.4-1 pull.
  Nothing on stable.
- [Phase 6] `git apply --check`: applies cleanly to v7.3.6.
- UNVERIFIED: the author's hardware-test claim; there is no independent
  Tested-by.

**YES**

 drivers/platform/x86/oxpec.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/oxpec.c b/drivers/platform/x86/oxpec.c
index 38c272995437e..c4c4babe8e307 100644
--- a/drivers/platform/x86/oxpec.c
+++ b/drivers/platform/x86/oxpec.c
@@ -223,6 +223,13 @@ static const struct dmi_system_id dmi_table[] = {
 		},
 		.driver_data = (void *)oxp_g1_i,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "ONE-NETBOOK"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "ONEXPLAYER 3"),
+		},
+		.driver_data = (void *)oxp_g1_i,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "ONE-NETBOOK"),
-- 
2.53.0

