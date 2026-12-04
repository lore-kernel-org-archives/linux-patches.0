Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386165;
	b=VBeiRs3AoZIkukYQ4fMU2Kz9YpER/BaMIuppsiTh/yhbYfPVkcdEuNlVfuJKMokiVK01
	 7An0zF/Y4GgciXg/u0SV68HoZKkcC1eqwSgBm9TjP9ptZuvlAQd08RbPXPlmLTN6WTl17
	 PXXlGJKr/vcxm5WDKDDf2rr7uBm92STH37R3yBcLhtaxEetWnbu07WCKEyW21EUtRrtz1
	 WGIvQ9gC5kF68zBSLYTF+C6jhr/JPczxZ9SyGUhnAIeYbzwMzPVYLUikLeuyfScFRKM03
	 fUebeFjo1ME94y0Utg2+UMJw1Gx5BIKED0hBIpZ1uXRC3D61uqQVMoJqJJpwMJx1O6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9r0pEh52Rm+cBi5v33e45iQ4dk9obs1aFrzqGyuedmc=;
	b=2k1OIKeUlIOAvVK1efXZhthEdsL5YAEXO7F0Nc4SOgIcNUVVItDbe2JVPtNyD894DFpD
	 m2LjD+T0TaGmSNK3vBd767bz6247/0S3DiK/gxLZexZHerz4Klc+qDr2b7z27ROx7A7nX
	 vu6yThSiuXoB9Iou/mXdO+//7WxZiy9mi8lTJ4LK4qUZSAm2rHNAP6/W+6gllYh5kzSIu
	 dGOtoKdZSAUrZKTQ/TM1raB20a5J4F29q0x2hytHz0svGAXjuimGJv5dOYeHqTqfCOmh0
	 HVhHYn7mNEd+N4gFUX2DK2fCJ1g/6MnWcIHGymH092FzUpE+FiUSe6VTK8esAIfkGug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H1KtdHVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBEA606A32D;
	Fri,  4 Dec 2026 12:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H1KtdHVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDAC91F000CE;
	Fri,  4 Dec 2026 12:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386165;
	bh=9r0pEh52Rm+cBi5v33e45iQ4dk9obs1aFrzqGyuedmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H1KtdHVPU0aFYn38AG2bOU9pwuSVcpUQIHgd3WE6z2qQBnBBDEnhkGAtJ41nk7V3v
	 sUxc/lGQq/XxXx6dTf+w7m9Cd/dbXI6v/T1sS/unxI9sGTUWV8w4qy2i7vTam6YKt6
	 a125lrnEk+GM5rEr49uxYy/Nj2ulw/KIF0mH7O6c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cristian-Marian Fotache <cristianmarianfotache@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0813/1167] Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
Date: Fri,  4 Dec 2026 19:04:00 +0900
Message-ID: <20261204100723.301555536@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 4443b30e75b87..12d4a9add0dcc 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -10502,7 +10502,6 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x10cf, 0x1757, "Lifebook E752", ALC269_FIXUP_LIFEBOOK_HP_PIN),
 	SND_PCI_QUIRK(0x10cf, 0x1845, "Lifebook U904", ALC269_FIXUP_LIFEBOOK_EXTMIC),
 	SND_PCI_QUIRK(0x10ec, 0x10f2, "Intel Reference board", ALC700_FIXUP_INTEL_REFERENCE),
-	SND_PCI_QUIRK(0x10ec, 0x111e, "Higole F9B", ALC290_FIXUP_MONO_SPEAKERS),
 	SND_PCI_QUIRK(0x10ec, 0x118c, "Medion EE4254 MD62100", ALC256_FIXUP_MEDION_HEADSET_NO_PRESENCE),
 	SND_PCI_QUIRK(0x10ec, 0x119e, "Positivo SU C1400", ALC269_FIXUP_ASPIRE_HEADSET_MIC),
 	SND_PCI_QUIRK(0x10ec, 0x11bc, "VAIO VJFE-IL", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
-- 
2.53.0



