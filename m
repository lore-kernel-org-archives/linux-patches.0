Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382878;
	b=SN/VkZYIKZRtM9u3BYt87B/97L8XY8vPMtoKmhmssIQOV1Ex8L0XAYziPfKTounJgkES
	 xmuO/vR++Dm0MYefA8mRlVWPxjg3YcDT/2HLrurZdqgP1au0HLPznIarEWp9Hazobl9Uk
	 Bjv8f1fG2bsnT8YJNUrQL1RVbBe1HvpQjZSy4SMiGcCX7CP7Crqg1PXsMClLJUL1vygs0
	 Lvv20IAA0TzxbK2K1O1U5QNS3vQ8XmOIlVHkke7S5+1bA/HMS2UcOQarel0mRpbt7vmKH
	 9nQnMnhSyoR84k4IDxmsvQnisGHFSFFsY712FzR4t2h1hwzrAKcFgtAzxi1j+99WeuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOsJut7uzTFuRnxFGwIirzYAHGGMywYd4MRCAqsB13c=;
	b=IrWw70WrUFXufJo0nMzjTxExOeveHnACxX6jPr5xnghinSo97ugTkPZ6b1Bmgr5Oyjy/
	 NPe0PnHE48sXu5GQXtLvudQItG6/Acvghvn0Ttk8fo9Tfx3fob9dD1sHjA0rVtUo0jgJy
	 dx1FiXDgj4HUXh/vpbKL+gy3vXjVMecsLtJhvOvZYZVY9G2rLVKVTpHlfrjvSBvBoYLg2
	 /ZbT05oX2AOWOKqThLqKg+pY6l53dFy0z+tM+PDbii1ryjETIk/nfdIge1wXm/2o8HtI+
	 3N8rr9mrwmduyZsT1NDHPRpp2NEuxfBOW1UUx0iHzPqMmBHyPajE8XMYe30TKjbMpVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lok1y5bj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC57606A685;
	Fri,  4 Dec 2026 11:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lok1y5bj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60E91F00931;
	Fri,  4 Dec 2026 11:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382878;
	bh=UOsJut7uzTFuRnxFGwIirzYAHGGMywYd4MRCAqsB13c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lok1y5bjQRtaNIGu0D1QslXjZrzOhs95BNrmXiCZTFOJYmKbm1EmqXc5KPVB3qIJ5
	 m2AaqIPcGeXOh+Q0XB0oOxGfzY0Mbx4Ebyj5bunoRdUPqaIlHKXS7IfQTtD5XrP65X
	 zJDcNUf0Ztdo9mKaXmUwh9eboODWD80jn0x1j7P8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleg Antonyan <oleg.b.antonyan@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 626/703] ALSA: hda/realtek: Fix headset mic on ASUS Zenbook S 13 UX5304MA
Date: Fri,  4 Dec 2026 19:08:45 +0900
Message-ID: <20261204100644.441014214@linuxfoundation.org>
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

From: Oleg Antonyan <oleg.b.antonyan@gmail.com>

commit 896ec6bbe7dd2f29aff1a12eb318a6828be1edd8 upstream.

The ASUS Zenbook S 13 UX5304MA (1043:1c33) uses an ALC294 codec with
CS35L41 amplifiers over SPI. Its BIOS leaves pin 0x19 unconfigured, so
the headset mic on the combo jack does not work.

Use ALC294_FIXUP_ASUS_SPI_HEADSET_MIC like the UX3405MA and UX3402VA.
It configures the headset mic pin and chains to
ALC245_FIXUP_CS35L41_SPI_2 to keep the speakers working.

Tested on a UX5304MA: headset mic, internal mic and speakers work.

Fixes: 61cbc08fdb04 ("ALSA: hda/realtek: Add quirks for ASUS 2024 Zenbooks")
Cc: stable@vger.kernel.org
Signed-off-by: Oleg Antonyan <oleg.b.antonyan@gmail.com>
Link: https://patch.msgid.link/20261122-ux5304ma-headset-mic-v1-1-80589ae749a8@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7341,7 +7341,7 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x1043, 0x1bbd, "ASUS Z550MA", ALC255_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1c03, "ASUS UM3406HA", ALC294_FIXUP_ASUS_I2C_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1c23, "Asus X55U", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
-	SND_PCI_QUIRK(0x1043, 0x1c33, "ASUS UX5304MA", ALC245_FIXUP_CS35L41_SPI_2),
+	SND_PCI_QUIRK(0x1043, 0x1c33, "ASUS UX5304MA", ALC294_FIXUP_ASUS_SPI_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1c43, "ASUS UX8406MA", ALC245_FIXUP_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1043, 0x1c62, "ASUS GU603", ALC289_FIXUP_ASUS_GA401),
 	SND_PCI_QUIRK(0x1043, 0x1c63, "ASUS GU605M", ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1),


