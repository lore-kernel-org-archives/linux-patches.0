Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389303;
	b=DDeiVsTToFoXtV5+kYxBNV2C/+MtW0q8BOsAm7F0jiz/5NiVcVDbvFnOjeNm7gBxj74b
	 YnCR+uoj+ETd+8RfkaYDdWkZLCA9CIJZBKrG02rmQYPyfD1wDIjH8K0OBrbmIHbps99QB
	 wfyrpS6CSflLbLX0cdRlANkKyBLFg3czDogbAvRr2+PPM0bYG2/qAtxrLX+0d7Ro/qeAT
	 EWEZc/NyvsfNcaAxcnZ5id4xqqcnYvqd0RYipmIbPL6xIqEJaVFFZ7JWASwrQqebf8WP4
	 VgG+3qOpg5/ySxL2wS9vlY6KjafcbRwEM7yiUYbWWozxdHW7RFXDfntqmDvz0Kt2FKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=idaw/1jWq8xcAPERSAmbpqqx7MR7H4q9Ee66Q/omY38=;
	b=zDtch8Jrb/gb+R6OlHUjbUkZSZnP4D9iChWaUU0CX/8kUwGCJrLbBByfJUpGMVNhHpjg
	 x3BuZhCs+MxXt3HJrsBBXmK7B2Z7rGVeqIFXEH8jhmvOKlV5XLMusBxmsMJbEwNztH1V6
	 ibnvq0HY9LcnCZo1RgrVIwBF1LudG6CgBRNp9ThcF3iZor9FKCIlxOWq76ASUWCrmG3KO
	 CRPBgtkJlh7toWHhEb8E6sB+lCd9WgDlpviz0MwUTQw+z2fUi5ci9F1HNpOFiTBFBcG7q
	 g81BUwUTFva/IcIr42s43zaDSoC4YXpSIelVqlXUVGjEgIjObUZP0KOulNkWQTU9fEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m16om7as;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A66606A32D;
	Fri,  4 Dec 2026 13:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m16om7as
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739861F00897;
	Fri,  4 Dec 2026 13:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389302;
	bh=idaw/1jWq8xcAPERSAmbpqqx7MR7H4q9Ee66Q/omY38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m16om7askMb+ru0ybsN/0gQDYLInUUELZy6QjqPHoumf8CnWuUEyciRonkxIhJXj0
	 0ShjSwBD/ew8T8KaPMII17/NA3pZksG9fBJTcFqx4S3n9lV+LIhNjbQghoGcCljjkZ
	 qDXgg0Egf4CA68tlIlr1Q1bFyIe2vhL1G1nYDgEY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?V=C3=ADtor=20Hugo=20Silva?= <vitorhg20080@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 0942/1059] hwmon: (ads7871) Add error handle from spi_setup()
Date: Fri,  4 Dec 2026 19:07:53 +0900
Message-ID: <20261204100708.425393865@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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


