Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868471;
	b=rgPwvbb0oiEhXiHUcjqmROzwQ8rjnfQ1JjqoxMK8nfJ4zykmPJ2IZ0jH6i7zCGD9iaoB
	 fNt1JeEGeUFnyRKAMaRFhTH8m76EIFmvkJ57JcGdN4yfh0H8TX/hoq0qFM3avM1Lq43Pd
	 +POn2bTC+DN7k66ZvKz3JO+QhXbkT4gMiwWJnE4pavD6lcl0Sb6QYDFreeIn583PFzB4o
	 tSAmEw1Dwl3ihIDWTWMV7lpWEDWezJ+2CiIupZQoR4t++2z1z4+tUfmTJ+2rJnZZSPwsU
	 RPpnnGZzyM7TT9rmi3y9qU2pEFjF0lUZPT6gnvLXcTSvFrdkOYnFCzQKliQJmzyFECg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KW1ICJu8MUsVL5T9zled5BkhuHaPcR4FxUe6o05LKGI=;
	b=SUkC5iIbh9ufJof81CrcZ+iazmVGxKzX018WzdoolTFM/E8mICZdfWgjbMImUHE+GGVC
	 0SvnziBbIFqLbz4ZUDOyhaQheq8P6LyA/FuC3DGVjmWTOh0yhVWBFnBo6BI+sRAdqF6qp
	 lJbHWZE/tlHBmp1VR8brSg3twdM7KE8MI/AF1rdY5Oj7kivmqbmJRVU9KnmSLKbo2kd3g
	 LSCrbP4v5+qrOcbL+EjrQIoobrZqbK4LMZ1H4xz9TdxCG5bcl4/61R3MmLDmTpau7DYpp
	 BykiXmo+aG5pOZGBacUcZvzWnRHr8ecVecF8rvXaaCd7kah+ESarSJJTu7/nlcdlf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=duP3Vf2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0F6606A31A;
	Mon, 21 Dec 2026 15:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=duP3Vf2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F9D81F000DD;
	Mon, 21 Dec 2026 15:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868470;
	bh=KW1ICJu8MUsVL5T9zled5BkhuHaPcR4FxUe6o05LKGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=duP3Vf2dltHDdqT1zZIoPK94LfglLlJjfi2cigR9pVlRDgSzsSKd3B/eFEdUripEu
	 d51N8EmHP0JYtFFrYFPtbHg3m42FNHCgk+5SvrkGcqtlh6q/1NWlBSxw/pVZhojv6n
	 r64pCmx72z1ugJaBpQb/NWm/rgPY93ZdQxURIRkY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avishek Sen <x0rzavi@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 011/359] ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15s-gr0xxx
Date: Mon, 21 Dec 2026 16:48:31 +0100
Message-ID: <20261221155106.269010478@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Avishek Sen <x0rzavi@gmail.com>

commit ff25daf0864e596581ac43a46549d66e7314e690 upstream.

The mute LED on HP Laptop 15s-gr0xxx (SSID 103c:87d1, ALC236 codec)
does not work. It is driven by bit 0 of COEF 0x07, like on other HP
15s models, so apply ALC236_FIXUP_HP_MUTE_LED_COEFBIT2.

Confirmed on an HP 15s-gr0009au by toggling the COEF bit with
hda-verb, then tested with the quirk applied on the same machine.

Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261212190157.14579-1-x0rzavi@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    1 +
 1 file changed, 1 insertion(+)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7610,6 +7610,7 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x103c, 0x87c8, "HP", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cb, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cc, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x87d1, "HP Laptop 15s-gr0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87d3, "HP Laptop 15-gw0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87df, "HP ProBook 430 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87e5, "HP ProBook 440 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),


