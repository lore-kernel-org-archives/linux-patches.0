Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381577;
	b=LTkUETfpPopMZ3g9m20+W/u1tWUHUCLdoDfFJe84+h1S4NjqukH17fPlwINU3uEt/w/m
	 ga60FDMh2nV2QZPstSS/Nt6BBj3dc8IVX/aauprULrK8QangSZHW1nxkQlqrgx9A3CYJB
	 LkJBa//sc6+EwBfWVJT+AJjAsMtbt+w2hNEyqwaxDbEaGkhfXnW2NmIDzuGx6GM4QiPoF
	 KYTT1f3VN6IR5tZINneuO/KpiNPwgtv/GQHtxQQCworYPUMTKK1Lgj6c9jSbZXfFgj9St
	 M5lVL534RlMurcKurEThyDIYCfumxZLAjR0bIWdMPpfQpHfuI5iLDcXXIo5JVYOuxcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhdiHI4jGZXqQXP3Hw/JufWPZ2K77NAWa0xqMvxPNb4=;
	b=G8RbadFHs52eOTy/wkomtAS+FsT5HhrKWoGbIngXBdP/FKy4AtCzHR3qmS0xb6yZs1P5
	 QWI5EDJ8Zjp9IidjxUA8bwXc+cBjuCLZVgLhgBV5v9qS8HOHnA7Z29CbPdzqJjanUzEdq
	 2QaX15ndDZTq22AHXo9L8oIBbsuzrTpvjmDZL/47wy0YKxisQ3WVai+7E2Lp9l0JxnhTj
	 hJ63pA4l9BQir6T+DY6PB1DUa+TXTz0gw0cer4kSZvOj43eCk5NklCg9wRadV9QNk0Cbg
	 xd84t3WqSQtxY7C1KSUPtazyh/gI5SGgpzBrI+1H2DQjD40VtynQHb6joyzizHsd5wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="oal/DDCN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91778606A322;
	Fri,  4 Dec 2026 10:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oal/DDCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A5C1F000C2;
	Fri,  4 Dec 2026 10:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381577;
	bh=vhdiHI4jGZXqQXP3Hw/JufWPZ2K77NAWa0xqMvxPNb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oal/DDCNIjCnwNzjLQxg4vX3BoNILpAxrCBm5A26X89CkXcT+TLOJ19/gpJjSTHrn
	 /uCZ858l0vg6jTYZBOY0l8s6SwdOCO4xbhXxbpFjjAxsqTVWzgbUjf04fRWoPbrFag
	 Eq5hr2es8g7Ok/IBKTZ/nwcmm1Q9Or2Tup0SOdwc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cristian-Marian Fotache <cristianmarianfotache@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 084/703] Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
Date: Fri,  4 Dec 2026 18:59:43 +0900
Message-ID: <20261204100629.968677404@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
 sound/hda/codecs/realtek/alc269.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index dbc7b56f4d42b..5f5b5b2a43530 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7431,7 +7431,6 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x10cf, 0x1757, "Lifebook E752", ALC269_FIXUP_LIFEBOOK_HP_PIN),
 	SND_PCI_QUIRK(0x10cf, 0x1845, "Lifebook U904", ALC269_FIXUP_LIFEBOOK_EXTMIC),
 	SND_PCI_QUIRK(0x10ec, 0x10f2, "Intel Reference board", ALC700_FIXUP_INTEL_REFERENCE),
-	SND_PCI_QUIRK(0x10ec, 0x111e, "Higole F9B", ALC290_FIXUP_MONO_SPEAKERS),
 	SND_PCI_QUIRK(0x10ec, 0x118c, "Medion EE4254 MD62100", ALC256_FIXUP_MEDION_HEADSET_NO_PRESENCE),
 	SND_PCI_QUIRK(0x10ec, 0x119e, "Positivo SU C1400", ALC269_FIXUP_ASPIRE_HEADSET_MIC),
 	SND_PCI_QUIRK(0x10ec, 0x11bc, "VAIO VJFE-IL", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
-- 
2.53.0



