Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383841;
	b=no/3oV5JaXsSyXAyXRP77xRiAmu/x4Bpa6UDjDPSL2qCYskh+PiE9xY8VpWngYojzPTx
	 tbm0xlKaMyaCJ/Rf1Fs85u1n+QWq18+n0/iZ1R+aLCqYLo/dxih+fjkykNxJ7zTey+VcB
	 AOGSvREnu4V8VGTzVIedu4GLtr6AGjtMrRbedpP0WXZVfF2FvztOm+weZkBkb72BlR5be
	 iNctNAi0oAlNAHssg53gwB36dgykaHUHK6VIZOigdjUJcxxrbpZox8mkwC/rCZGZMFH8C
	 B79aYv/EAeavNvcN8ptIWtBBIgGqE11t6VGIYPs8KsZpk+UiyaYp+G5m5yXyGYz3U3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9e5X8xSvyKFc04MLXCQka5w/ADjxPUlyl2p7huma4dk=;
	b=IknGBbxy7DNRvx44gVZdCikPvisNCJ1B82mWJp0mXfPnZt9rISDQ0Y/tbpPJlAXNZYj9
	 87Nky+foQvJovTd7poDGA0Fn6ANJn0ctS6g0HT/snLO66zz9vlSAiv5A/KDqwLB+ySbfe
	 zRL8JMPUAQQwt6yWIFtXilUzRCTatPMVTj0h0b/sENK3C0qfxqOySeuGMDltP1mInatGC
	 BZhMNq/46Kz08u0RuaoG13NYxuIvh5wSU+7lzFAcvBPJ8EfWuWJBzrZNnYv+nTijutY1j
	 oXM+bjSUuj9g7FJtcGbCFpgJwW5ezX9YQN6BFNFc/mY6dZT9a1wjTg9dbMs4FOLGEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="h+8g/rBa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E9F606A322;
	Fri,  4 Dec 2026 11:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h+8g/rBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FA501F000CE;
	Fri,  4 Dec 2026 11:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383841;
	bh=9e5X8xSvyKFc04MLXCQka5w/ADjxPUlyl2p7huma4dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h+8g/rBaAz90FhbEnDih6ZmbfhZBBPKjQWyOvp3P0z4vVuDpZY7KC5rHPR7yfLXq/
	 K94W5m8MFAxFrZ1z5t8Df+j58w/8Gi2BQ9zrT7ygptIHaoTFlSqus8KwxbPOspYpm7
	 GO9h0iTihDAd2TCyMIgh0VcBSDc2uZ8fTx+4bsNA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?V=C3=ADtor=20Hugo=20Silva?= <vitorhg20080@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 390/555] hwmon: (ads7871) Add error handle from spi_setup()
Date: Fri,  4 Dec 2026 19:07:13 +0900
Message-ID: <20261204100624.571915601@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


