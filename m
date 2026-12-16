Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440716;
	b=Q2sjG/HRyKJiPwlawUpJw2hWZxtlR25lW9krj3GZJ24Uy3BlZ0j6lJyyDVrAr4wcIQNk
	 2GDVuX3ZpMuz0Xm5faUUYzpn42t/I1FH+QJ9uPzhxNOrjrukkgTV9eG5w7YqqTeM0/n24
	 AdPxJEd4AJbnWOGMauXu4pr4nbdkO2IXAFEy9t9hUXZuAIPebbDwUQz3CcBEi8Dhe8VWX
	 ovrkzGck69ronV6sLTGq26zE1c0VUlpjXv9lf4fYy4YxQRXD9tVF6LQbN2s9FEyRM5XK1
	 z3eEEzrzjUFbb/BMWtHGCOIZj+rLyQOicZAj+NukXn4Enx0XgEA/ScJr8zF2DVKUH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B9LyoS8n0FfDXzh1Ugt8O4eeBq9167PF5u6WPPj+DJU=;
	b=j/6sf+4qvGCuQ4uqERxVTGZkROf1ZizHdJKIVDvVsOm/r4+07YaCkc5ZLwukmERJRHnL
	 2/8fcOeLpuhHp2EmtthtmgVOVtS8ZAJJDnEhYa3+PMNSxrj4v9ZRAN9Pw7onqRAfUEzeQ
	 PjIPWy6BqjLl7G1qgT+vinPfVJCp8DAXhE+f2NtCEbCCKJTIqrd5nXfCiYuG7WSe0QvQC
	 xbgOKgc8GvcEiZ5qb/5MMzVf7fmqUhaWykR7kWmfU96Lkioxlcj5XJQ5zctfROvnspIsY
	 Y2vZzyndP+B2n3yHHGJcZakmORzcgWoOExFp/K8P6evQE8ACtg1m8JZfTOQLgebh5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nn0QutGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2C7606A322;
	Wed, 16 Dec 2026 17:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nn0QutGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63C61F01567;
	Wed, 16 Dec 2026 17:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440716;
	bh=B9LyoS8n0FfDXzh1Ugt8O4eeBq9167PF5u6WPPj+DJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nn0QutGL7Iqpgd68M1Zrl4at+l8j8Y4LwTH3QGyR3gw+QXBZtAIN0tVZhg2t1r/B6
	 uLxEHFzXlw34VBH3316EOJ6zzn6EGy1l5lVMus2R5GpnXxwO5Bq5MtZScRP5Q53Knw
	 RU1PG95FBZ3MJWsgvO4nhLBObGINwBgFo1A88UYU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sungwoo Kim <iam@sung-woo.kim>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 167/747] ALSA: hda/realtek: Fix incorrect fixup definitions in alc269
Date: Wed, 16 Dec 2026 15:43:57 +0100
Message-ID: <20261216145310.187989801@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index add8081e93626..8da9325927e78 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -9635,7 +9635,8 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
 			{ 0x17, 0x90170151 }, /* use as internal speaker (LFE) */
-			{ 0x1b, 0x90170152 } /* use as internal speaker (back) */
+			{ 0x1b, 0x90170152 }, /* use as internal speaker (back) */
+			{ }
 		}
 	},
 	[ALC299_FIXUP_PREDATOR_SPK] = {
@@ -10618,7 +10619,7 @@ static const struct hda_fixup alc269_fixups[] = {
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



