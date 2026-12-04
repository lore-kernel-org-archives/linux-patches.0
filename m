Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380540;
	b=lDaIGksmmAoC1Dro8/ojI+EyJWgy60yNFxfZ/3wjRslKXK6X8BAiG2+pg7u6KTFJ1NVr
	 pmsyXtkwGk9VCyqkvePML1TbWHo8dfw8ApI5soREBEOtk0kr5rkR25cyfFFizqHGfSEUa
	 e2JhhV9ckoPv3L2VZQ3mlalfPX9zMqIj0/J/8KHYM05g5QgWdmg30N22uN0FbYZEYtLDb
	 6SvKxpycN5+nZbbJ433l910aASsggIiOcKuSTuIMhJYZ5RIM9zkChSH1tqlQet43OBjv6
	 1vA9eR3GcSKRnDHWOSCBlqlFnsZDr8bhdV0890ugwZs3xLEeoDMs+z4i7H6yQLDZL/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BKIHZe3TVpA/ubzsYKWVgU6Eoor5CGnSu38SzRbW1hQ=;
	b=zAadFrpTsZqJQQmS0DT5XAxp37rfdoqJOnHke/r6ZHnwDAoO+0CeixDgnTP7Y2ZVvyA/
	 6u4QRY05FD3zk1mbjwJzxPpT8rPxdkViyBSDoeYjfl9nENjfazc/ngLRmdjX4+IG34uOX
	 7owUKMijBB7uoKrTdmJUlUghIb9+Df3S8pl9Z53lA9q/xDNZhloEE56sSdNv7WZJ8A4g9
	 UlSdd+uyflqNjdUC0xbQngCO5mMAFZs7ozJ0ssB9MSHf4l9WNZbWSHbxfggLd4ZTRxfGv
	 3zObWGU4WHn99rWhEI5QfvaurkYMorJhupv3eOPqDgh9SfK+0Dk03Ewidx+BTTiwzKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SZjvajKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDB9606A33F;
	Fri,  4 Dec 2026 10:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SZjvajKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445761F0092C;
	Fri,  4 Dec 2026 10:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380540;
	bh=BKIHZe3TVpA/ubzsYKWVgU6Eoor5CGnSu38SzRbW1hQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SZjvajKdNkJ05a0ziYElqLtqeTItuawiI9pfrrKIpc0kgy8Rn8MaT4TCHhjK4ZQsx
	 zA6BPXl19g3pIBZqmWY34YeqawSBgJiC9uhx2i7E529/AzvMmaPUlhMVbROAsxR1cU
	 fb5T9scrJ0vTlRU9vAtUjVl5CXlqPdf/KBkdnCQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marco Giunta <marco_giunta@outlook.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 319/742] ASoC: aw88399: fix register used to disable I2S TX
Date: Fri,  4 Dec 2026 19:03:03 +0900
Message-ID: <20261204100643.500753280@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 1ba0147cf4dfd..9aa2e9cde727f 100644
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



