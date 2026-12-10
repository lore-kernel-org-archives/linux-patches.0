Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914374;
	b=2bxNkYDvEAbQsZdozZbO81dXb8kQuqqjARS6IVnyaNGjl1i2Blw2+ip2Amhcf6EydyYM
	 UIwzwb6ajddtcWvSTJ1csxNv+BSF9cNSRApPm60zl3yKAgIIxxzhaCpLSbNG9Yvo1y94O
	 tEUzjWAHiXLxf2BsTM+/TY3OWQrFMM5FmQgL/xZmUqMWGufQdvpZ7xOjmKLgH9WS0kn9m
	 Ni/UGZQ0C6arvVKNsr0DYRwNCNp1YQhYz7CwyP9cbeTjEBK3qw+X6zCVnz72V0duyjcCE
	 bZcQ5da3O69ZXbzxeAByIIwLHbvmOyjHBAqBOZRHXiN3XUvOjsESqIzWsCsig1LuuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YR7Gs0mjjui33+sVgwPM4NBXnyO30BbYesJRdVr/4jk=;
	b=oPbCE6e6MpfrPiWldYTOlGPF5KdT8bN/7eRvddHxthG/mUHqedLyaMQzQeDZcFh+ANQX
	 z/mwk6PQUGW4XGpShw6DtZEfUf+cvilL9IJN73E+DmF2O33qK4ZITBWJ1v86XaLacpT1o
	 RCAL+6yNuWD/dmg3d2r7AviZYc5ahmNhduUQbdGFNTiRg0LU8WFhV96yqPiAAFSIeu73y
	 1RUf5zqUCbK8H3LAgylMFSRA2EZKwdIIZ1T8T8UoXwIb7TeERaxKzHeXHglaT0b1Fs13X
	 SD2308t9q0a/SgsqRiXc+0ssceTbm/AKlbXDgICSS4mREzVPgBx+2Hv6rDlzKBf4AXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HZk5LKjf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F3D606A31A;
	Thu, 10 Dec 2026 14:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HZk5LKjf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663291F0092B;
	Thu, 10 Dec 2026 14:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914373;
	bh=YR7Gs0mjjui33+sVgwPM4NBXnyO30BbYesJRdVr/4jk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HZk5LKjfQK1Duf3U0ACQjomw0WSkIEhIPtNGzXVFNtc3O2fJ5l2i1lM0UM6weLGqD
	 z/p6mZziMYjCf55aIU3NJhj1oOV3kgU9A8r7ZaKJC6YXjDnEPqWjJA9r8UomZw3NAv
	 Dlp0EqqLH2m2UreqXVFkEd07o7iulUFIhY0I2BGs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 245/592] gpio: sifive: Unregister the GPIO chip on unbind
Date: Thu, 10 Dec 2026 14:35:16 +0100
Message-ID: <20261210134038.697822819@linuxfoundation.org>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 842e752b40bfd8c5becab4edef14e87194abc88b ]

The SiFive driver registers a GPIO chip embedded in managed storage.
The chip remains registered when the driver unbinds and that storage
is released.

Use devm_gpiochip_add_data() to unregister the chip on unbind.

Fixes: 96868dce644d ("gpio/sifive: Add GPIO driver for SiFive SoCs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261128110229.875394-2-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-sifive.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-sifive.c b/drivers/gpio/gpio-sifive.c
index 7db09c2f4238f..14ae42fc74332 100644
--- a/drivers/gpio/gpio-sifive.c
+++ b/drivers/gpio/gpio-sifive.c
@@ -253,7 +253,7 @@ static int sifive_gpio_probe(struct platform_device *pdev)
 	girq->handler = handle_bad_irq;
 	girq->default_type = IRQ_TYPE_NONE;
 
-	return gpiochip_add_data(&chip->gen_gc.gc, chip);
+	return devm_gpiochip_add_data(dev, &chip->gen_gc.gc, chip);
 }
 
 static const struct of_device_id sifive_gpio_match[] = {
-- 
2.53.0



