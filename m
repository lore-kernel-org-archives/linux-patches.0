Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915900;
	b=sTKchry8j93pLQldS/lvaQ6U3Q55QJ4O/wfPfRgsnl9RPKYU3CYwjcI61UMsm/ClmQlE
	 wfUVagp3Xwv8bV+sFPqZwi8YQwbL3SVsS002YWNSK43hrNCbFyV/FLz10a90wnU8ztvKg
	 zvj+0R9TPMgd60HIoXC6LLrp4BJQfd9KAZt4S7xgsdbJPtEdEpeV5GnEGm8+CRzmDqPdV
	 4pzcdcknBl/ffWHTptMNFjv0SWm1y5k16mU/zhUO1+WrU55hFdESuFRc2n2OYLQ62gcBE
	 NzFXJQZlRRUKcur9qviSAYk2fq3b5j7Mc0aHNWEBGlRNImd5lI1lAHyo9nrknTPKFjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H1IO1wDMcb4gxpRJPKjtewrWAxag/Q1Oj8/ic/SKOfE=;
	b=tQ9Toajvc30p28EEnsLWEyeG9jI1neyod8gLs25aiN2MuSs6ZTMquMxxjAzt/1LlKQbQ
	 Qm/DTkAOL4rwhQdrhzxGcogwTPyDQEM7eB0liozkbMBVKv7zQK97XKDNaW0bWX9sCdfzE
	 6ALLC8BBKlZZUu+fq+RK4/MjthumJYFOWU1z8pu/f+HinyKc6pIzWoJu3eruQmALaDs6M
	 uOIwkowwkNF6FcSTLj+/50ZKsf22ieRiqjVT3INAjDP1/9Jk93a7uZSD2WtZ61Prcimrz
	 6v8g1bBYq5fI6MTUsMj2wD34UVvDb8TgY39KWrxdpzWNMuJ66pnWFvb9dDvLus3PyGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZEUjbV55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0AF606A325;
	Thu, 10 Dec 2026 15:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZEUjbV55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32B01F0092B;
	Thu, 10 Dec 2026 15:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915900;
	bh=H1IO1wDMcb4gxpRJPKjtewrWAxag/Q1Oj8/ic/SKOfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZEUjbV553dCpvAMQJbOe3KZ+rp5/TP4J89qoX9FmshUtHDj4rZJeAXk1DcE8xOzzE
	 e5clbowRmHRnrJydvvh2ng4mcGTtFQBTpLZUG0YIyvHgJZTbkrCxU034Ox3P1rqedb
	 w8k0jR+UlvIQU91NFxS6bcSGF3ZPU+7X6HMJC8xM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 194/502] gpio: xlp: Unregister the GPIO chip on unbind
Date: Thu, 10 Dec 2026 14:35:42 +0100
Message-ID: <20261210134028.353866001@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 00d1323b10c6d34d7b47fd9a9da8026c6f43214c ]

The XLP driver registers its GPIO chip without removing it on unbind.
The GPIO chip and its IRQ parent array are both managed allocations.

Use managed GPIO registration so the chip is removed before its
backing storage is freed.

Fixes: ff7188000679 ("gpio: xlp: GPIO controller for Netlogic XLP SoCs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261128110229.875394-3-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-xlp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-xlp.c b/drivers/gpio/gpio-xlp.c
index b4b52213bcd95..a0a4db850dcbd 100644
--- a/drivers/gpio/gpio-xlp.c
+++ b/drivers/gpio/gpio-xlp.c
@@ -295,7 +295,7 @@ static int xlp_gpio_probe(struct platform_device *pdev)
 	girq->default_type = IRQ_TYPE_NONE;
 	girq->handler = handle_level_irq;
 
-	err = gpiochip_add_data(gc, priv);
+	err = devm_gpiochip_add_data(&pdev->dev, gc, priv);
 	if (err < 0)
 		return err;
 
-- 
2.53.0



