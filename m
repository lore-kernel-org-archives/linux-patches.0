Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874240;
	b=Cop87ZxPMpZ2R5q5X1iegYvPoubo3zf/xZqrTuGNXPgskimTEmHAGcQNQyTisOqTjDWX
	 +mjR6CD/wLkIZliE5X9JLsLdCtOF5xQHALHj97hmTT00f6vfPzJk9N7QcWarg1CGTIw7Y
	 Y2jXcG1k68xrrMkREC8RtJ527IZDY3IXoCZ5qUMHn0vh0S2uy9/bcyVYEzkl4bO20Ls+p
	 GwNVojPQDnyVyvyNgQHANz3Jy6g6dGyYIrcfwfDYC+hwD08utMwRuJcihZn8sdbxzFUJ7
	 SakMbB7BIdkjwhvk3FB8UHopB2Z54M/XtyyO8yfnxiF/0vY7mcFfI3R7YRrcyX0XOlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=uS2xVFBvnRuh8hQoULhCFNeDFjHJSDcDquU8LdX7d3c=;
	b=dB7M5ny34drTJJGsdXuwl0R/FxBK7+Y6PbFMKX7+l8vGemAd+AwiqBn4IzLVGNehedyH
	 f2uO7XPnNRVVSKNH+YrBoxCSfQ5qdDmaZMACrtavJMW6A7ULxY5PClvExz0g6sjmDKmMU
	 vADiUaj1kiPB6AbcBi9RG2KCegzVBI/T0NChRQwOy15GWZ2FxRSHpyqp6ZyCCsVh8HWvS
	 nGN0ZY++RI55+gHp4bz2gUXTuBCYOvskp3kxdHcu3FrX1XLjM11xoSK5tRDsx6mzIchnZ
	 aDgM1lFkVfLeWUfT8lJXd2nTVGTSWuAd9EoAFBoDWJ2W6Rxsnzf+jkM8lUbwawpDeEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRp2ZwMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEC360FB69D;
	Mon, 21 Dec 2026 17:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRp2ZwMD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0FE1F008B4;
	Mon, 21 Dec 2026 17:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874240;
	bh=uS2xVFBvnRuh8hQoULhCFNeDFjHJSDcDquU8LdX7d3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nRp2ZwMDpBQwxlNxisZLkFO1zCPa3gMJbV5uZgUxjU5/091aSgM073OOQxo8Q7vF9
	 eM/JDXIwBWpquCoX/zV3fQPPaYgxeRtguAzsKRE5zyMwU2DJrEehB3E8PXVxoDAX3P
	 HkwrqROgITkKyfi+jCaqsNJpU28+wYJGD2qil58xneb3c//oorZd8n0ckYVf8/5/m3
	 0YNLyv/m/J3FOAcFoyHzPsX+4HhTFNP+HOq0P+06GXMSTp9OceITkBAFoQw7esrEpC
	 rbYHJRqFOQKrO6gvL/Xdos1P56khj0WkVKJM1MifJaSES9wvbWKT72uK1QJS+sTkXe
	 5tJRev1quSbIg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Daniel Golle <daniel@makrotopia.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux@armlinux.org.uk,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: sfp: add quirk for TP-LINK SM410U
Date: Mon, 21 Dec 2026 11:57:52 -0500
Message-ID: <20261221171316.1184659-557-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Daniel Golle <daniel@makrotopia.org>

[ Upstream commit 01b99e9d0d6260846e4256abb0d500d7985a8215 ]

The TP-LINK SM410U is a 2.5G copper module which is based on RealTek
RTL8221B, but doesn't seem to offer any way to access the PHY over I2C.
Add a quirk to disable in-band which isn't supported by the PHY.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/172a4fed74d35b1be51f4e8aba2222aa33845b08.1791679663.git.daniel@makrotopia.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# net: sfp: add quirk for TP-LINK SM410U: backport to 7.3.6?

**Answer: YES.** This is a one-line SFP hardware quirk using a helper
that already exists in this tree, and the patch applies cleanly.

## Phase 1: Commit message forensics
- **Step 1.1** Record: subsystem `net: sfp:`. The verb is "add quirk".
  It makes the TP-LINK TL-SM410U 2.5G copper SFP run without in-band
  autonegotiation.
- **Step 1.2** Record: tags are Signed-off-by Daniel Golle (author),
  Reviewed-by Andrew Lunn (PHY/phylink maintainer), Link to
  patch.msgid.link, and Signed-off-by Jakub Kicinski (netdev
  maintainer). There is no Reported-by, Tested-by, Fixes: or Cc: stable.
- **Step 1.3** Record: the module uses a RealTek RTL8221B PHY that
  cannot be reached over I2C. The PHY does not support in-band
  autonegotiation, so the host-side link has to run without it. The
  symptom (a module that does not link properly) is implied, not stated.
  No kernel versions are mentioned.
- **Step 1.4** Record: this is not a hidden fix. It is an explicit
  hardware quirk, which is an exception category.

## Phase 2: Diff analysis
- **Step 2.1** Record: `drivers/net/phy/sfp.c` gains one line (plus a
  blank line) in the `sfp_quirks[]` table. No functions change. It is a
  single-file surgical change.
- **Step 2.2** Record:
  - Before: a module with vendor "TP-LINK" and part "TL-SM410U" matches
    no quirk.
  - After: `sfp_lookup_quirk()` matches it, and `sfp_quirk_oem_2_5g()`
    runs through `quirk->support` (`sfp-bus.c:328`). That sets
    2500baseT_Full, sets the 2500BASE-X interface and clears the Autoneg
    bit.
  - Matching is exact on vendor and part (`sfp_match` with
    prefix=false), so no other module is affected.
- **Step 2.3** Record: the category is (h), hardware workaround (quirk
  table entry). Clearing Autoneg in the SFP caps makes phylink leave in-
  band AN off for this PHY-less module (`phylink.c:3818-3840`, the
  `phylink_sfp_config_optical` path).
- **Step 2.4** Record: the change is obviously correct: one table entry
  that reuses an existing, long-used helper. Regression risk is
  essentially zero outside modules whose EEPROM reads exactly "TP-
  LINK"/"TL-SM410U".

## Phase 3: Git history
- **Step 3.1** Record:
  - `sfp_quirk_oem_2_5g` was introduced by 50e96acbe1166 ("net: sfp: add
    quirk for 2.5G copper SFP", ~v6.5) for an identical module class:
    PHY not accessible, 2500base-X with no negotiation.
  - It is also used by e27aca3760c08 (FS), cd4a32e600617 (FS), and
    911e2c050963c (ZOERAX, YT8821-based).
  - All of these are present in this tree.
- **Step 3.2** Record: no Fixes: tag. This adds support for a device, so
  there is no buggy commit to trace.
- **Step 3.3** Record: the last sfp.c commits in this tree are
  03fa69146f2fe (XGSPONST2001) and f53167e29b8e9 (prefix match), both
  mainline v7.3. `git log v7.3..HEAD -- sfp.c` is empty. The patch is
  standalone.
- **Step 3.4** Record: Daniel Golle is a regular phy/sfp contributor
  (OpenWrt/MediaTek). In linux-next his only other `drivers/net/phy`
  commit is the unrelated 4b1d5d51528a2 (mii_bus hooks).
- **Step 3.5** Record: the only dependency is `sfp_quirk_oem_2_5g` and
  the `SFP_QUIRK_S` macro, and both exist in this tree. It can apply
  standalone.

## Phase 4: Mailing list
- **Step 4.1** Record:
  - `b4 dig` found a single v1, "[PATCH net-next] net: sfp: add quirk
    for TP-LINK SM410U" (2026-10-11), with no other revisions.
  - Andrew Lunn gave Reviewed-by. The patchwork bot confirms it was
    applied to net-next as 01b99e9d0d62.
  - The submitted version appended the line after ZOERAX. The committed
    version sits in alphabetical order before Turris, so Jakub reordered
    it when applying.
  - There were no NAKs and no stable discussion.
- **Step 4.2** Record: Russell King, Andrew Lunn, Heiner Kallweit and
  the netdev maintainers were all on To/Cc.
- **Step 4.3** Record: there is no Reported-by or bug link to follow.
- **Step 4.4** Record: it is a standalone single patch, not part of a
  series.
- **Step 4.5** Record: nothing about this patch on the stable list. The
  stable-queue release history shows many similar SFP quirk additions
  shipped, which is the relevant precedent:
  - 6.5.13 and 6.6.3 (FS 2.5G copper quirk, which uses the same helper)
  - 6.12.24, 6.12.50, 6.12.75, 6.12.83, 6.12.111, 6.12.117
  - 6.18.16, 6.18.24, 6.18.53, 6.18.61
  - 6.19.6, 6.19.14

## Phase 5: Code semantics
- **Step 5.1** Record: no functions are modified, only table data.
- **Step 5.2** Record: `sfp_lookup_quirk()` is called once at module
  insertion (`sfp.c:2677`, `sfp_sm_mod_probe`).
- **Step 5.3** Record: `quirk->support` is applied in
  `sfp_module_parse_caps` (`sfp-bus.c:328`), and phylink consumes the
  resulting caps.
- **Step 5.4** Record: the path is reached when a user plugs this module
  into an SFP cage. It is hardware-triggered, not a security path.
- **Step 5.5** Record: four other entries use the same helper for the
  same class of module.

## Phase 6: Local tree
- **Step 6.1** Record: the tree is v7.3.6 (`git describe`, Makefile
  7/3/6). `sfp_quirk_oem_2_5g` is at `sfp.c:486`, and the context lines
  (XGSPONST2001, Turris) are present.
- **Step 6.2** Record: `git apply --check` succeeds with "Hunk #1
  succeeded at 632 (offset -13 lines)". The missing XikeStor entry sits
  outside the diff context, so it applies cleanly.
- **Step 6.3** Record: no TP-LINK entry exists in this tree, and none is
  queued in `stable-queue/queue-*`.

## Phase 7: Subsystem
- **Step 7.1** Record: `drivers/net/phy` (SFP). Importance is IMPORTANT
  for routers and embedded networking (OpenWrt-class hardware).
- **Step 7.2** Record: the quirk table is actively maintained, with
  frequent device additions.

## Phase 8: Impact and risk
- **Step 8.1** Record: only owners of the TP-LINK TL-SM410U module are
  affected.
- **Step 8.2** Record: the trigger is inserting the module. It is
  deterministic, not a race.
- **Step 8.3** Record: without the quirk, phylink would set up the link
  with in-band AN, which the PHY does not support. The likely result is
  no link or a wrong mode; this is inferred from the identical
  50e96acbe1166 case and not directly confirmed for this module.
  Severity is MEDIUM: hardware does not work, no crash.
- **Step 8.4** Record: the benefit is moderate (the module works). The
  risk is negligible: a one-line exact-match table entry. The ratio is
  clearly favorable.

## Phase 9: Synthesis
- **Step 9.1** Evidence:
  - For: a hardware quirk using an existing helper, applied the same way
    as precedents already shipped in stable; reviewed by the phylink
    maintainer; applies cleanly; zero risk to other hardware.
  - Against: it went to net-next rather than net, and nobody tested it
    besides the author.
  - Unresolved: the exact failure symptom without the quirk.
- **Step 9.2** Stable rules checklist:
  1. Obviously correct and tested: PASS (one table line, maintainer-
     reviewed).
  2. Fixes a real issue for users: PASS (the module needs the quirk to
     link correctly).
  3. Important issue: PASS under the hardware quirk exception.
  4. Small and contained: PASS (+2 lines, one file).
  5. No new features or APIs: PASS (a quirk entry, no new code).
  6. Applies to this tree: PASS (`git apply --check` clean).
- **Step 9.3** Record: exception category is hardware quirk (an SFP
  quirk table entry).
- **Step 9.4** Record: YES.

**Summary:** without this entry, a TP-LINK TL-SM410U 2.5G copper SFP (an
RTL8221B PHY the host cannot reach) is configured with in-band
autonegotiation that its PHY does not support. The entry routes it to
the existing `sfp_quirk_oem_2_5g` handling, the same as the OEM, FS and
ZOERAX 2.5G copper modules. This is the standard SFP quirk exception,
with clear precedent in stable and no dependencies for 7.3.y.

## Verification
- [Phase 1] Read 01b99e9d0d626 in linux-next and confirmed the tags as
  listed.
- [Phase 2] Read `sfp_quirk_oem_2_5g`, `sfp_match` and
  `sfp_lookup_quirk` in this tree (exact match, prefix=false). Confirmed
  `quirk->support` is applied at `sfp-bus.c:328`, and that phylink's
  `phylink_sfp_config_optical` handles Autoneg/inband.
- [Phase 3] `git log -S sfp_quirk_oem_2_5g` shows 50e96acbe1166,
  e27aca3760c08, cd4a32e600617 and 911e2c050963c. Read the 50e96acbe1166
  message: same PHY-inaccessible, no-negotiation scenario.
- [Phase 3] `git log v7.3..HEAD -- drivers/net/phy/sfp.c` is empty.
- [Phase 4] `b4 dig -a` found a single v1 net-next submission. The lei
  thread fetch showed Andrew Lunn's Reviewed-by and the patchwork-bot
  apply notice. The submitted placement differs from the committed one
  (reordered on apply).
- [Phase 4] grep of `stable-queue/releases` found the SFP quirk
  backports listed in 4.5, including the FS 2.5G copper quirk with the
  same helper in 6.5.13 and 6.6.3.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` of the
  format-patch succeeded with an offset of -13 lines.
- UNVERIFIED: the exact runtime symptom on this module without the quirk
  (no link vs. degraded mode). The commit only says in-band is
  unsupported, and the conclusion does not depend on it.

**YES**

 drivers/net/phy/sfp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 96361584791b4..85e57a16bb529 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -645,6 +645,8 @@ static const struct sfp_quirk sfp_quirks[] = {
 	// match the part as a prefix.
 	SFP_QUIRK_F_PREFIX("OEM", "XGSPONST2001", sfp_fixup_potron),
 
+	SFP_QUIRK_S("TP-LINK", "TL-SM410U", sfp_quirk_oem_2_5g),
+
 	SFP_QUIRK_F("Turris", "RTSFP-2.5G", sfp_fixup_rollball),
 	SFP_QUIRK_F("Turris", "RTSFP-10", sfp_fixup_rollball),
 	SFP_QUIRK_F("Turris", "RTSFP-10G", sfp_fixup_rollball),
-- 
2.53.0

