Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869178;
	b=fILH5uHHd9pbp0p0gTec8hjjENleHHZwaQWsax1pR3uJVVxDBrP03Zpauo0SHUjoUVsz
	 zpKilmgj8a373dE6EFXLOv+DksR4oJR4Yya5mGDaPW9QhiijzGsvj4+XUfrD470XSxce8
	 zpF1EAGGp9cADCMwoc3RLOkIUPGxwYXzQbdRDGU/+uh5VBoX2nqkYItJLHoUy7NstmiBU
	 AnLZO5grfvDJQ75wp6y4eHfOK5v1HCaeMBQjyZUvRlKZDS/z8jL3xndbbHcjv/LhN2xmw
	 hatB8qBzhvPpakiBzqI+eDctUjd1J/MWRq8tf95mSmHG7mmzpETJO2e5i/W4EOcQmoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tuezH75X00ZyvNFbSu/Yha+LWHf+X+JnbddalkQ2jOI=;
	b=UOuh/uqvRrY0LPKnNwLex2MOqHljEeBXhUKD/Cjq2BCbTTrgOKyS6W6B21MU71Vg9IVH
	 xHxXggX04UUMvObjgVxLTNk/60JQBPcrnk/r7zIR5lui0KHY8UsKirwAWIEullyMYDSPw
	 H0WnBk1Pa2yoI3i5mfBGk5SMUhkrftj/TVO8UsI9YTSK3vzng67jB0OSUU1MZtCTE89pw
	 ogFNCuRP1pc853Q0HRCeBixp0S5UDTY1g7E7ds2jURANbP1zczK3EhwVX1uD9ufsWTk7d
	 NTHx+Q+dh3G1BWrQ2zhZNRj+psG9qxdFWtU02mJyWeALBGo+d9a5ze90+J5CRAxJaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UzG3gJgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8971606A31A;
	Mon, 21 Dec 2026 16:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UzG3gJgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274671F000D9;
	Mon, 21 Dec 2026 16:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869178;
	bh=tuezH75X00ZyvNFbSu/Yha+LWHf+X+JnbddalkQ2jOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UzG3gJgH5RFeWUXVZ/m2eG6Ezi72Xl9ioQTqN+sNgYqJ3i7fdrIlHKePGeSuGxduj
	 zNYEPsvvLQMp+9+0ou5CiP7W5v/ucqS196z/G6gu7X0Bt+2qHLXlZpNitxFQQ1NZpy
	 myV88JDfCNj5/u/cEupPgfFzOnT8whQHzYQLMXJA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 293/359] gpio: bound the gpiochip ID allocation
Date: Mon, 21 Dec 2026 16:53:13 +0100
Message-ID: <20261221155112.849555902@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

[ Upstream commit 501d22d00db7762e8c80878100724622a0003d61 ]

gpiochip_add_data() allocates gdev->id with ida_alloc(), but that ID is
used as the minor of the GPIO character device and alloc_chrdev_region()
only reserves GPIO_DEV_MAX (256) minors.  There is no upper bound on the
IDA allocation, so the 257th concurrently registered chip receives a
dev_t outside the reserved range.  Another driver can then register the
same major/minor, and the resulting device node points at the wrong
chardev.

Allocate the ID with ida_alloc_max() so registration fails cleanly with
-ENOSPC once all 256 chardev minors are in use.

Fixes: 3c702e9987e2 ("gpio: add a userspace chardev ABI for GPIOs")
Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Link: https://patch.msgid.link/20261207150115.83858-1-chunyuzhiqiang@yinhe.ht
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 4159183e113b0..2013d508e17ba 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1229,7 +1229,7 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	gc->gpiodev = gdev;
 	gpiochip_set_data(gc, data);
 
-	ret = ida_alloc(&gpio_ida, GFP_KERNEL);
+	ret = ida_alloc_max(&gpio_ida, GPIO_DEV_MAX - 1, GFP_KERNEL);
 	if (ret < 0)
 		goto err_free_gdev;
 	gdev->id = ret;
-- 
2.53.0



