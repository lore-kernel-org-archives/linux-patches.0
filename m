Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440752;
	b=mnmRj2LWj1qo94t22tBeocPlYvO9+rGPA0MH55m+tiMvXUEydT8y1rTXCnSlbQ7hV0Bz
	 aLDTfBJMx9543ERLd8GeA5/0HEhox00h+uhSAqhxhft1P9lHeYueVWGfS3UVNIOIc64nC
	 QGDbRk6DOp7NnKgo6ronBI+hhkBVmOJYyf1EvVPKsNlRcniQmE2ard3mruR8/6KqkJQP/
	 9U/MeH2u1+B3cbvRIzjiR32V+oYRQ1k1N4lefRjJQooTpw500B2jTwuSVE5MVJGw/NINw
	 A/RHJ10PVxGeutToRpFlPnuA3BSonc8obrNPsS20QJnEE8EA9Y7BbdmPmIAtOvwr/fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440752;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u6baolpBqfTo1Sok56NL2FOtK3pK3FduWxwwAUCyvnA=;
	b=QP4Pz9EzVX9xjvHDPy6/7Xsm/y8u2MWqbAb6oZ7DBvE/7f44pxO3LNSiuWGHOCNC12vm
	 yzVTdoIBnUelsESEyI8RuTgXxEj1t+K/UTpqFgjbwKH4emFvEibqbCJrTYCe0gVnAid9D
	 AZnGOApkBDVPB7qV1TYX9k7vr1OuiUPV113WdcwW/DZGddAmVAzzgKmpOV1xia9kRuBQo
	 oOiU3lFo19tkbJBrEQ35sB1VJZRCnjHmpqS9nU79GyRL02vd1OBBTROua2SAacVw4M3/0
	 bwqkutYgXgewjVzAKlOKu3XosxZRPmRTskC1hfkYQaRyIBNwMNbo0kHwC2BvHCN2Wpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ElJRXKOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52CF606A326;
	Wed, 16 Dec 2026 17:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ElJRXKOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12A71F01562;
	Wed, 16 Dec 2026 17:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440752;
	bh=u6baolpBqfTo1Sok56NL2FOtK3pK3FduWxwwAUCyvnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ElJRXKOCVLek3wBk07sXtDlfE8Yz4AU4OJDl3TFMtRpILVfhcy0QREqxUI0Ravprx
	 nKFg+5GJaf7PxoYOk8avBCbDcBXMMWJ1U3Lrt1saaw9CKOIahWmV8T3sCy4tr9aAGl
	 Lf6MNlSzqiq71y4jgeRcc3/cDSl09QWkBEjXIzgw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shenghao Ding <shenghao-ding@ti.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 178/747] ASoC: tas2781: Fix wrong config count used in fw header parsing
Date: Wed, 16 Dec 2026 15:44:08 +0100
Message-ID: <20261216145310.497653993@linuxfoundation.org>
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

From: Shenghao Ding <shenghao-ding@ti.com>

[ Upstream commit 3bb8ef7119298ae3e24cc787d719dd79b60546e1 ]

fw_parse_variable_header_kernel() iterates over tas_fmw->configs[] but
bounds the loop by tas_fmw->nr_programs. This causes out-of-bounds reads
when nr_programs exceeds nr_configurations, and leaves cfg_size
uninitialized when it is smaller. The offset adjustment for skipped
configs makes the same error.

Fixes: 915f5eadebd2 ("ASoC: tas2781: firmware lib")
Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
Link: https://patch.msgid.link/20261209120843.810-1-shenghao-ding@ti.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/codecs/tas2781-fmwlib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781-fmwlib.c
index a2c4602eb5744..66b34f0f3438b 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -658,14 +658,14 @@ static int fw_parse_variable_header_kernel(
 		goto out;
 	}
 
-	for (i = 0; i < tas_fmw->nr_programs; i++) {
+	for (i = 0; i < tas_fmw->nr_configurations; i++) {
 		config = &(tas_fmw->configs[i]);
 		config->cfg_size = get_unaligned_be32(&buf[offset]);
 		offset += 4;
 	}
 
 	/* Skip the unused configs */
-	offset += 4 * (max_confs - tas_fmw->nr_programs);
+	offset += 4 * (max_confs - tas_fmw->nr_configurations);
 
 out:
 	return offset;
-- 
2.53.0



