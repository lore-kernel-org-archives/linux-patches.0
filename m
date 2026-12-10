Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917218;
	b=qWxRM4vqg63oYSxnCa5qm4HqkMQn7yonbwkNpQ8+FbP5CALlnF1DYM3JX5Dc1p77Uns/
	 GYu3d+FFt6WUT4+OQtMRGH8FJMUN1qNjV+a4BakcMvS2l2jn4FgEiyzqRjL0vDvYlMp+C
	 /QBtWoQLXPQMFBVt3r6clprK+mtAhlIg5kSpTxr6KQ8y2nGCJn0l/3A8o2HcJUhF8t75l
	 NHkgwFPRElimFPxhH8CZwRYQT1REF0zf+KaR+lzr0QyU/43SDyQF+Hl98/+f2yJ7eb3Zn
	 ZS+aRGiNrcOpVaapXxCfmHP7NqGlNFjmyakzHB8QC9RASzTejqmynkZVZel9w1COP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nLLEuJlgl29TDnpIooYwpuzEvbmflKYVKjWoWvX+Pv0=;
	b=xZPXPYZ4cyiiKHNojZuk06S6l1CxrR5e3CuHU8qQgi0P8f39ejZgQuqnFyc19lfmTA3Z
	 XYRrEy29tJDFCekhKyvJazgsYtharoFspsiXjnB8UJk6JA1d5f6xvgQCE7pp9nJJz6vqI
	 4LdolrZe6Lah3j9o3MUMrZ9L+yfrC2LrgCTCDlyEQ8ISmE/MgIQOSIVgvAVMUB/2fB0ci
	 pXcj8ZIlnA96/Omkx+eHSSTeTxx9EUXOGrte6YW5iYJst0GF8ESzwrn09xNwQvRw4Jk2D
	 VIIB7IyXYwC+JHwyyMwyInBQ7Lo9qNQjFEbOsC4KgRELC+syN4soX64rD4mtP2zPSHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vrhftu3l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0F560A2623;
	Thu, 10 Dec 2026 15:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vrhftu3l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692C41F00A04;
	Thu, 10 Dec 2026 15:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917218;
	bh=nLLEuJlgl29TDnpIooYwpuzEvbmflKYVKjWoWvX+Pv0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vrhftu3lhmKs2RUSY/1/u3l8YGRBs2AdKqcn2/v1uWTThKEsl+ZVcV9u2SO8/Wyk1
	 DTDVWSCYIhkmnphY+rrlg6YfrD/5zmH9xzd/lcB4hP67io770Y2+JPoiMlIEwIdRnP
	 HYyhga3oqVppHKuWuWyTGFM0QwCI2URLFXhpI5hs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 153/443] gpio: loongson: Fix potential use-after-free on unbind
Date: Thu, 10 Dec 2026 14:35:56 +0100
Message-ID: <20261210134024.127000420@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 001879cb06d3a1ace78a2a36f1c8a1024eb39a14 ]

The GPIO chip is allocated with devres but its registration is not
managed. Unbinding the platform driver frees a chip still registered
with the GPIO core.

Use managed registration to remove the chip before freeing it.

Fixes: 70e703e7410c ("gpio: loongson: Create a dynamic platform device")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261126132802.4091101-1-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-loongson.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-loongson.c b/drivers/gpio/gpio-loongson.c
index a42145873cc92..ca6177a35c6a3 100644
--- a/drivers/gpio/gpio-loongson.c
+++ b/drivers/gpio/gpio-loongson.c
@@ -108,7 +108,7 @@ static int loongson_gpio_probe(struct platform_device *pdev)
 	gc->direction_input = loongson_gpio_direction_input;
 	gc->direction_output = loongson_gpio_direction_output;
 
-	return gpiochip_add_data(gc, NULL);
+	return devm_gpiochip_add_data(dev, gc, NULL);
 }
 
 static struct platform_driver loongson_gpio_driver = {
-- 
2.53.0



