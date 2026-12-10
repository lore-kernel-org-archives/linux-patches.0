Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910851;
	b=fODbKtcyVzmKmgZff+DGAgjemEN0txAaGJJjej5Ukayc4lMNbUnZZCJ/XiZznlRM3aZd
	 XDZtnZPBUolcI8Fhmk1LUEcKWxYNpgqo58/k+QlKnSub4pSPVFq7OqHoJ0SYrCd/R+/Lj
	 rs+BeRwKanUC0T8z+FJG+7EYAnZb9rgWkfxDwRdhCl5S2MEFC6xrgD+rV6ZPW9MeHTp5t
	 /BP3H/FzTRTQv2BqhZ+zcYVGgCX+mFvBeYmuS/LC/SIuGpVNlI7vMrBsOmMPNJ+GfotDl
	 ILalhy2jV0DmiuhE9EoqJR8pRnIDQYB6GyzkDEcwoh/4fu/wTq6CHObCukOEdbDhzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2QjyLccrSjec65acUG25jZYf8kqG2BcUNUBL8bQapjU=;
	b=yeSKG/dGBEIZvXWYmiXTUHLY7d4P4gFc9ySTimLFE0M8+Rq30Wgg133yfZJNy38g8M0t
	 J30eigbtgz5tcXL/UyTeEe7tK+hrAgVlZ/jKVDaJPPZSoUHWpLuDvTCa+77z9ug0umsC5
	 d7vTUZiBLa9WQuryt5ElM03jh2PdYHn1NAE/XYm9gzecF8/5YfjXeoGPgsrhDXqiH+4EZ
	 t++iQnZvGB2vepS4vaiuS5WK6EC+PG3K1rrsaWvhasuKBr6PiIOlDWpckS13GOmnNaoHy
	 YCNsM8HmSRuYxoanDHZZ6JCuUZFukffRuADFDF4Z1GzBXFgZXg8cOggGDNLz3S+z/EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BcUuwp9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EED0606A325;
	Thu, 10 Dec 2026 13:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BcUuwp9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742F81F00936;
	Thu, 10 Dec 2026 13:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910851;
	bh=2QjyLccrSjec65acUG25jZYf8kqG2BcUNUBL8bQapjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BcUuwp9l8lYunz3rcgGbYE0Msil/friCS2Q62iIqycw8+gZDBzddQAV0xnCIoJw4Q
	 inO9TfU/R64NQClRAbhpJUoJHa1qiTL4cQn224EKD2g0pCCSVkJtJjSNlfbfM0EnIh
	 fBbI70tNVAEwwTbBBoPT1N9FKm0ssJz3JIdgN6bM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 259/509] gpio: loongson: Fix potential use-after-free on unbind
Date: Thu, 10 Dec 2026 14:36:46 +0100
Message-ID: <20261210134030.236695596@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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



