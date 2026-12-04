Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388788;
	b=EyDbP7+xH5OCf1lTTC49SNBQLqusHrhxBOkPGd5jXouhxKsHDBYUfNS7qLvkFsDMdl0G
	 HUgbiBG26kTe+1LSGyHvAN7USJRrj9HwaMiT/EO1dFfhReKrXPp4inB+mNkElmAH7P/b5
	 XVAuWa/hHM6YKatL5N3/h7gNH/E/oK3K/rLjRVozE+rTTCfzJNdH7PLBGtgoYcghECC9b
	 uHss2M+0vXo4vhilKPQ+iMF449/9RDHR33+/BrSc6fdPjvY+9bRCKobHeDli1fP8ibQmk
	 WjL/E7kRc2fQww7fkXx3totSy8qsuHwSA1sbyLmdITCSD7w4ZU5MV0OvVwat5Os7AUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iVtyNYBLUqQpfiET60BNTXlQNwFjXvLbn05z8zXjwQU=;
	b=rnjqMisDFppUbZjwkEyUIsTLRwvUWFnouym4FwtNYJ7lL+vcdFC8W9ab0RoDQu4WdSmP
	 VjRtcH5sSXA9p4mlYDM5PcxAW27TFrTIDHkNmFV2nOmlm0/Zcp2h23nJpysQxqz+09BHe
	 j4TDInnF8ix6Gbm/NeFv4b1Q4u+i32MamQ6SwwxtveLQu+hcSvzfKmQD2aWpKxxpaswxO
	 XpJrF9i9iJ3KtNjfeL8awTMfCXTTOsdSI5L7NG4cTJG2cgo23qo8psb3c/OL3wMzYkZcQ
	 RQVzzsHJU4AC4IlrheQyyn5fUPEURoQefx02D3o+2ZVFlNNTrRVE0GAXUYDkDlQlgMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0O8QFmM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5896C606A32D;
	Fri,  4 Dec 2026 12:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0O8QFmM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FD481F00931;
	Fri,  4 Dec 2026 12:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388787;
	bh=iVtyNYBLUqQpfiET60BNTXlQNwFjXvLbn05z8zXjwQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0O8QFmM9iFcoe4fw46YlwH8ogvbphBafedRXT5pb/8v2veurHIlMrljvbFxwUkIe9
	 VZApAUWG5o+AFSsSywoPnV4uxqiDWU/Be4ijkCoi6O034laC2NB5OQvi0sWlNrc+Hg
	 7eVYWTjb9fpcPtgJahWmrSYeLWEz9xHTUWERorSM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cristian-Marian Fotache <cristianmarianfotache@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0751/1059] Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
Date: Fri,  4 Dec 2026 19:04:42 +0900
Message-ID: <20261204100703.450718686@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit b9fd2f07df77076f83a58fe7a5640cbcbc5a61ff ]

This reverts commit 2a8ee6897302ca12ff39e8eb180503956797c60c.

We've received a regression report due to this commit, and it turned
out that the PCI SSID for this quirk entry is too generic (10ec:111e)
that may match with several different models.

Usually a workaround would be to apply the quirk for a more unique ID
such as codec SSID, but in this case, unfortunately, the codec SSID is
also 10ec:111e, so BIOS is in a premature state.

For addressing the regression, revert the change for now.

Fixes: 2a8ee6897302 ("ALSA: hda/realtek: Fix silent speaker on Higole F9B")
Reported-by: Cristian-Marian Fotache <cristianmarianfotache@gmail.com>
Closes: https://lore.kernel.org/CACGjpbf73XdwrG34ffjmYU3ZYuStPpFNXf9w+AGYcTmLyHCN_w@mail.gmail.com
Link: https://patch.msgid.link/20261123093436.48511-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index a78b23d922ea2..f233885f2eb37 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -10289,7 +10289,6 @@ static const struct snd_pci_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x10cf, 0x1757, "Lifebook E752", ALC269_FIXUP_LIFEBOOK_HP_PIN),
 	SND_PCI_QUIRK(0x10cf, 0x1845, "Lifebook U904", ALC269_FIXUP_LIFEBOOK_EXTMIC),
 	SND_PCI_QUIRK(0x10ec, 0x10f2, "Intel Reference board", ALC700_FIXUP_INTEL_REFERENCE),
-	SND_PCI_QUIRK(0x10ec, 0x111e, "Higole F9B", ALC290_FIXUP_MONO_SPEAKERS),
 	SND_PCI_QUIRK(0x10ec, 0x118c, "Medion EE4254 MD62100", ALC256_FIXUP_MEDION_HEADSET_NO_PRESENCE),
 	SND_PCI_QUIRK(0x10ec, 0x119e, "Positivo SU C1400", ALC269_FIXUP_ASPIRE_HEADSET_MIC),
 	SND_PCI_QUIRK(0x10ec, 0x11bc, "VAIO VJFE-IL", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
-- 
2.53.0



