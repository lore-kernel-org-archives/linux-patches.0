Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382426;
	b=olAJt8/WUxArcBj0DTgWtQlZc+AKRUPCD8nIU/GjdXfUHyitGeR9tpE4eZGyJwdeVlH/
	 tw4jJtZ6rrBZes1O4Qk6RR0se9KESwwLxzosUZlObj+C6bQRSkJxjGffsX1Bp/3tntk1B
	 ss1hv9hpTvzB/N0T1tPP6aHlI9dM2afeTWf6Ch5776ItmvrBslHTzCJhkSDeXeREtyGW4
	 5Zhsbpw7wswxlj3o9dh/bAuNj1U1DusV+FxAI5fARNIDPJM/gZycSfffXVtzKEg+TWhdU
	 0T4tW59tMC22vD/n2/NZqu4ex5WxoS9optV8s6qlG3wSE5uflQ3bNjNKncNlqArrBiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fzl3GYejdzkjb8i/jnrxg3OURAYaEPEGfRvgCaZZcRQ=;
	b=A7nJI5BcJfapzIbDF+9Of1vCIh03M5EBfAwSGEfNt/apVR1pp/j0ydUNibDsGmZLhUKw
	 KmX42h8YZEXfuHxIdxsOjIAxO3XSfI+4AMqBZKfvWbFxLi+ZdtPn/38kfUfFnmFESasEr
	 MsuroNE44owpHkV8e554co3wjsWxIKBRjEr2Alcfkf3Wgmf+KKIVsNAC6FupqIVxKSbIH
	 cP1P6YREqhhcjql+sr9y+O1jtiMobD3LXPwmjuUzKqyga1ZiAXQ/01QWvrCO8ZkPqxetO
	 PjUMP6APDQxzdu16lEy0DYXOZg7iFwwr7nHU9O2HXtRVNHKJYoMl8oUzS3aUG5X5yDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p3LmMhZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C7C606A33C;
	Fri,  4 Dec 2026 11:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p3LmMhZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D90A1F000CE;
	Fri,  4 Dec 2026 11:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382426;
	bh=Fzl3GYejdzkjb8i/jnrxg3OURAYaEPEGfRvgCaZZcRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p3LmMhZgWWOPNo+oWkW5saxIvoPyRDH36ug+wPXBiDmTJOi/KgU23jDYpZc2C7grc
	 Uq606bq6eYhDjGpa+trqRYwQ+KAYJ0M2Ge33vnkp+sNXcc2BwpPun7jIOTIp4/tfMp
	 dBUTIbTC2buBrj4tCDgDKRCEG6QTsXpQAnYBho3w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?V=C3=ADtor=20Hugo=20Silva?= <vitorhg20080@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 447/703] hwmon: (ads7871) Add error handle from spi_setup()
Date: Fri,  4 Dec 2026 19:05:46 +0900
Message-ID: <20261204100639.688759017@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Vítor Hugo Silva <vitorhg20080@gmail.com>

commit 449cdc5e29c63aa66b41ce8c2783f6b0d84c62b0 upstream.

The ads7871 probe() ignores the spi_setup() error return value
and it attempts to write to registers even if spi_setup() fails.

Return the setup error before accessing any registers.

AI was used for peer-review the patch.

Fixes: e0c70b8078629 ("hwmon: add TI ads7871 a/d converter driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vítor Hugo Silva <vitorhg20080@gmail.com>
Link: https://patch.msgid.link/20261118092928.163553-1-vitorhg20080@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/ads7871.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/ads7871.c
+++ b/drivers/hwmon/ads7871.c
@@ -164,7 +164,9 @@ static int ads7871_probe(struct spi_devi
 	/* Configure the SPI bus */
 	spi->mode = (SPI_MODE_0);
 	spi->bits_per_word = 8;
-	spi_setup(spi);
+	ret = spi_setup(spi);
+	if (ret)
+		return ret;
 
 	ads7871_write_reg8(spi, REG_SER_CONTROL, 0);
 	ads7871_write_reg8(spi, REG_AD_CONTROL, 0);


