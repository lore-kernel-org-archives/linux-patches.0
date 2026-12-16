Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433718;
	b=Z16cXHAFVSYbBoc5l0jObr+WJQd885zNq2A80Xiik1OCRQjMGl3/zBxUEpNrF/HGQS3L
	 0m0FveD60WErqUeDXKW53tFojPZJ3mTeGSrpgYmBpFCzANFfkSytpKU0zqcJQHsckhvkC
	 E6I1SXxawGWILpCJRhMtkiuPNmr67gqVlPzH1f8YvxyHZ+D/nP71+xeyIHU8lWA2jsCwO
	 2Ks8vNzfAlLc+YiNzWAkhgvG7fB1GVlS2PpkS+wDUcRuzBE+sZrxTP7MyeR0j+fncObCN
	 tUJTpobbh4EgTuYTca8amYfqYP5p3ooyJI8Xk0WEyTEOId4STo9JBRVNfe/qHLx5Zww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vIJAAnKfmtgEIpXcpyJtyrhTqKwnScL1XgqPn9/oXww=;
	b=NU8+MakRaQ0DqwJjo8CUsItfJWfbFBY+RQY4TKUaGHNtouSoLr8EKmh4Oxt1B6PEbtyF
	 WoNpt7ZRw/u5iyHfSPu7D4DVXtlap+EcmL07g08UMgMYzUdKXHNN6ZSzfTkATGLt60vei
	 23X35UyRLqkNbz9/hRyHrw0m8jSdZiuCYARwWk8M8be/4HTtuyfZ1KWCROPupItg8PB6/
	 Kd6eLeB4zoC3gsWhXVIG97aLNHpGrfw85o/8vaxbf7XZcPYzkVHlkZhPGraQLaeMnqo6n
	 +4Xrh1TAc58l515Ye1EwLGd+ZHxh3RrEoa7qE/1+Q1KkrdGc2b+x+3k/aLpF6Grsqtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0WJKPV/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130E0606A31D;
	Wed, 16 Dec 2026 15:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0WJKPV/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657D01F00936;
	Wed, 16 Dec 2026 15:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433717;
	bh=vIJAAnKfmtgEIpXcpyJtyrhTqKwnScL1XgqPn9/oXww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0WJKPV/JSLYPHdt+gjKWAZjMhp5wKhr2OQ5IeI7fjTb3uRPVvqai4v1hHS01vYcmO
	 VHMmQIaghS6XEicIk4FweJK/n/HIbdTkk+Lt76CPnwy/MmUZqxXhbDeAyPyYfaW1wx
	 JbIbphBz5AVAzI02iC3e644Xr+M9p/4etzBJbxK8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0304/1124] ALSA: hda/realtek: Dont apply the Legion Slim 7 quirk to Lenovo V14 G2 ITL
Date: Wed, 16 Dec 2026 15:40:45 +0100
Message-ID: <20261216145350.069836820@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Arnav Kapoor <kapoorarnav43@gmail.com>

[ Upstream commit a7c800982bd0cc704a92c3b616e8bb049f2e68fa ]

The Lenovo V14 G2 ITL (82KA) has PCI SSID 17aa:380e and an ALC257 with
codec SSID 17aa:38b7. No entry matches the PCI SSID, so the codec SSID
fallback picks the Legion Slim 7 16APH8 entry for PCI SSID 17aa:38b7:

  ALC257: picked fixup  for codec SSID 17aa:38b7

That applies ALC287_FIXUP_CS35L41_I2C_2 and sets up component binding
for two CS35L41 amplifiers, which this machine doesn't have; its single
speaker pair is driven by the ALC257 itself (pin 0x14).

Add a codec SSID entry after the Legion one, so the Legion keeps
matching on its PCI SSID first and the V14 G2 ITL gets
ALC269_FIXUP_LENOVO_XPAD_ACPI, the fixup the Lenovo vendor fallback
gives it when nothing else matches.

Fixes: 99af5b11c57d ("ALSA: hda/realtek: enable SND_PCI_QUIRK for Lenovo Legion Slim 7 Gen 8 (2023) serie")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Link: https://patch.msgid.link/20261116195503.11530-1-kapoorarnav43@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/hda/codecs/realtek/alc269.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 7bb33c90ba4c3..11e660bc6319a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8410,6 +8410,10 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x17aa, 0x38b5, "Legion Slim 7 16IRH8", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x38b6, "Legion Slim 7 16APH8", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x38b7, "Legion Slim 7 16APH8", ALC287_FIXUP_CS35L41_I2C_2),
+	/* Lenovo V14 G2 ITL has PCI SSID 17aa:380e and codec SSID 17aa:38b7, which
+	 * falls back to the Legion Slim 7 16APH8 entry above; this must come after it
+	 */
+	HDA_CODEC_QUIRK(0x17aa, 0x38b7, "Lenovo V14 G2 ITL", ALC269_FIXUP_LENOVO_XPAD_ACPI),
 	SND_PCI_QUIRK(0x17aa, 0x38b8, "Yoga S780-14.5 proX AMD YC Dual", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x38b9, "Yoga S780-14.5 proX AMD LX Dual", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x38ba, "Yoga S780-14.5 Air AMD quad YC", ALC287_FIXUP_TAS2781_I2C),
-- 
2.53.0



