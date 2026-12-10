Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914365;
	b=mjQmuhz+vHUFO8dr5xiqvWkxNf9AeD/HfrR2hoPfYBX1nN23kj8N4fe6QEGszEARcSUx
	 Xy0uhCedP2xWRTs8QbWc+eo4SkOmnZMDz+rQZ+DxubdYRVGPRX3GiXL6GDGVdrDHEiEb5
	 ZZd+feK9C36ILK9KhBIETI5MNAddlOALJfzIy/HXdtUhmTFMuvUl70zWF03RP1lubr//p
	 4cx+DPSC3niAnTvK8J5vJvyOyBbr1Bod6hm5aWQTXowsq0Aa7YW83wlBuEEbPFigAl2qb
	 zrwducUfQcEDfn2TDD5mDm3h7hdLaRANwipLKCj5HlvfRrly+0yIXKdhWbiEIV4po6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bIY/IdAaphMEApI+KVBYoTHECOk4GKjqhGh+DEkf/Oo=;
	b=VjiSxo/cmcGutZfIvNXLM4oCXbxG/cuKWDv9TBPQcheOc8Y4akH58PxL1d53WweW2rMF
	 1jV4g7un/nGrI5bzWFZ+3Q1LzZWcJS6qIhFH1Gd6qNtjGs0CARn++6Z80aIDXkc7Guaui
	 HsqmhIdhBkAQ0yLw2rjG7XKtyRoQvT4xRW6zQDYmZnMpy69xv/qUM/bKsDvMeKKQb1zNC
	 Qk0XGJPchDbLVSR1GL6rWnK2alKc7TUiFBSJ8lXESAv43j3o1BIXvlkNqI1HQGAY1hhNv
	 Zs7LYut8tOlXd7jl7ssB/rthodSzViSvL+KGv74V5chYHDsPWwcoUFXtqWD6J0zkxxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pj/837OU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C2A606A31A;
	Thu, 10 Dec 2026 14:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pj/837OU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041841F0092B;
	Thu, 10 Dec 2026 14:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914365;
	bh=bIY/IdAaphMEApI+KVBYoTHECOk4GKjqhGh+DEkf/Oo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pj/837OU4svjSoP9LVyGt2fpJL+OuaHJPB0NSEeZp7q9pfEZq+PQl75B9HD0iolb3
	 P0ABSwSMxOoj5+8nZFVlhYuHdwyaKGSe9FZwPP9YzCdM7IZAMaEBVSoGvMzm2hQdJz
	 FLzVSv9C5u+6hfDvAbSZ72d/1QXDfbxNsdbg8Gc0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 242/592] gpio: loongson: Fix potential use-after-free on unbind
Date: Thu, 10 Dec 2026 14:35:13 +0100
Message-ID: <20261210134038.622734241@linuxfoundation.org>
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



