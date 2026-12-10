Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917569;
	b=YgkkMeAVJWU4PV0qY4soeq1ksEU0UdEVtlL9739z3nFH22oLUfX3gGdN90ZTFzKwS6gC
	 xL8801pC+u4rbrqw+Ze0uIXWOK7ypywPxSqVM3lfpo8jyTZMpLaCkYyj4oLCAEmEWQxvh
	 aqt0tSq9YMIPylZ7ztQFZv4zURc92XiX+tUpQmDUIgNv7KYjEPa1LuYoKnMuCXayWeixw
	 51QbcGCuCgTq9wJluML93cXaDgloHz7PW7TX4gS6kxk1MS7/md+S71qabVq2+ywqPOF+l
	 hq3hS3eL7xH3WwV8Q9CR6/yLOut8xnZ3QkpgY0A2tcdAg5nDqE0SdHfVhAz7a/ktRog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k3+eU0hv20+qC+TxtTLgCbcxeSzvcJt4bYtInd9PLbA=;
	b=aWfL8WLaoCjwkYqxDurfNzP9m50B5g+Z5e/h5jdXdt8STcISQ14WeEUorCtsYlN3EZDX
	 AWRdEgDwjZpjZ8tizCMmB8q+fRyL6hvUYMubxyXUlQCI8KaM7nmBbfG1f3Vaw2GAuwENK
	 ul/Gh8t23EJJYiL9u/jJOFkkgQ8AvBMPcwhwhK23jS/yrEvt+GM3KG+RfwQhjROyRYhdo
	 Uep6rDb7YwACghIwW0nqO0YzSSviprEZqQViC63Yk3x3y5AnJlVEddDzdVf+QFd+6MS+P
	 P3Of4zFie0ai4rzr+AkjR6X7N2dfkVe2lIj/JavqyGCZrQZ0a8xZRmjI27jNteRuqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GujTpvCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2CC606A31A;
	Thu, 10 Dec 2026 15:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GujTpvCF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AA211F0092B;
	Thu, 10 Dec 2026 15:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917569;
	bh=k3+eU0hv20+qC+TxtTLgCbcxeSzvcJt4bYtInd9PLbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GujTpvCFz9a8gaN4diVxzpmQc6yS54hkZo06ctfz4T3aNV7qnPqEkPqhZda/tTn2t
	 FBhx+7Xsc3WCliC+is6ChrT4w6Rs5OpRJrbZcKVzT3xbma56pkL91i4cVUHZi52rY0
	 16pUB7EKSFNaf6shTQOP0o3OTPjYEMj09Bo84Kt8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Angel J <iamanaws@httpd.dev>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 269/443] ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone
Date: Thu, 10 Dec 2026 14:37:52 +0100
Message-ID: <20261210134027.267643400@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Applied the quirk to the monolithic patch_realtek.c instead of the split alc882.c file, with the fixup table type named snd_pci_quirk rather than hda_quirk. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index ec56bc62c9652..592b0d1952ace 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -1985,6 +1985,7 @@ enum {
 	ALC889_FIXUP_MP41_VREF,
 	ALC882_FIXUP_INV_DMIC,
 	ALC882_FIXUP_NO_PRIMARY_HP,
+	ALC898_FIXUP_DELL_XPS8940_MIC,
 	ALC887_FIXUP_ASUS_BASS,
 	ALC887_FIXUP_BASS_CHMAP,
 	ALC1220_FIXUP_GB_DUAL_CODECS,
@@ -2489,6 +2490,13 @@ static const struct hda_fixup alc882_fixups[] = {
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
@@ -2586,6 +2594,8 @@ static const struct snd_pci_quirk alc882_fixup_tbl[] = {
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



