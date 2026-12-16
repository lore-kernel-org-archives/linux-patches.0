Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438012;
	b=YP49VQI7xeLwS2qbe23U4mHUyCDlxVLPrjCrbzw8CmB+hSlhTGWMKJVIa6VttGXBcq4A
	 6IuDOw5THjgSluzMVWO8JEgAyvlAJLQ6jxPf8/uR9wvOPrQ5dIqN4oFSVNu2wW2gfN03l
	 XTsbQ2JHVm9Y2bB0k7e8MiduGY7iB5ZFgDzX44HNMntH7o3Fd/msImbjG4ecUCsX9UYQk
	 2g0Ax9l7pfGtR9XGGI4JEVv6oVaIiJBGgdh0DyTaQXnptpC8CUjvwwk1TSw4GZqCPIiyL
	 JwGfiJB0NC4a/sPoPLYMR/yO+zkuqkRCln7ko5rnHcmCV6xdjzUZN/tHzxmUcVkLppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UZCr8icveGdaswP0jjCxvs8ctGQ3+mrSSPq81FkgE3A=;
	b=n6zvlE+xn//zV4d87dmeOr6uGRWdO6dgebxJ4cF6Cgmgp627AZg0+Sk0yrv08fuH/M0E
	 KIe3So3EV1CrJee3iksoogjzFMFFNnmjbl4owWb55ziOcDvxkZOrVfM9UQNaboWomoF8p
	 Yw5oq69fwwvZehuCc/W1kNJ7jtHDEp00DG7VrUwj16lRb1CXWg6M6a62SscFdMTIOJ+ea
	 BXxSbP6B7UXiH9ZgTP//yw4e/JsMLfAEnkv9zvR07O7+PvCkcIMqb3F5uvTPHPZxJMDEb
	 gR5VTMWK5KHwCP/coPz6SXUx5KCYu1VyBI2TQ3lIQkDJYAUl2QL8XU4Zixk8wsWRXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IKgCs8EM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4116606A324;
	Wed, 16 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IKgCs8EM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 557BE1F01565;
	Wed, 16 Dec 2026 16:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438011;
	bh=UZCr8icveGdaswP0jjCxvs8ctGQ3+mrSSPq81FkgE3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IKgCs8EMphNBWws5sTsI5JL+YbppyvIJuQjBNW0v2BZhaynixf8MXCSaMfY9b2+70
	 ezVJ8ysSSy1/NcUb51tNjm9lwRaCu6KpzNPynpQrCrwudnbxFZDFHioKS3SsEjES/+
	 QOgowCIyYTo6KjSCrypU71D8OHHUCngnr9o4mBkk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sungwoo Kim <iam@sung-woo.kim>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 141/986] ALSA: hda/realtek: Fix incorrect fixup definitions in alc269
Date: Wed, 16 Dec 2026 15:40:00 +0100
Message-ID: <20261216145332.957901691@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
 sound/hda/codecs/realtek/alc269.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2c26bdcb3bb64..69ed93dbff6a9 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -5466,7 +5466,8 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
 			{ 0x17, 0x90170151 }, /* use as internal speaker (LFE) */
-			{ 0x1b, 0x90170152 } /* use as internal speaker (back) */
+			{ 0x1b, 0x90170152 }, /* use as internal speaker (back) */
+			{ }
 		}
 	},
 	[ALC299_FIXUP_PREDATOR_SPK] = {
@@ -6437,7 +6438,7 @@ static const struct hda_fixup alc269_fixups[] = {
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



