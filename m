Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869114;
	b=hlSXrGBktfT4A5D5rzouYa0fEi2s3S6PJFMpIwoC4H+gTu2cDog1Q0/vgKBYjKxmNgLI
	 Bm35xScMfXvBovqzyElNnqJIjd92fV27ZdiEOxUeobPas1+dVxMR+bZQNjlSF0RAyneyu
	 fJKUjgGrWggmvak+HJDR4Ep5cROD73/OLwNZ701aQHTkSvaMvHVIfUTWwRdh8rQW56lm8
	 BnknKPu0SUCclmamR6SULXi8P5fRckkm+LNqvLC38Iugpk8hhNLA1hI9LuqX/Fu0gLA2l
	 M+XNeMMwlZWTEy09BH3oWbIBpCIEDOn88RP5C5AcWplNwFaxyLDHRMJkzDafF7MT0Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xONv/89mTfbLasWv0hRzugKn/LnXHJqWsGupQv6+Vk8=;
	b=SBEuv7JDCn3oqYmgD9IL7kWNyXv8xifJa6jh11zIuhGkFJ4AN5vJj1bB7uX9LCqu/IVs
	 eJ0iOlgF0xZO3bSslLr8YAUQeHrPvhWDABi52ptslJe4Rm07FZnmV1nfgYa/x465uNvpN
	 5h8d49EkzBqqM8rt2Q5hVfcX0y9g4fTACMbQTSFPebFQQ+Vr/wnRpT/5vaY1UjNcEkcOh
	 ye8Afc38tAv0nPi0733l+qczZ/L7Kb7yeCsjOfuPhJRbfj0bxgh7iGaeDAM5N2lDulnqC
	 zP0FZzIWk7udMA3dc7yLBXQqPK35EmV2HGkV3C6Wt2EgEPEmPRLSL29RcZVc7tR9Gpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ryrsBcxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC79606A687;
	Mon, 21 Dec 2026 16:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ryrsBcxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66BC71F000D9;
	Mon, 21 Dec 2026 16:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869113;
	bh=xONv/89mTfbLasWv0hRzugKn/LnXHJqWsGupQv6+Vk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ryrsBcxjoP8+CGG5v0At/y+f6wDHvf9iC6Q5oHs91duV4ctrNC9On0j2xxKN1VFQ3
	 SLMacgUafz/wZXkRAb0U+aB6JF1Ct20jG+2pDW3Y1BUvKHV3sQa+y8yGnBOPlyxs90
	 NRax16kExs6xZGCWDwwYEV8ynDZey3NwNG04yntg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Strozek <mstrozek@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 265/359] ASoC: ops: Fix volume limit for SX controls
Date: Mon, 21 Dec 2026 16:52:45 +0100
Message-ID: <20261221155112.203828429@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Maciej Strozek <mstrozek@opensource.cirrus.com>

[ Upstream commit 8ebc1c130e9e3ccbd166ad600cd08af988f25097 ]

SX controls define the max value as steps from the minimum. Current
calculation in snd_soc_limit_volume() can reject limits for SX controls.
Adjust the limit check to interpret max value as steps from minimum in
case of SX controls.

Fixes: fb9ad2448508 ("ASoC: ops: add correct range check for limiting volume")
Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>
Link: https://patch.msgid.link/20261210142820.1907103-2-mstrozek@opensource.cirrus.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/soc-ops.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-ops.c b/sound/soc/soc-ops.c
index 59ab521f99a84..6c32fbbe94fc0 100644
--- a/sound/soc/soc-ops.c
+++ b/sound/soc/soc-ops.c
@@ -456,8 +456,15 @@ int snd_soc_limit_volume(struct snd_soc_card *card, const char *name, int max)
 	if (kctl) {
 		struct soc_mixer_control *mc =
 			(struct soc_mixer_control *)kctl->private_value;
+		int ctl_max;
 
-		if (max <= mc->max - mc->min) {
+		if (kctl->info == snd_soc_info_volsw_sx)
+		/* For SX controls max is the number of steps from min. */
+			ctl_max = mc->max;
+		else
+			ctl_max = mc->max - mc->min;
+
+		if (max <= ctl_max) {
 			mc->platform_max = max;
 			ret = snd_soc_clip_to_platform_max(kctl);
 		}
-- 
2.53.0



