Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914809;
	b=4a/JgHPICQBGqeJ9o9BFCgKgp/yuQXth/SZr1l2fRXCzaxmnfZkhQCuD0BqDvz005BW6
	 LOpETbXCcTumMBTcV7LfdEfbhqS6hDB2YiwCAOv/Yg7prdCzxEDKfX1NZ/9+1Idob8XiM
	 XmvECOKHad4rWVSlJqXjKKGS9PvY3haRmUqH93q7ZggYaZCYRn1AgLNgzEy8BzqR/Dfpb
	 7DKB0PcsDosnBBbGVsiu2/obKYKQye8hZa7mF+WfjW6HVzyS3M3sZmsb2nW3aJ8h7fbG5
	 zHLyCD3INTtCycwZ9p/6NkIt9GhACvLoI0cc6JSz4WD80FeDZ/lG9uy8+9Q76hLRWVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LtgBeQqs3v5II+l5+btN16paN2bwg3r96EyrJ47V1Kk=;
	b=u4Yr2/3B0hNndVssmAlTIMwY1tKSZZY64z+wt4dg8cDluC+NAYd+j4PmZAathsL3J7PE
	 ogKKeJSM9famf2RKnvWWMIJ3pE4zzWBCJgzJmMXxqYF20ta/cphRyFq6t9nMWH2r0hd/2
	 sCbHr+oB1Z5poDCjgbWVWLIylWtomfS+Y5mOkxw62ijsvPd8JvyL4oDLCfc8WIWAAANeH
	 lfSUOe1sPGOsZIBBS5jbalZG5UaYjIjjXHQDUIc17BBUgxaGLF1zsgRctgot1dBPIcCrY
	 WYUBpQt1rnMSyyHgQ4mugogNTLVrMVbkz8r3aJGEtXBVRy6R+X/gnGOslyw9Xotgf/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IS8vRcvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480FF606A338;
	Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IS8vRcvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424E11F00A10;
	Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914808;
	bh=LtgBeQqs3v5II+l5+btN16paN2bwg3r96EyrJ47V1Kk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IS8vRcvWOLY82NzS/Rhy84cpvcNdfCiE8bcWGyjBXrprcTMkK0uDY1I96MbiRR+XD
	 sfEOB2lVzYnh+PuS1AVmGAx/zNpg+WgRapGWzVFnqd1PkgYaHkvi3OoenqQ+W8Ufzz
	 qGntqvsxUhRcRFjsv//6+yu0b2CAkLhvDojOJyUc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Angel J <iamanaws@httpd.dev>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 400/592] ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone
Date: Thu, 10 Dec 2026 14:37:51 +0100
Message-ID: <20261210134042.446691187@linuxfoundation.org>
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
[ sashal: Retargeted the unchanged ALC882 table changes to the unsplit Realtek driver. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index 0eda3b7921d94..4cdd877347b5c 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -1998,6 +1998,7 @@ enum {
 	ALC889_FIXUP_MP41_VREF,
 	ALC882_FIXUP_INV_DMIC,
 	ALC882_FIXUP_NO_PRIMARY_HP,
+	ALC898_FIXUP_DELL_XPS8940_MIC,
 	ALC887_FIXUP_ASUS_BASS,
 	ALC887_FIXUP_BASS_CHMAP,
 	ALC1220_FIXUP_GB_DUAL_CODECS,
@@ -2502,6 +2503,13 @@ static const struct hda_fixup alc882_fixups[] = {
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
@@ -2599,6 +2607,8 @@ static const struct hda_quirk alc882_fixup_tbl[] = {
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



