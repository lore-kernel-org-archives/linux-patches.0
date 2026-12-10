Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916275;
	b=XY5303ufWMk1xxCFqbUGWnfQH9pHGXTApJpm5f6TFsto7huZqYUnBmtKkcUIIe204GrR
	 mRVF1TgPjLxMJQG0I5TUltcebHfmCu5/Y7Kl70HNYS5i2Uy7wClDFCTpHZ8f32Hp03bca
	 djeba2ydq3/1J1Jd85Kj1pnxx5Q2AEJ4y80n3V80f6dMDQVffi6Ysxt/ERDzxpTDbyTXB
	 Z3SgEZcpf73cLbEV2LN90yQ/UC4n2vLejcCTHjcs1sm0dGZBtTFkIMyTmS3//KKWe8yEz
	 pRJO3NyiqJcPuEuIzNY8QfElt7BjMcM7065nLkhpFVfFRjGTJKIO5wn7MD2gTA8+NvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWdazrvEIjzSEePKmeMO4GGyZAr/PwnEOH9xLpTtBnk=;
	b=SWfT3rYecRgjYrZZHsc38URMsY8rXHskqhpmS/B5lo9QC6GJVU7gqU0zOesoAhh2S9wU
	 yIrtAvpDoOj4ENrp9EJEswG5mjDw15xqx2SlqaBJ/xr4Xred+XcjXkOJwPPPEnipO4hPk
	 D9pTROLePWkM+BM6w2YGe2t4Zv+zA8X7fii3E4K8enw19RPGO+cjS/yjQTr4yRhJLLUO9
	 nikf3FDXT6JhQv8SGV1m4TUsxLZuJqWiicL1OOUxf46JwwrCJANrq2bpCIavXEj8Ie3+x
	 kbkaRIFVtbx74cq3IXkSERZJ7hzCoxXHlg3tjELw4nYYZU5acV2wnWPIrtcmc4rMdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NWB8haBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AB5606A31D;
	Thu, 10 Dec 2026 15:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NWB8haBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA60D1F0092B;
	Thu, 10 Dec 2026 15:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916275;
	bh=FWdazrvEIjzSEePKmeMO4GGyZAr/PwnEOH9xLpTtBnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NWB8haBF73vGmYs8k9/YM9uW8IjU+f+pg+OAdyV96EWE6MsCtnbm4zdBg7NzRToOS
	 twqBP4kXFtUJqdikemzsxPcgJHhb9spFH7BYRT4BeSXByqKpwTxNSB7fBDFbeaiTSp
	 rMa7S6vgfaZYcOIQyddd4+cIJbf1dUGBdD8A7cvQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Angel J <iamanaws@httpd.dev>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 321/502] ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone
Date: Thu, 10 Dec 2026 14:37:49 +0100
Message-ID: <20261210134031.696893528@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Angel J <iamanaws@httpd.dev>

[ Upstream commit ae28ba98f55a2f30fed57371899b8cecd7cbde64 ]

The Dell XPS 8940 (1028:09c5) has an ALC3861 codec (0x10ec0899).
Its BIOS marks the headset microphone pin at NID 0x19 as disconnected
(0x411111f0). With no external microphone input in the pin configuration,
the generic parser creates a shared headphone/mic input on NID 0x1b
instead. Headphone playback works, but the headset microphone is silent.

Override NID 0x19 as a front microphone without independent presence
detection. This gives the generic parser the dedicated microphone
input and preserves NID 0x1b for simultaneous headphone playback.

I encountered this issue on my XPS 8940. Similar symptoms were also
reported by a user on Ubuntu:
https://bugs.launchpad.net/bugs/1971232

Cc: stable@vger.kernel.org
Assisted-by: Codex (GPT-6.1 Sol)
Signed-off-by: Angel J <iamanaws@httpd.dev>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261103150336.507675-1-iamanaws@httpd.dev
[ sashal: Applied the ALC882 fixup hunks verbatim to the unsplit Realtek driver. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index adfa7168ea494..ab8b6f424eacd 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -1987,6 +1987,7 @@ enum {
 	ALC889_FIXUP_MP41_VREF,
 	ALC882_FIXUP_INV_DMIC,
 	ALC882_FIXUP_NO_PRIMARY_HP,
+	ALC898_FIXUP_DELL_XPS8940_MIC,
 	ALC887_FIXUP_ASUS_BASS,
 	ALC887_FIXUP_BASS_CHMAP,
 	ALC1220_FIXUP_GB_DUAL_CODECS,
@@ -2491,6 +2492,13 @@ static const struct hda_fixup alc882_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc882_fixup_no_primary_hp,
 	},
+	[ALC898_FIXUP_DELL_XPS8940_MIC] = {
+		.type = HDA_FIXUP_PINS,
+		.v.pins = (const struct hda_pintbl[]) {
+			{ 0x19, 0x02a19130 }, /* headset mic, no separate jack detect */
+			{}
+		},
+	},
 	[ALC887_FIXUP_ASUS_BASS] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -2588,6 +2596,8 @@ static const struct hda_quirk alc882_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x0259, "Acer Aspire 5935", ALC889_FIXUP_DAC_ROUTE),
 	SND_PCI_QUIRK(0x1025, 0x026b, "Acer Aspire 8940G", ALC882_FIXUP_ACER_ASPIRE_8930G),
 	SND_PCI_QUIRK(0x1025, 0x0296, "Acer Aspire 7736z", ALC882_FIXUP_ACER_ASPIRE_7736),
+	SND_PCI_QUIRK(0x1028, 0x09c5, "Dell XPS 8940",
+		      ALC898_FIXUP_DELL_XPS8940_MIC),
 	SND_PCI_QUIRK(0x1043, 0x13c2, "Asus A7M", ALC882_FIXUP_EAPD),
 	SND_PCI_QUIRK(0x1043, 0x1873, "ASUS W90V", ALC882_FIXUP_ASUS_W90V),
 	SND_PCI_QUIRK(0x1043, 0x1971, "Asus W2JC", ALC882_FIXUP_ASUS_W2JC),
-- 
2.53.0



