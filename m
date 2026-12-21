Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874656;
	b=0zQqfsu7J1GaZVNlB9feWchidBnxB6KLGsIs7Fp0FntxtFg9MLf3k2fnsKAl1adm1Zp2
	 g/hJdHyVmyRDm9aEmGvntN1Wg4nwk04kX+b00LFzErJS2qUEchzMwNB4MrX3hZGy8tESu
	 CsikH4Yj/8K6wRecwECLhRJNkOQD9VQQrAsD9ba/EIYBwHQvPU4HOZBd0TY8+cl73KhMQ
	 i2dg9rcYN5M4Pp+/jVt2C6dGdsi8Toml6ijp75Ehe4XglYtInYOpgArPE7nOYDHhI5G5K
	 fD43Z8rOM5M/dJ0dlMs9iZt/Sh1c6WIK/Bv0guo+IyjrMcwWgeIiRO0iqxE58EWyeQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tb/1tiqareXkrTh2rq+h7gHui3JWSeWwHMKKt4747B0=;
	b=0QQTqcenJ4glAgRFwNIJDGsqS3+F08SLJBUS8FiYle3VWFnGrF7iYyq19Dbt2R4yz6TW
	 K4BbpqkuF+zRj83S+w8ChYrAyXw0p4PPQ5ip57/KxuGbAigwHHaBGX/zpIy3aifJZlPfR
	 YOqLr78djqYIicD8/dOCrnafK5SMCmZZ07J4S8joajEqj/a/TJep6Wlqr4+WqRidrYhpV
	 n5btW0RrFY3PLLw+9QqSJ6lDpXX1V4bEliEQswx/yAUIax0WvEOWhmBPB3l8E9L6qknUR
	 m91S50OJrQxySU0N0y/RTvjeTilc11h6U8Uz2M3bySExbaTKvfpCeAc6Cpe+vJI9GpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcH9K7u9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84DE60B376A;
	Mon, 21 Dec 2026 17:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcH9K7u9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9D11F000D9;
	Mon, 21 Dec 2026 17:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874656;
	bh=tb/1tiqareXkrTh2rq+h7gHui3JWSeWwHMKKt4747B0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RcH9K7u9+5dAeFfr7224LFCn787mqLEIqvLKnRVzL3FyZKAnDx6q9yeOKxGXVoDVi
	 Z1AcMaNyivI6tMAVkHW8909b+9jcfof1Vn2cgmJJWl3hk1xG8KIwkkBHBBSsjIX+yn
	 pzmVIDfEgPoZMutbzSuv0OuJZf5tbmnCncinvBckU6IIVinZm63+lEszDi/vzvtin9
	 l5Rou8czSzBUxZnpBTvuoWw9LNxkNSmLvYhtUw2Pvkbh9A5srwrkv2PuiVvELOBL+M
	 9CGScMdA+ot9G4Mz4KNjCkmI9+XYCdCTOXz2EVJCFrHtyabg3rj2ERLxYhf1ExbC1o
	 U+TI5eNauMsgw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A17 HX D8WFKG
Date: Mon, 21 Dec 2026 12:01:44 -0500
Message-ID: <20261221171316.1184659-789-sashal@kernel.org>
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

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit 5195b34346115843961b20fbf39297a0ae4f5a48 ]

The DMIC (digital microphone) does not work on the MSI Crosshair A17
HX D8WFKG because the ACP6x machine driver lacks a matching DMI
quirk. Add the DMI entry so the driver binds correctly and the DMIC
is functional.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221928
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261015074149.426882-1-zhangheng@kylinos.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should go into 7.3.6. It's a 7-line DMI quirk for a laptop's
internal mic, the driver and quirk table already exist in this tree, and
the patch applies cleanly.

## Phase 1: Commit message

- **1.1 Subject:** `ASoC: amd: yc:`, verb "Add". It adds a DMI quirk so
  the built-in digital mic (DMIC) works on the MSI Crosshair A17 HX
  D8WFKG.
- **1.2 Tags:**
  - `Closes:` bugzilla.kernel.org #221928 (a user bug report).
  - Author's SoB: Zhang Heng (kylinos.cn). Maintainer SoB: Mark Brown
    (ASoC).
  - `Link:` to the patch on lore.
  - No Fixes:, Reported-by:, Tested-by: or Reviewed-by: tags.
- **1.3 Body:** the internal mic doesn't work because the ACP6x machine
  driver has no matching DMI entry. The driver never binds, so no
  capture device is created.
- **1.4 Hidden bug fix?** No. It is plainly a hardware quirk, which is
  an accepted stable exception.

## Phase 2: Diff

- **2.1 Inventory:** one file, `sound/soc/amd/yc/acp6x-mach.c`, 7 lines
  added, 0 removed. It adds one entry to `yc_acp_quirk_table[]`.
- **2.2 Before/after:**
  - Before: on this laptop, `dmi_first_match()` in `acp6x_probe()` finds
    nothing. The firmware doesn't give a usable
    `AcpDmicConnected`/`_WOV`, so `platform_get_drvdata()` is NULL and
    probe returns `-ENODEV`. There is no DMIC.
  - After: the DMI entry matches, the drvdata is set to `&acp6x_card`,
    and the card registers.
- **2.3 Category:** hardware workaround (h), a DMI quirk table entry.
- **2.4 Quality:** obviously correct and identical in shape to dozens of
  neighbouring entries. The match needs both vendor "Micro-Star
  International Co., Ltd." and the product-name substring "Crosshair A17
  HX D8WFKG". No other machine is affected. It doesn't overlap the
  existing "Crosshair A16 HX D7WFKG" entry. Regression risk is
  essentially zero.

## Phase 3: Git history

- **3.1 Blame:** the quirk table and the `acp6x_probe()` DMI fallback
  are long-standing code (the yc ACP6x machine driver dates from the
  ~v5.16 era). The neighbouring MSI entries are already in this tree
  (lines 514, 521).
- **3.2 Fixes: tag:** none. This is a quirk addition, so there's nothing
  to follow.
- **3.3 File history:** the file gets a steady stream of quirk additions
  (HP OmniBook 3, Acer Aspire Go 15, Lenovo V15 G6, ThinkPad E16 Gen 2,
  Acer Nitro AN17-41, HP 255R G10, Alienware m18 R1). Many of these are
  already in this 7.3.y tree. The sibling `f7074624bafc4` ("Add MSI
  Crosshair A16 HX D7WFKG to quirk table") is the same kind of change
  and is present here.
- **3.4 Author:** an occasional contributor of quirks; it was applied by
  the ASoC maintainer, Mark Brown.
- **3.5 Dependencies:** none. It uses only `acp6x_card` and `DMI_MATCH`,
  both already present.

## Phase 4: Mailing list

- **4.1** I found the thread on lore with `lei q` by message-id
  20261015074149.426882-1-zhangheng@kylinos.cn. It holds the v1 patch,
  dated 2026-10-15, and Mark Brown's "Applied to broonie/sound for-7.4"
  reply (upstream `5195b3434611`). There was only one revision, with no
  objections or NAKs.
- **4.2** The patch was applied by the subsystem maintainer.
- **4.3** I did not fetch bugzilla #221928. Its contents are unverified,
  but the `Closes:` tag itself confirms a user-filed report.
- **4.4** It's a standalone single patch, not part of a series.
- **4.5** There's no stable-specific discussion in the thread.

## Phase 5: Code semantics

- **5.1 Functions:** no function changes; only the static
  `yc_acp_quirk_table[]` data.
- **5.2–5.4 Reach:** the table is read only by `acp6x_probe()` through
  `dmi_first_match()`, when the `acp_yc_mach` platform device probes at
  boot or module load. Only machines whose DMI matches are affected.
- **5.5 Similar patterns:** many identical MSI, ASUS, Lenovo and HP
  entries in the same table.

## Phase 6: Local tree

- **6.1 Code present:** yes. The local tree is v7.3.6 (`git describe`
  and the Makefile both say 7.3.6), and the context entries ("Bravo 15
  B7ED" at line 514 and "Bravo 15 C7VE" at line 521) are there. The
  upstream commit `5195b34346115` is on origin/master (`git describe
  --contains`: next-20261016).
- **6.2 Apply:** `git apply --check` of the hunk succeeds on this tree,
  so it applies cleanly.
- **6.3 Already fixed?** No. Grepping `sound/` for "Crosshair A17" /
  "D8WFKG" finds nothing.

## Phase 7: Subsystem

- **7.1** ASoC AMD ACP6x (Yellow Carp/Rembrandt) machine driver.
  PERIPHERAL, limited to users of this laptop model.
- **7.2** Actively maintained, with frequent quirk additions that
  routinely go to stable.

## Phase 8: Impact and risk

- **8.1 Who is affected:** owners of the MSI Crosshair A17 HX D8WFKG.
- **8.2 Trigger:** every boot on that laptop.
- **8.3 Failure:** the built-in microphone doesn't work at all. That's a
  functional hardware failure, MEDIUM severity, but total loss of a
  device feature.
- **8.4 Benefit vs risk:** high benefit for affected users, near-zero
  risk (data-only, DMI-gated). Strongly favourable.

## Phase 9: Synthesis

**For:**
- It's in the explicit hardware-quirk exception category.
- There's a user bug report.
- 7 data-only lines, applied by the maintainer.
- Applies cleanly to 7.3.6.
- The sibling Crosshair A16 entry is already present.

**Against:** nothing.

**Unresolved:** I didn't read the bugzilla entry itself.

**Stable rules checklist:**
1. Obviously correct: PASS. It's a trivial table entry.
2. Fixes a real bug: PASS. The mic doesn't work and there's a bugzilla
   report.
3. Important issue: PASS under the quirk exception (hardware non-
   functional).
4. Small: PASS, +7 lines.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS (verified with `git apply --check`).

**Exception category:** hardware quirk (DMI quirk table entry).

## Verification
- [Phase 1] Parsed tags: `Closes:` bugzilla #221928, `Link:` msgid, SoBs
  from Zhang Heng and Mark Brown.
- [Phase 2] Diff: one 7-line struct added to `yc_acp_quirk_table[]`.
  Read `acp6x_probe()` (lines 940–995) and confirmed that with no DMI
  match and no ACPI DMIC property, probe returns `-ENODEV`.
- [Phase 3] `git log -- sound/soc/amd/yc/acp6x-mach.c`: steady quirk
  additions. Sibling `f7074624bafc4` (Crosshair A16) is present.
- [Phase 4] `lei q` by message-id: two messages (the v1 patch and Mark
  Brown's "Applied … for-7.4", upstream `5195b3434611`). No objections.
- [Phase 6] `git describe HEAD`: v7.3.6. Context lines exist at lines
  514/521. `git apply --check` passes. No existing A17/D8WFKG entry.
- [Phase 6] Upstream commit `5195b34346115` is on origin/master; `git
  describe --contains`: next-20261016.
- UNVERIFIED: the contents of bugzilla #221928 (not fetched).

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index d60d7cd09ce06..81124d0a0e5aa 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -514,6 +514,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 B7ED"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A17 HX D8WFKG"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

