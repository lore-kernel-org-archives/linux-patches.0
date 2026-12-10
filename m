Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912212;
	b=Tx4nOdgmpQ+nwkYzRvsjzv9Ir6cxfeniwu+0oETo2FdylN5v7SpeHZEv+CkBOiQTrg7B
	 xev3viUfvVgw83Gd+ahc4nX+voxGPt3Jdkl1fIz9g2rhjje4m7z9KGo17DyvmKXtNGWYN
	 Vf5By4j36MgA3F5UsYVDMTs/Pq8AS4VMp5hFrWdomE2D8JvgedhzQxGGMXCZSTbVacOBK
	 we3BtMEcj4vBG9OMJcweXgZGv1MyfCHFG6rgtu/E6LB4os26lvhT/TA6cpI2C6fMTtEkd
	 ZQxvMW1Ou6keqQsVEr5/feAkaCBym6+mz38R5SxBQjrivDdPhaaGakU2BlPKJzvJmHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ucwUPZaTHzxAhUQCWISyCfIHIIfSJqNtODhf2jUvNpQ=;
	b=s7Nigf+uEZXjgGdHzeZnXyzB9yuAtHLO1dO9l73NXmjFttqCOca/IpZcpe2N7YY85/cI
	 SPhmdJf6WIu72qkRIk5Gs8Mao5tx7Evsp4f4ff5d6Q54sLqySv7UDU3qV9gkvcCR6Lg+s
	 RPPoxeJo0LLPf+qYnFCxnGvO88uuIBWAbsW4++ADpZ+Bmh+is3dNe5a9srIZ/8HIeAisa
	 IIMCdkxJo+xoWKhQrXSXT0BKBN/1se74iZHm5Ls4d/0fj7bNO6Aql4DnsZgB8K+KmL8M0
	 nXa0wuZ8Az5ggWdL/HxdQ0pmhNn3vFc9wlzuG4t9fW+vxK8lQFf66bSibVcBDqCC8eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vG9AhLdn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C36606A31D;
	Thu, 10 Dec 2026 14:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vG9AhLdn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52EA11F00936;
	Thu, 10 Dec 2026 14:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912211;
	bh=ucwUPZaTHzxAhUQCWISyCfIHIIfSJqNtODhf2jUvNpQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vG9AhLdng54cGTsRmD0vZILWo53LUgTFfdRoP8fyZ1NFJrMA+WZ/RbOzQZLWo1a5d
	 Cv8ZVvGF2NDApzDXzHoVL0uVGxbH+0ZgMUHCfXK0KprZRIQcjYWRL9rCCggiEOe+o3
	 ldKxqt2H+knOTcDOPBibqMfm7ibIx20fr9NPryS8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 235/588] gpio: loongson: Fix potential use-after-free on unbind
Date: Thu, 10 Dec 2026 14:35:07 +0100
Message-ID: <20261210134038.128387168@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index f3e0559f969d5..ecffd82a9dff9 100644
--- a/drivers/gpio/gpio-loongson.c
+++ b/drivers/gpio/gpio-loongson.c
@@ -110,7 +110,7 @@ static int loongson_gpio_probe(struct platform_device *pdev)
 	gc->direction_input = loongson_gpio_direction_input;
 	gc->direction_output = loongson_gpio_direction_output;
 
-	return gpiochip_add_data(gc, NULL);
+	return devm_gpiochip_add_data(dev, gc, NULL);
 }
 
 static struct platform_driver loongson_gpio_driver = {
-- 
2.53.0



