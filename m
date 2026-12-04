Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382154;
	b=4AJcxty/G+mtXDy9Zt8HR1DFURKO446nlbbKda9Zl1AMoQRGSvSYmtSyZ3kakrNrhTZ5
	 pcQmgjUakzmEHS4+juhnptl8u3PH+Mc+ZDLLSgh0S9C2nvGh2rNVYCNwNqlUNFeCw11+9
	 QgDCIRyd8grAKtn0VrBQ8toimrIYJS0o1L3y/iTFaI6ZgyMcT9HR5li6ztYdkVJx5ZoGp
	 sR0COkfOoF+z8fP0j7yqfl2QLu1Hck1us9MPGmI5urDpbQTD1ZVKCSZQt7tlwLTtByxio
	 /w4Hbo0kxcJu3AxPT4duAE59qzgDPdaRMbpmIXGZGUEsJcIFHAFT7h6xsMKPSNE+8YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UvEobPNcDQpvDYwtgiZGBJEKimEU3P+y2o/URmLSUaM=;
	b=ihPy0OLgaDuRnnu/JY+UzsrOfReeCkalGM4hRA2h59pj7epv4MHxnR0Jpw5ltjYgzrE9
	 F3wsXgfmfCdNtq2mrP+FWf1ymRIMjV/krh7NqaBU2VyRKB0/Q6RAmNwQ91d+U1q6VeO6A
	 vWFZanXt1/s41LRFZ4IlMyIx1lzrQsfTYpDefJNL2A/9v9buEn2jpuHGth2i6j9nNVsMk
	 zuz52XeWnlx+D46+6BlyjxnV8AtI8YgepyKwEPD6W7Lk6ZUxCD7VHVGa/W0aDfBw0kUaC
	 GzycA37A3RFy25nqTNYRhqaJq3rRf4SeglGGe5BDwvSR04XSMRvdhOA8Q1Gu/YHLkiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ri5UpcZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7998E606A32F;
	Fri,  4 Dec 2026 11:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ri5UpcZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95201F000CE;
	Fri,  4 Dec 2026 11:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382154;
	bh=UvEobPNcDQpvDYwtgiZGBJEKimEU3P+y2o/URmLSUaM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ri5UpcZ8SHNx7O1p0jHjOzQZUkip1HmEaIbw0FjJtk1F3EUHBgblpEXx+yKDK4oJV
	 6jRa2giZwKYS9Bbz9t0Rs4AaEcO+T7bFbIGTKQ+jPMG83dyDJtpPQ+94Z339vp6vg9
	 QNjy7D5KmNxbPgeag+AbuT1j2OH5ViIBRJRAkQnU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marco Giunta <marco_giunta@outlook.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 333/703] ASoC: aw88399: fix register used to disable I2S TX
Date: Fri,  4 Dec 2026 19:03:52 +0900
Message-ID: <20261204100636.644914287@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Marco Giunta <marco_giunta@outlook.it>

[ Upstream commit 1e5a677a5c53b96abf8004cc4d7ba0387f4e8505 ]

aw_dev_i2s_tx_enable() uses I2SCTRL3 when enabling the I2S transmitter
but I2SCFG1 when disabling it. Per the datasheet, the I2STXEN bit lives
in I2SCTRL3.

As a result, the I2S transmitter is never disabled when the device is
stopped.

Use I2SCTRL3 in both cases, as the vendor Android driver (aw883xx) and
aw88166 (which is also derived from aw883xx) do.

Fixes: 8ade6cc7e261 ("ASoC: codecs: Add aw88399 amplifier driver")
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
Link: https://patch.msgid.link/SN6PR19MB23038B66A212CA32A4B6B3CCFC472@SN6PR19MB2303.namprd19.prod.outlook.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/codecs/aw88399-lib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88399-lib.c b/sound/soc/codecs/aw88399-lib.c
index 7d4d701083376..fd384330e1d0d 100644
--- a/sound/soc/codecs/aw88399-lib.c
+++ b/sound/soc/codecs/aw88399-lib.c
@@ -561,7 +561,7 @@ static void aw_dev_i2s_tx_enable(struct aw_device *aw_dev, bool flag)
 		ret = regmap_update_bits(aw_dev->regmap, AW88399_I2SCTRL3_REG,
 			~AW88399_I2STXEN_MASK, AW88399_I2STXEN_ENABLE_VALUE);
 	else
-		ret = regmap_update_bits(aw_dev->regmap, AW88399_I2SCFG1_REG,
+		ret = regmap_update_bits(aw_dev->regmap, AW88399_I2SCTRL3_REG,
 			~AW88399_I2STXEN_MASK, AW88399_I2STXEN_DISABLE_VALUE);
 
 	if (ret)
-- 
2.53.0



