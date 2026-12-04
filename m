Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381418;
	b=Q2SNoFF4/TNLTkPDprAbpyWsHPA5O2gPCkLBqpp4KprAaFsFlG1RroOchzj8VOQh+kt/
	 XpBasgNxx61NVvI5JEBJIfWBcje2gR71zVrJRevvq6io19vsaK1hjDztARYJN+LzLI/6/
	 36gDsg8j9/1lZmiBgslSSS0zpzYJ03OIDqC8uQV+aPwwZJj7Oar++wRjBVgMLAtE/xQ+s
	 IRfTAu96rCEpsBaTvhBFSOrTYCwT83IJ1z+24EvRV9KWUChToqlqHIwlDFI098ymnGbgU
	 gPkArgdXf2/g8Fvi8yE9h6cvnAm1A+PFOhVzlbUQ/MEOB6T+hiEh3f6T4/d7DotdUOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vCdrj7nLkv+pGaVsRWWxZmk90S+7/M9Z00o1G72LxI=;
	b=GfvFJpt0Wlaa41mRZKSxoNmK72iKv/qcBF4F333qf9ze+cKmypRxGk1o5/o8aheBGTez
	 LZVAk+opCWcUftV3aQlNbzvQ/Q6hRn7azdfSUEnsIbgRFbK/fzBpdxAUvnAZRad6B85Pj
	 By2GHwcnL5FLrlpDJNm+QxfNOQLaSTeEL6wiIDMYFucB2earZ8y9npgGeZXYxYTcpCjFu
	 k4XY+nGFh4ymlaxUrdiOhxw9Tlxo0ifjgZRmcxmTtocq+u5eyIykRx3I3w5DqO48qnzbZ
	 lcCZX9pRPgd0umURVGJgEIW2Q2K6uNt+o4ac93uOUhonu1nnrdG+bZj7KlkUdIsmYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dpCTXsSf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352B5606A334;
	Fri,  4 Dec 2026 10:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dpCTXsSf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A761F0093A;
	Fri,  4 Dec 2026 10:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381417;
	bh=/vCdrj7nLkv+pGaVsRWWxZmk90S+7/M9Z00o1G72LxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dpCTXsSfayV0QJjOUq7rSkjS3w3eY1MS7OF/F7lT39Ii1LCHi2ZcK/1VxU0JDnIvJ
	 dPHguyjpoPniF14bjB2NmMp/t37AUUB4magf4YIp7BIqyC/D4xpDo0QjWW1pr5vW+Q
	 GJDiC2F4iwZ3EGewD9XToinZdohmi56x6DgYcDiA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Edward Bentall <bentallea@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 694/742] ALSA: hda/realtek: Fix regression on another Lenovo Legion 16IRX9H model
Date: Fri,  4 Dec 2026 19:09:18 +0900
Message-ID: <20261204100653.489281054@linuxfoundation.org>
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

commit 1e04af2e3e17d62bc6d82ee890a3218341cae9d1 upstream.

There is yet another Lenovo Legion 16IRX9H model with the codec SSID
17aa:38cb that suffers from the same regression as stated in the
commit 0b4d69e8d2b5 ("ALSA: hda/realtek: Fix regression on Lenovo
Legion 16IRX9H").

Cover this device in the same way, too.

Fixes: f2293e7b2ddd ("ALSA: hda/realtek: Enable all four speaker amps on Lenovo ThinkBook X G2 IAH")
Cc: <stable@vger.kernel.org>
Reported-by: Edward Bentall <bentallea@gmail.com>
Closes: https://lore.kernel.org/CACw1+JLf_0i+GvJ4POkFUrPo_AWNHp9X2aCxyQVFRcdrKbKVxQ@mail.gmail.com
Link: https://patch.msgid.link/20261124125606.570355-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    1 +
 1 file changed, 1 insertion(+)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8345,6 +8345,7 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x17aa, 0x3834, "Lenovo IdeaPad Slim 9i 14ITL5", ALC287_FIXUP_YOGA7_14ITL_SPEAKERS),
 	SND_PCI_QUIRK(0x17aa, 0x383d, "Legion Y9000X 2019", ALC285_FIXUP_LEGION_Y9000X_SPEAKERS),
 	/* Legion 16IRX9H shares PCI SSID 17aa:3842 with Thinkpad X G2 below */
+	HDA_CODEC_QUIRK(0x17aa, 0x38cb, "Lenovo Legion 16IRX9H", ALC287_FIXUP_TAS2781_I2C),
 	HDA_CODEC_QUIRK(0x17aa, 0x38cd, "Lenovo Legion 16IRX9H", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x3842, "ThinkBook X G2 IAH", ALC287_FIXUP_MG_RTKC_CSAMP_CS35L41_I2C_4_THINKPAD),
 	SND_PCI_QUIRK(0x17aa, 0x3843, "Lenovo Yoga 9i / Yoga Book 9i", ALC287_FIXUP_LENOVO_YOGA_BOOK_9I),


