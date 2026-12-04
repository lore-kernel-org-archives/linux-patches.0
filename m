Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386620;
	b=c2LZmeNS+QfTFi9bgJKQYr2n3WqcjG5/7/3edmkteqTdQWGOu3Fx+x7nd7IrxDnohPeJ
	 dVx86PCwffGKg81ORR5pxO8r9ZucP9h0b/OJTJge9EhB3idoi+AX8pjdoahKfFMkfLAH4
	 iwFRRBg1SrhA+7+Ltfei0ozo+brpjFKIqQPaUSisP+EW4bXdE0DgsN98eZ04CkgFHGYtC
	 4T+twvrJEjN3QmqnSDFeIq08DlRzQCxCZ2yhSWXzEC/Nmof3TOgYyHG9BVyt0s2e+6a4v
	 x0sJ0pHlqzBQf3yXYp9vYEwzSl+iznCg+O7mWCKo+AUpkFH008XsG3YGDGv/k54xsTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qfhxTi7P39EQat7bWBeadEQLP8WN64nUHlzaCxyUYxs=;
	b=2woTKpuuwwqUoHiIb71UNrQZPnsUCYokYlUhTWtOt4ZVNAx94bHloccspcWq6E4jqVxu
	 cj79kbSAqzBz8qf6tuV7NMkNWxwzEzv37RAv3oOlRAggXMf9BaD1mQZTf6hjbjKE1lR2z
	 ElTPv8CJPJO9SwOLkJDeAwc5hnqCjHNnCwdYDpU5353GmlTNcSU4lGqYj9dgT1uLtWUzf
	 z9+yHFuZnqaWVnEe0qWeAD9yZbo8e0MbFVYNvKx/gJaVim0UKa5wuW2vErg1QRGbInznq
	 U/f/hmJ3evjii1ybJvmxsMzjmm9YdLKa7psVHjUG6VWiZUNbdeYJeSa9QnM3IuwUcCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JkgbX4ke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894E6606A32C;
	Fri,  4 Dec 2026 12:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JkgbX4ke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1E801F000C2;
	Fri,  4 Dec 2026 12:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386620;
	bh=qfhxTi7P39EQat7bWBeadEQLP8WN64nUHlzaCxyUYxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JkgbX4keVbJsiQP3LK9AdkPU7qk3ESmyQoBpWwxRAyGfw8Dndc/KDtK+7MT+hloGg
	 KnfMSo5LsTt+j0QmgFctRxyz2gT7UHqX8dg19PY4ybIu9CjANTktme1L0WWCDIeVD3
	 zlTuKIZi7rUN9t8NQNONcLlqLB181gDQMqvaRY+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?V=C3=ADtor=20Hugo=20Silva?= <vitorhg20080@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 1042/1167] hwmon: (ads7871) Add error handle from spi_setup()
Date: Fri,  4 Dec 2026 19:07:49 +0900
Message-ID: <20261204100729.343855738@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


