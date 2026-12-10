Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910935;
	b=JQ5CxpjNQr9osnN12rofitPfYXDaFCplxPK1/GxDnaURlbKpvU55Z/IuZuiOkZDCdadl
	 rA+xGfJqPQZdobBGG1eyiui1eSYbUgc4tYyQbKHmmT5vNV3e35JvPAWrx2bJ2YWD0jiWu
	 spN1val+KwwaY030SSUV8+ukiOicx1Zx32dGGhkrnkNVLI2mlFBJmB+dKnurEJoRnw6qx
	 Gjk5DhjJZslaPnFV8cHe8TAnBqWuTNgcx14Grey/YLoSOmwijFQDycOclgFI5vDQI6xor
	 sqYGs+SjvFSh+Eig4vN6FebUfPBaoiCaEh9RglhN/MixOGfS91ry8Qi+6JiVGUGZsaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FDtzqUthVb/P/F56M6e+qQj9TWwAB1DTv+8BvBT1g18=;
	b=xn5/HzTKmddqLRk3nTHW/yHWtcqY94/XyR/MC1f0fGpl7pHLE7xzGIkXse92YYHnOYAx
	 qH8SjCjYNezv9j7Hy1PdoQB4tSEz2Gc1KgUnWSz3N2wgP1JJLTpZdr/fERwiwq8KLMy1i
	 FA0LZgXHegK61RLkm4cx4rZY6LA8d/C9dQNl5Xf/cpjm7CsUN0nbH58SW1uaQbaLPtrv0
	 B6mqC9S4/TWYsAGmfn/UY2mFacmtSGkymC+ZsXOHEHKxReueU7a8gFy2M2tr1pfQughQW
	 IeTaddc2mJdzqyy0kwCcN8AeULK8TAsJzbyGb5Dz9rrGGnSqKjCHc7pQRDfMzdFj30w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q8bibrVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6661D606A31A;
	Thu, 10 Dec 2026 13:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q8bibrVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C311F0092B;
	Thu, 10 Dec 2026 13:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910935;
	bh=FDtzqUthVb/P/F56M6e+qQj9TWwAB1DTv+8BvBT1g18=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q8bibrVFwLusTixOHTCpgyjfy3e9RhbwoBBjHQw47/9baQ9RXkcEKiRQ4750d8Rko
	 F3a8uMZ8TICplnJtwrHxdqNNe9yoheHAN/TLrZvgfpJA4zHReCzjRBOprdZBFmBQRR
	 AkyrZvLSeO9de0YC188FaqR6/G7U50Rs7vffPenY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SungHwan Jung <onenowy@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 282/509] ALSA: hda/realtek: Fix mic mute LED on Acer Predator PHN16-71
Date: Thu, 10 Dec 2026 14:37:09 +0100
Message-ID: <20261210134030.820942436@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: SungHwan Jung <onenowy@gmail.com>

[ Upstream commit bbebfac74dbcaedb21d73b496fd8ca179c40883c ]

The mic mute LED on the Acer Predator PHN16-71 does not work and
remains off regardless of the microphone mute state.

Switch the existing quirk to ALC245_FIXUP_ACER_MICMUTE_LED, which
includes the existing headset mic fixup and also fixes the mic mute
LED.

Fixes: d54c3cc224da ("ALSA: hda/realtek: Add quirk for Acer Predator PHN16-71")
Signed-off-by: SungHwan Jung <onenowy@gmail.com>
Link: https://patch.msgid.link/20261124094923.36856-1-onenowy@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Stable-dep-of: 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/hda/codecs/realtek/alc269.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index b8f62ac5fd705..b029250ee7d98 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7361,7 +7361,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x166c, "Acer Predator PH16-71", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1679, "Acer Nitro 16 AN16-41", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x169a, "Acer Swift SFG16", ALC256_FIXUP_ACER_SFG16_MICMUTE_LED),
-	SND_PCI_QUIRK(0x1025, 0x170f, "Acer Predator PHN16-71", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x170f, "Acer Predator PHN16-71", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x171e, "Acer Nitro ANV15-51", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x172c, "Acer Nitro ANV16-41", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1731, "Acer Predator PHN16-72", ALC245_FIXUP_ACER_MICMUTE_LED),
-- 
2.53.0



