Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911051;
	b=CalNPHwJyckKLQtfRcRrv+lVq61wPMcDXH3tu5jdmn0mUgzUmpokccWyEHSniquKGBpM
	 eZtpXzB4XtVQBucZ7Pqz2eW0lVy9TLlzsK12IJYDsXgYfkYVQrYRyhghuPsagTrTlRR4R
	 x0urSiWE1y25tC+uTVeHE3x+vr7Qr9FqZgh+/hg6G6fR/yt3XwZ3xzMNwShU9Qlc2XHiA
	 msOSu5/M2s2uwMVm/QpLqymq7FLFaSwDz+YBg+yoTSFlLzkm7hzpbAqzGs53kGqGg1BSK
	 G8A13S8yJOBKZhPtZLlAU23FIPyZqYg8SqdpN4SAp5Pz6eN0Vw8uwS7hA+GUiMwoGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rhRt4CSEO9jtP7/Nhfa3KLTaqfZJetVmYGtE/mclkdc=;
	b=vngD4xtIIsoZn1ryeaZKdP9AQxzvesp830O7e2bp76NejDg2BmbrJ+adq+5SCeSQF8A1
	 7UlqDgdN/fecXED1sA3PNNRUxeGgfULh7QSzg0frxGNC6V/OK5SgbhlhDN6qZEBexHTQH
	 eiCbBU8IB2iu161VKnDXWrygkpi7Mkj+JK4flPjvAR6JZdA9Pd2e5cu3et9UX7yvkmxn2
	 dHwmdqRgAJXC+gbC8R4MDg+VNwGtePxp8O1kPTKCJaF0LxNAcCpap9xMyNbvIrmaquDhQ
	 N1aN+4N1CMLpDNBOps3IdOkce92Zbc9gEkBvGa7wdJpDD9hzqWXjQxdx0+0MxRbZA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1d1f88rR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E04606A327;
	Thu, 10 Dec 2026 13:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1d1f88rR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 374711F0092B;
	Thu, 10 Dec 2026 13:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911051;
	bh=rhRt4CSEO9jtP7/Nhfa3KLTaqfZJetVmYGtE/mclkdc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1d1f88rRElGXsfzVbcJIuvJ6JctEVFRaNvguhytf3xVftPQgWfnjJJuA2dvQl5VR+
	 5pc7So8tP4Z2cgTEHlvztMDPwuM7m2Oh2YUnshZNO2lOUgc2SnQyNtX4UzJ+qufphK
	 j+p1yrHAD9l94C5FFxhzZtJF6fWTihba/yq7gMzY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 281/509] ALSA: hda/realtek: Add quirk for Acer Predator PHN16-71
Date: Thu, 10 Dec 2026 14:37:08 +0100
Message-ID: <20261210134030.793053636@linuxfoundation.org>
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

From: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>

[ Upstream commit d54c3cc224dab59cb6b4db43cceaf84a4b39c87a ]

The Acer Predator PHN16-71 (subsystem ID 1025:170f) with a Realtek
ALC245 codec does not detect external headset microphone on the 3.5mm
combo jack because 0x19 pin is marked as unconnected (0x411111f0). Add a
quirk using ALC2XX_FIXUP_HEADSET_MIC.

Signed-off-by: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
Link: https://patch.msgid.link/20261105130330.6797-1-nguyenthanhnhat397@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Stable-dep-of: 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index ae2cfdc337b6c..b8f62ac5fd705 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7361,6 +7361,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x166c, "Acer Predator PH16-71", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1679, "Acer Nitro 16 AN16-41", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x169a, "Acer Swift SFG16", ALC256_FIXUP_ACER_SFG16_MICMUTE_LED),
+	SND_PCI_QUIRK(0x1025, 0x170f, "Acer Predator PHN16-71", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x171e, "Acer Nitro ANV15-51", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x172c, "Acer Nitro ANV16-41", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1731, "Acer Predator PHN16-72", ALC245_FIXUP_ACER_MICMUTE_LED),
-- 
2.53.0



