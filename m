Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914781;
	b=JaVvkXfZvsz4ADAb3Lx+FEpqPxfWCfj3EhE5QjGJD3sdE/DTih1fLaxESub1ynaK9C4i
	 gWTtSlWfeEBu/w98AlXj/RDYurzNWTglr5zmVzV2Nse9MfYsGvAPGkFMKpa/glTJRIoeb
	 Qh8Kh+EaB8C2+bs1J51ZTP7N/c2V4uqwB/63Y+iAZBTjVe21ozbhlezVKE5mPsEOzHg3F
	 NN33by3jFeFDKqu2qD9Z/UtnCdBdqEY79VbHnrwwlZSapcPdy5/JExur4hl64bCeZ7Z5Q
	 uUPTzmJgV+Q265hHoOiRXexjMA13Gaxz5/iCNp9IOJthw2plLQHQVMTxxUF59hmjUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vA840m9wxHZtli3UVd5ePNxZRjKRvCw5CQBuVT69opE=;
	b=ITGpoaQEc2/Ism+eHiRKZvo2S3W1aicK4rCSJnGb8mJMLtTzDZQciQXtb0lUHecHLxhA
	 gYHt0g5vWB8PxoIit2EH79Oi4ohMtVWBSSNAFQplJ3Cl/Fzn5G8o0/+TX/AD74uPnMVth
	 3wjyU10JE1aTc194w1c04n+pc5Tvt7DaqM1os0ahIkKzJC+FJ3R8BHf9yukP7FNRTvaQR
	 RHfSDJbHXxn14SDoVjwLrzOAnKD6fVf4yEwmFWOHrcxTvcWcjwEOSuoD8QdUOhAEPqTDz
	 fY+qU/rGGwQ8WHblAUoKb1e/XMMCs71Wt8rVJcL55lbg6y4tpByBzV522maiivI3bLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EEFPtgGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99AB60A3821;
	Thu, 10 Dec 2026 14:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EEFPtgGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4018E1F00A1E;
	Thu, 10 Dec 2026 14:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914780;
	bh=vA840m9wxHZtli3UVd5ePNxZRjKRvCw5CQBuVT69opE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EEFPtgGEACsXHOVbNbDFkT0um5ZYScY/wsp9Lo+yDveOHlSjwaP0XswLPAkqVt1Gb
	 pyLTxRjvTz0HLNTb6CsV3KU5fJMeM2nCugSjq5JVrcRAIbJ4uMioggTQbAg03bKcK3
	 JmmpsFS32aTOI4nLtWMu+Y7QfFObEIFmX3Wnx6C8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shivam Madlani <shivammadlani5@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 352/592] ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7
Date: Thu, 10 Dec 2026 14:37:03 +0100
Message-ID: <20261210134041.298987432@linuxfoundation.org>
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

From: Shivam Madlani <shivammadlani5@gmail.com>

[ Upstream commit 5cdee541b37c6d29a6e05cb2a875a365cfbcf520 ]

The HP OmniBook 7 Laptop 14-fr0xxx (PCI SSID 103c:8e3b) uses an ALC245
codec with CS35L41 amplifiers. The existing quirk
ALC287_FIXUP_CS35L41_I2C_2 does not configure the speaker mute or
mic-mute LEDs, leaving them non-functional.

Switch to ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED, which controls
the speaker mute LED via COEF index 0x0b, the mic-mute LED via GPIO
0x04, and chains to the CS35L41 amplifier setup. Also update the model
name from the internal board codename ("HP Agusta") to the retail
product name.

Fixes: 7150d57c370f ("ALSA: hda/realtek: Add support for HP Agusta using CS35L41 HDA")
Signed-off-by: Shivam Madlani <shivammadlani5@gmail.com>
Link: https://patch.msgid.link/20261101143818.17714-1-shivammadlani5@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ sashal: Changed the file path to the pre-split sound/pci/hda/patch_realtek.c, with the same one-line quirk edit applied. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index 506c591a3757b..0eda3b7921d94 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -11304,7 +11304,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8e36, "HP 14 Enstrom OmniBook X", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e37, "HP 16 Piston OmniBook X", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e3a, "HP Agusta", ALC287_FIXUP_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP Agusta", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e60, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e61, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e62, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0



