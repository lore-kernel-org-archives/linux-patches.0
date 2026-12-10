Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914999;
	b=iwK72nPkBxbdIzmK928Gm0SrctZVqarAEtfC0wzSbAhaWHqDLE6zZDZU6jEm+cJdMKo/
	 A7/wjHOTpOFV+R+7eREkaUBQ3Vqiw3hQH3muqQRoA4SymjSSqVCiMqvTpl6PlnkKKUoVn
	 9qz1g5tYaI/MBvrybGRoKIZ6ZS6EehOwJyVy500GiylOx8T8GvINDz66gCTWm8RGMMug2
	 0RuUgbypy3FnXqTWJJDrG3xZDSZuAeN7CR2AuItF3/ZjVYCkCgMkMlmTBLjXHRCCz/ccO
	 j8yCzWF2CmmOAJlykCJVYdMnFvd4HnVJ6gDAvTEyLbW9EhJHkIYJFN1YllxQ8ymSnng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zQ8Z5VPZVacnBbduGmuFeT+LqnU29/KR7oSX8GldkfE=;
	b=Z8TxFHXLt4HBB6jsZYUCzJkW5PCuB6ftI6ppMqJESwNe+JKG5TMcR82uHdDW9yIrzteU
	 M1i/JzP4szWx+wVX43X+uJr3AS2VyCe1xWVIi+6ZRNIP+qSbCYjjSUsD5EhTLMr0kUZ0z
	 Wz+y0GTMXuFY203Z7qqECraJdxZlqL2CR+o7Wz2BFoohx1XZwFuOiifhSvOkFwqbdFid/
	 IWunR7v8con4EuqBJQhmJnHZsuyDql4ArpsReSAYk5zRfW2owjOIHARlcca1quG3NfvhI
	 BVJ7zS9ucLKgQupuL/wzkwTaYhiIcfy28ta1NI7UWoWpyoRcjGlmgA7CKutz2IaZn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jwW67llm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E318F606A31A;
	Thu, 10 Dec 2026 15:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jwW67llm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13DC1F0092B;
	Thu, 10 Dec 2026 15:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914998;
	bh=zQ8Z5VPZVacnBbduGmuFeT+LqnU29/KR7oSX8GldkfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jwW67llmOTTS4zCXzLm5YwOvgwthKnhsIGNfHhJ4bXUMH5Zlqpap2GthjQQWPgFw8
	 KmZ2dnQ0aK9sk9ZOBrngGio2diVVo7stJUMLReGllcDrlC8/RwzHQyQ0qAeR243F0D
	 SF5jsXzLAhzp78/6d7Eob/LM4Ag8m3NeSKfH2MM4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marco Giunta <marco_giunta@outlook.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 466/592] ASoC: aw88399: fix register used to disable I2S TX
Date: Thu, 10 Dec 2026 14:38:57 +0100
Message-ID: <20261210134044.079463293@linuxfoundation.org>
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
[ sashal: Adjusted the patch to update aw_dev_i2s_tx_enable() in the original codec source because the upstream file split is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/codecs/aw88399.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88399.c b/sound/soc/codecs/aw88399.c
index 63c849a19da72..c0440ee9f18ed 100644
--- a/sound/soc/codecs/aw88399.c
+++ b/sound/soc/codecs/aw88399.c
@@ -653,7 +653,7 @@ static void aw_dev_i2s_tx_enable(struct aw_device *aw_dev, bool flag)
 		ret = regmap_update_bits(aw_dev->regmap, AW88399_I2SCTRL3_REG,
 			~AW88399_I2STXEN_MASK, AW88399_I2STXEN_ENABLE_VALUE);
 	else
-		ret = regmap_update_bits(aw_dev->regmap, AW88399_I2SCFG1_REG,
+		ret = regmap_update_bits(aw_dev->regmap, AW88399_I2SCTRL3_REG,
 			~AW88399_I2STXEN_MASK, AW88399_I2STXEN_DISABLE_VALUE);
 
 	if (ret)
-- 
2.53.0



