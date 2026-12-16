Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444587;
	b=OUfcjE/pUWeV+3WxM7GwxZ71yL+bknlK61GA8ysFhuIZH3J3bJHVLhFP4GzzPRZ26vDx
	 jUb6e1RueF4PQsrdAcJxfu3JEjuqRWaMpNQWQnmde3TrpCkzzKkcFjk50iA8LmG4uh2GQ
	 Y6kV0/fZtXC0ghaRhT8+XFJGcEWD5MDBlzv/GzMAe2QIy3WXSvChZEk61Byp6HWZaRep5
	 T15b8jGERI/VGUFg6029P6skbJ+fPwV1dPT7kA01xI46h8bt8/wp+1q8aZPHcaRnFx1JA
	 F0aX4bV4WVA2Sc/kZznlDethEoY+lRD2DvBNKSgcEK07pHYWFVxETx54t8lBv58qjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oPdDJUtyiR3pFimZ10L3oMUP1VwGP+eIkmFGiGr+0nw=;
	b=gxIgCKiGQ408nVcu0ZH2rpI1vQcs6zO+RoSe17IK5AYdqzf7ZbPzSmR/J8m48uzg1qHE
	 PdiYFMQcphLPv7p2kn7MyJRS4Skdfpq3fctSsssxrQYzsKTrGwZPmDjst8poKkFq7qnhh
	 alqrTV7egeYTvjNWuu1+JP4WgVyh2MxXc9caMKfs9dUi/nmB0mVxMveoYoVkALl5QM0Du
	 l8o+0Uiq/4Y8WjTU+RMO78rCTo3/nGKpRL2Q4wMrEnIkjkuqx9tVU2mpVaSqeb/VjszBP
	 O0ovL7/s2USAeN7VDYgbULXe+PufboIDb2k7Gj6KcO2HFEGVSmNkW1cuRDP8wA71FFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b62KfLSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3319606A69E;
	Wed, 16 Dec 2026 18:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b62KfLSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5DC1F00936;
	Wed, 16 Dec 2026 18:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444586;
	bh=oPdDJUtyiR3pFimZ10L3oMUP1VwGP+eIkmFGiGr+0nw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b62KfLSDqXHC5P6WbgrpeL8wqYbR87VApzCsPBPQfN4e04ai0KkyJ2Pw6I0YyQfL5
	 lgtjdVuobDPBBrympNRocZQTW4+pHB4mzLWpGZwcvsRCA15mNYsoDklt6Ajc9JNpPU
	 HHnh1zgbNKmgi95d0dMPdjP5pjo2ATER2s7ta/gM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sungwoo Kim <iam@sung-woo.kim>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 123/540] ALSA: hda/realtek: Fix incorrect fixup definitions in alc269
Date: Wed, 16 Dec 2026 15:46:20 +0100
Message-ID: <20261216145249.412944469@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Sungwoo Kim <iam@sung-woo.kim>

[ Upstream commit e93088bd28c79c86290ea1c6e8460cf67aa09001 ]

Fix two incorrect fixup definitions in alc269_fixups[].

The pin configuration table is missing a zero-initialized terminating
entry, which can cause the pin fixup handler to read beyond the end
of the array.

Additionally, ALC236_FIXUP_DELL_DUAL_CODECS incorrectly specifies
HDA_FIXUP_PINS instead of HDA_FIXUP_FUNC while providing a function
pointer in v.func. This causes the fixup handler to interpret the
function pointer as a pin configuration table.

Add the missing terminating entry and correct the fixup type.

Fixes: 35fdc6e1c160 ("ALSA: hda/realtek: Add subwoofer quirk for Acer Predator G9-593")
Fixes: a4517c4f3423 ("ALSA: hda/realtek: Apply dual codec fixup for Dell Latitude laptops")
Signed-off-by: Sungwoo Kim <iam@sung-woo.kim>
Link: https://patch.msgid.link/20261208222448.2933219-1-iam@sung-woo.kim
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index f36c84105ed92..d2c9c49c80f9a 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -8868,7 +8868,8 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
 			{ 0x17, 0x90170151 }, /* use as internal speaker (LFE) */
-			{ 0x1b, 0x90170152 } /* use as internal speaker (back) */
+			{ 0x1b, 0x90170152 }, /* use as internal speaker (back) */
+			{ }
 		}
 	},
 	[ALC299_FIXUP_PREDATOR_SPK] = {
@@ -9776,7 +9777,7 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chain_id = ALC269_FIXUP_DELL4_MIC_NO_PRESENCE,
 	},
 	[ALC236_FIXUP_DELL_DUAL_CODECS] = {
-		.type = HDA_FIXUP_PINS,
+		.type = HDA_FIXUP_FUNC,
 		.v.func = alc1220_fixup_gb_dual_codecs,
 		.chained = true,
 		.chain_id = ALC255_FIXUP_DELL1_MIC_NO_PRESENCE,
-- 
2.53.0



