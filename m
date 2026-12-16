Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442690;
	b=uJNDM0GKxcafneJMRvfKSJeGhWCfGEQATD4SEMCI9tHjvDmDFwoopOD49FMXTaOtq5lg
	 EsKgwBUeJERmc/u86cKp8druSmzfQwBip6ALwBJ63l887QXnSpmD+inLQqQH0rHPh/1Me
	 AJPm8ILU6GgKZrytOW+orHYNpjgKIDscxV2VUYAYPGGHyLDN9j6Fxynnyo9Ik7m+FczCP
	 ugK2CM7qNLDx/kOPjCjYTfwWmL3bdZwLqs5kP0LnyxCHeUVFH03guBhiPOGennQNp2lzh
	 X1aIHwO4DRPb9G/38w4MMgEuXuTXEtApE07BVwODAIy+t4fPNagX+KIW/5KvW2eKSfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I/Xmq8MR0z78+gAOxEXqHs4IKCum8xTciC+5qaoLlFA=;
	b=VcVVE1d3PtNsNHMraOdQWR0hoCBi3478xwnsXlDaczffp21KOEWiI9qLMuP3VJ2GN514
	 c/J1lxMENIEf8/ZVOHGAbffKMunDrtBAFKiao/Thn7/yvSyvBo6ts9KY/32VE0v8dGD2o
	 ePN+xejqYWEnj8gbSrBlax+YQxrxoywjmIeAYPunggg+hsCHX8yAXHJ6/1Ka9u6LVDiMt
	 M1kObTdmyb+r+4iRov9vUSxzFFZsoh+6zc0qQRMjFABnHS+cYS31ZGCiQRH8KxXtItwUG
	 uAvEX8D95srZcFG33UF8tEdqoe/3zilfrb69nAmlxVRs9iz78dqXK0mSmT/0MLP9E3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pxde8y15;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDE6606A31D;
	Wed, 16 Dec 2026 17:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pxde8y15
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AEF31F00936;
	Wed, 16 Dec 2026 17:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442690;
	bh=I/Xmq8MR0z78+gAOxEXqHs4IKCum8xTciC+5qaoLlFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pxde8y15lq1fcw2tp4rBr33Nz/u4FmLT6Eo4wMj6y+N/J1QWtLxDM+Gs0VTJ1Wnmt
	 TtYrwL1uH3bJhLkkhoQvELlgv459cqGtLKXpENNSYZ1tGGNZQC0QkV0rIfyTH5FR++
	 xCEkxP/P/iAFEdTUGvAJOQnjffPcmfGjO0Fjeoow=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sungwoo Kim <iam@sung-woo.kim>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 127/631] ALSA: hda/realtek: Fix incorrect fixup definitions in alc269
Date: Wed, 16 Dec 2026 15:45:03 +0100
Message-ID: <20261216145257.469852207@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index ab8b6f424eacd..fb7747cfdfdc1 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -9008,7 +9008,8 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
 			{ 0x17, 0x90170151 }, /* use as internal speaker (LFE) */
-			{ 0x1b, 0x90170152 } /* use as internal speaker (back) */
+			{ 0x1b, 0x90170152 }, /* use as internal speaker (back) */
+			{ }
 		}
 	},
 	[ALC299_FIXUP_PREDATOR_SPK] = {
@@ -9935,7 +9936,7 @@ static const struct hda_fixup alc269_fixups[] = {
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



