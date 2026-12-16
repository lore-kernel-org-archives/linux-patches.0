Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433240;
	b=j7CtXbWYdlUclQpNLZjOh6lnM03JhajH3NcC/ygnRMqim+AlF2lqQ65EIrOhYjMavvXU
	 2h7h/bSzQm6IX1ffFchq0nbROi/Ho0Br9kquKvJimEX4SEHpj1RcQNhu5VU4m/qZwXN9d
	 NtaYdJBpUDKVqwSlChYMaj9h9QB36TmsRKt9uzgFNdMRVqu9OA622xIaJHwtrUcVGflJ+
	 efNR6+XtMTPttG78iaxqKYzCydNs7NWMenEniLbOp9Yd0xITG0KDJ3SWErjV+m5Fm2rAM
	 bB3XHuGKxLmlrTfiR36E140430kDe4QqdmdY16oTVwBUaZXuCoAiuiBySdjIkeZ0vtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UQIK6FXjRGnGEsAmx+DfkcVtqRNxsuHYLTL+TWOmheM=;
	b=szctFD6TIPYj778ZHjxv7dnoUHuHq6f6uubJ+Jkxc4QNnP3SM2f3gBHQmO5kO0JB5Q6R
	 VTH+ibHk699Q2UlGxzLWBCq40ey5l2/B0mGiP4BzVsoPvoQ3S9B90faL6FXq0KNHdv1vi
	 sGUtG2gnmGL+9uIlNrj+WvwjzeNgNLI29p6YFZakz6WADy9Zl25tLkNmSFbXcqZTazkaR
	 90m86KXC4Cw5QgWfqr9sMZKt3QUO6pST5jDlmqeMbnlaXjOl8uWJhbVd0N07X0ZvTfoDH
	 uJm2TRedrJN46bnAPArpxoEc6vOv68YPNNo2n7MO9Onm3DdIYXgSm6vMv+xn6EB+USQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sCfMORny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D669606A31D;
	Wed, 16 Dec 2026 15:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sCfMORny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BD81F01562;
	Wed, 16 Dec 2026 15:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433240;
	bh=UQIK6FXjRGnGEsAmx+DfkcVtqRNxsuHYLTL+TWOmheM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sCfMORnyfjQNrqnSL5FZJUZFC9BkekoE3ZTCUQzxD0lpWKjK+2lBHQE6jZrbv2a2A
	 aRVfw2zx/+gaX/VRSkeP3WFF263DW2flK0G566ZICDhEWmpJ0EGtJvArHwXNCFuei2
	 z95G3sy2nvMzbx0dz23/RNxxwYWvIqO+YtGqA3TI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sungwoo Kim <iam@sung-woo.kim>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0134/1124] ALSA: hda/realtek: Fix incorrect fixup definitions in alc269
Date: Wed, 16 Dec 2026 15:37:55 +0100
Message-ID: <20261216145345.951205181@linuxfoundation.org>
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
index dccd6761b12a5..7bb33c90ba4c3 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -5892,7 +5892,8 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
 			{ 0x17, 0x90170151 }, /* use as internal speaker (LFE) */
-			{ 0x1b, 0x90170152 } /* use as internal speaker (back) */
+			{ 0x1b, 0x90170152 }, /* use as internal speaker (back) */
+			{ }
 		}
 	},
 	[ALC299_FIXUP_PREDATOR_SPK] = {
@@ -6893,7 +6894,7 @@ static const struct hda_fixup alc269_fixups[] = {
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



