Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379940;
	b=dbCl5QwOAOKH10Hy1qRiOUO2wiq2DgZlPtC35yZSO2Df32In1LZjFzmbrBSEX0k/JhzN
	 UKkuERZjxlRtyj95/5duLtCakaawlDU8YdC1jHK3fBM08q4206q/kuKoMtJetFAZWDa9V
	 wTjQAykmZ6m8+ai1yl14AtYuMn5zVEjgYE4419f8vCu90uhf2/EItRJjWVuv6vqUceieW
	 wrjTZ/oN/jwHX/GkGdv06GBCiPhKLOEASZ980poUY2qRJCaUsAcXqf6uvI7KoVbvBvVzd
	 UVWcQ8fRrR+VRFw0HP9wq3jWChGuJW+lySoWts9YVnjEdiHN5sJZCCX4aDGF2CwOsEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qq1HdNWEW/E3ALoKW7I7ZyakuThbe3RxTM2r0glMQ0U=;
	b=FiqbQ9oY2tvAZFvTdT/eD/dwVUqqjVPKxBnK+0jrzJEiXdQey4WjZ03ahVwPZtX/BHNz
	 lnkz2xkhISsRZmmRutG9GfrpA9xnEm7j9hfrl+FvTU2opY6IpR4Jbj/hdULfrLx48H0Ty
	 zhN1mMj9aInWZB1Vd7AZ3gOjY80SwRraojT4GdulUyc03jbZ1Xt2htfkgROl21tnq1Fvm
	 egYBlop3EzDCrDlQh4osHfX8Ytyc1hhvQUpeYXgJPu8sXvHh3YpnLhVZ+ehn7qsVnlS5E
	 sMWyGKJbunyWesLkb4vd61Bni5eJQxaHGkSAl7hKDQGUEo/nN/Mr6CMdRl4rtS0rFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=evZJxiLg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB9B606A322;
	Fri,  4 Dec 2026 10:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=evZJxiLg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA41E1F000CE;
	Fri,  4 Dec 2026 10:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379940;
	bh=Qq1HdNWEW/E3ALoKW7I7ZyakuThbe3RxTM2r0glMQ0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=evZJxiLgq1/AF6MCJF+04GXo60k1F09HG/aZ30b5926OTG5JHTeAi7nvGDhSX+cqV
	 v/H+WxFCR4qmZuX9iA3bz+mGRIm1FgtTqWUZA1246O+1ZLu6dId1JtT8kiXmF9Z2fq
	 8TYiTjayZXN2j/lj+6sdBaC46h0B/H68l/GwOnWw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cristian-Marian Fotache <cristianmarianfotache@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 035/742] Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
Date: Fri,  4 Dec 2026 18:58:19 +0900
Message-ID: <20261204100635.981837715@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index c9b75def6732c..95d4db2b62b92 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8120,7 +8120,6 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x10cf, 0x1757, "Lifebook E752", ALC269_FIXUP_LIFEBOOK_HP_PIN),
 	SND_PCI_QUIRK(0x10cf, 0x1845, "Lifebook U904", ALC269_FIXUP_LIFEBOOK_EXTMIC),
 	SND_PCI_QUIRK(0x10ec, 0x10f2, "Intel Reference board", ALC700_FIXUP_INTEL_REFERENCE),
-	SND_PCI_QUIRK(0x10ec, 0x111e, "Higole F9B", ALC290_FIXUP_MONO_SPEAKERS),
 	SND_PCI_QUIRK(0x10ec, 0x118c, "Medion EE4254 MD62100", ALC256_FIXUP_MEDION_HEADSET_NO_PRESENCE),
 	SND_PCI_QUIRK(0x10ec, 0x119e, "Positivo SU C1400", ALC269_FIXUP_ASPIRE_HEADSET_MIC),
 	SND_PCI_QUIRK(0x10ec, 0x11bc, "VAIO VJFE-IL", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
-- 
2.53.0



