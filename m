Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915046;
	b=uSAXGRC5CJvbHe6R3WHF/DNM6SFGhN9u93h3/FuTKNWg3hRzDAE4HMJ+Hm2IySLYomr+
	 eNyzC2tMxtzzsneGhCZ6Cx5zCrv3GiE7y+mUlYOQUH0dXchDlsFcU6lrxXFk7D3reAFX+
	 sUPSoUYokoxEjlk3HwQ0NUvWRi5nBWSz6X9nNGVzhCAUjeCraQ0wBHwOa1pbSi+AyTZQ3
	 BL/qh/U/ajeXMc11/nP1WN1aSZEORQD/varGV+gTCl2qlLtWLM+Rn3BX/Pj2zEm5/F+5D
	 eGGVqhcBx2sEo8zTKyuLhkYbpl0kZKtm0qhusVvC2fqxB6GKNdvPE328yKFmN9JfCMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q7MXR1FPMedy6Utc2PlmiJNyI/xkQsJW/1LsUzi2VSw=;
	b=f+ElXfFke/hmFfIJyrV3tsPNNNXaSOnN//ry34bh++xZ03gRmrtWYqdn1rBD0bJnWlGq
	 sIrIhYVkbZyw2AdsctXtuV0YzEADjxBLOFQKAGrZCpi+Lu9Sq+GaLE3sPEYv9pVL1Y1if
	 7vMigGXJH8jz3eVH4afUdjJc30da2UFbWzTx+lA3IgDrjQFSvdoYfVFvyxhXCsA7f0Lx4
	 h6r77Z/PM20CqqD7bITiFA19VyOlCDkYhrvXHGZhGhR3YxT+iI4KSMdpAkY4YPHMlOTHd
	 qwQe6NJReOYIfqi3hanny96zisq2l2V4EYOt7kwzAtnea21JpAMtGnG8XHDO878trJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wzRC7AUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D8C606A31A;
	Thu, 10 Dec 2026 15:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wzRC7AUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62261F0092B;
	Thu, 10 Dec 2026 15:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915046;
	bh=q7MXR1FPMedy6Utc2PlmiJNyI/xkQsJW/1LsUzi2VSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wzRC7AUXXzh8MELhevU9R9AulCwY6osIITU/Hf5T+sdIFk+lT82QWMKz6O62g64Cf
	 twIxa6UJ1P7nxUc70Z0vjGp8+WGQP9gSKPWDnAAG/lfsDjWgiAuHRyIvRihq7z+264
	 iUhzb/AVZ9Cm9mgYeXyApKiXSoa6tMP/MZlt5i7U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Abhiraj Dutta <abhirajdutta7@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 485/592] ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre x360 16-f2xxx
Date: Thu, 10 Dec 2026 14:39:16 +0100
Message-ID: <20261210134044.571404715@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Abhiraj Dutta <abhirajdutta7@gmail.com>

[ Upstream commit 0ad50746fc640b68c24454500a513c4fd6293d75 ]

The EU0XXX fixup already sets up the mute and mic-mute LEDs, so chaining
ALC245_FIXUP_HP_X360_MUTE_LEDS after it registers both LEDs twice
(hda::mute_1 and hda::micmute_1 appear). Use the EU0XXX fixup directly.

The original commit message also got the SSID wrong: under SOF the PCI
SSID is 103c:891e, not 103c:0000.

Fixes: e30ec632e1f0 ("ALSA: hda/realtek: Add quirk for HP Spectre x360 2-in-1 Laptop 16-f2xxx")
Cc: stable@vger.kernel.org
Signed-off-by: Abhiraj Dutta <abhirajdutta7@gmail.com>
Link: https://patch.msgid.link/20261123-hp-spectre-16-f2-led-fix-v1-1-a2a333dceeb5@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index f3cf38df18858..add8081e93626 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -8290,7 +8290,6 @@ enum {
 	ALC256_FIXUP_HEADPHONE_AMP_VOL,
 	ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX,
 	ALC245_FIXUP_HP_SPECTRE_X360_16_AA0XXX,
-	ALC245_FIXUP_HP_SPECTRE_X360_16_F2XXX,
 	ALC245_FIXUP_HP_ZBOOK_FIREFLY_G12A,
 	ALC285_FIXUP_ASUS_GA403U,
 	ALC285_FIXUP_ASUS_GA403U_HEADSET_MIC,
@@ -10702,12 +10701,6 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_spectre_x360_16_aa0xxx,
 	},
-	[ALC245_FIXUP_HP_SPECTRE_X360_16_F2XXX] = {
-		.type = HDA_FIXUP_FUNC,
-		.v.func = alc245_fixup_hp_spectre_x360_eu0xxx,
-		.chained = true,
-		.chain_id = ALC245_FIXUP_HP_X360_MUTE_LEDS
-	},
 	[ALC245_FIXUP_HP_ZBOOK_FIREFLY_G12A] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_zbook_firefly_g12a,
@@ -11114,7 +11107,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8902, "HP OMEN 16", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x890e, "HP 255 G8 Notebook PC", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x8919, "HP Pavilion Aero Laptop 13-be0xxx", ALC287_FIXUP_HP_GPIO_LED),
-	SND_PCI_QUIRK(0x103c, 0x891e, "HP Spectre x360 2-in-1 Laptop 16-f2xxx", ALC245_FIXUP_HP_SPECTRE_X360_16_F2XXX),
+	SND_PCI_QUIRK(0x103c, 0x891e, "HP Spectre x360 2-in-1 Laptop 16-f2xxx", ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX),
 	SND_PCI_QUIRK(0x103c, 0x896d, "HP ZBook Firefly 16 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x896e, "HP EliteBook x360 830 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8971, "HP EliteBook 830 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
-- 
2.53.0



