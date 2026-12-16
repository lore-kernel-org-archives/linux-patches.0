Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443568;
	b=3Pyr6Gd4gWHMDopr94y4eKmYkWlecUKfp+oH512Im7cUrkgCFtFZxhn8ZMZ7bh5g4Lbn
	 lEiLanKO7Kq857No3ff/U24w1ZoVLRX321Xyt4vvdOCOybu+ES08x04489svqMc7Gnuej
	 213jKhcar/G/pyh2eM8LiO+x+bfxGgq2elkXK/CrMi64vBL5bNsSxQZC4vPGeLfuj9Tep
	 R80YKHGc1/mkBQ8EY7W4H2mpFD2Zp+Y5O5k+D920qgB2Z4DcIgIgmJWuyVOHvFnnoCfT9
	 tw0bwSKsKa+RvEjmpGDff//bqRSzSIi1uG1qiaj6c0yCz/6nnpwhloi7hGyGk+rkjrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tJEzyhvOfljItAygVUyOAjK2DhMyYiDqM09dAnHAHt4=;
	b=ZPR95IwMsvWwBIA/iMEb/7B1b2Mb81ZH05/bMzwaBpvARUMvw48RgnlMlGY7s9xZwmFR
	 EofavGhnA412bHP8+0/Nz6FDNCXtAaqtZtdweiua2Wi/kQBJZZ5bhoUnOiSHYY2mf0fmd
	 npbjJaAKvMEbM+uUqeYe9r7Z2YHKgQAYF8XxIRWuV4CCQErfxFh31DZWy8t7TNMtbxI/T
	 XF9o0He7LnMiBCsg0QGzMZhvjgwMetkKVVaNkLRR/hyFwHdJFG9FsC3uvQUS2qy7QFjph
	 ZPvYeLL9eQaWqwOscDW8TDXRGin8Sg7wyeOXUdXRLpwkzyBmyjq/OmIBmqutx4ihX/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ijjjoShe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8312606A31D;
	Wed, 16 Dec 2026 17:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ijjjoShe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1AEB1F00936;
	Wed, 16 Dec 2026 17:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443568;
	bh=tJEzyhvOfljItAygVUyOAjK2DhMyYiDqM09dAnHAHt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ijjjoShe51MM+cpB3wDc/5CxEuuSAcBcj+pktrHvAnaooSrXtce7rf1u0fdZdyatb
	 dB64Y9YcWgZ4KkyM3fpzE8ykABLOu4u46ybTHxX5Xo8NyKxIof0ZlsL9PdqIdX6eoo
	 sZqKwzI1FWbXHfnzLCTAPHFQuhLHFOktrKgugg20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 405/631] gpio: remove GPIO device from the list unconditionally in error path
Date: Wed, 16 Dec 2026 15:49:41 +0100
Message-ID: <20261216145304.792525168@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>

[ Upstream commit 2526dffc6d65cffa32b88556bd68e4e72e889a55 ]

Since commit 48e1b4d369cf ("gpiolib: remove the GPIO device from the list
when it's unregistered") we remove the GPIO device entry from the global
list (used to order devices by their GPIO ranges) when unregistering the
chip, not when releasing the device. It will not happen when the last
reference is put anymore. This means, we need to remove it in error path
in gpiochip_add_data_with_key() unconditionally, without checking if the
device's .release() callback is set.

Fixes: 48e1b4d369cf ("gpiolib: remove the GPIO device from the list when it's unregistered")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Stable-dep-of: 539b7b053a24 ("gpio: avoid undersized array bitmap in get fastpath")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 45fd05cf24d5d..ac08b3299bbc8 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -974,15 +974,15 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	of_gpiochip_remove(gc);
 err_free_gpiochip_mask:
 	gpiochip_free_valid_mask(gc);
+err_remove_from_list:
+	spin_lock_irqsave(&gpio_lock, flags);
+	list_del(&gdev->list);
+	spin_unlock_irqrestore(&gpio_lock, flags);
 	if (gdev->dev.release) {
 		/* release() has been registered by gpiochip_setup_dev() */
 		gpio_device_put(gdev);
 		goto err_print_message;
 	}
-err_remove_from_list:
-	spin_lock_irqsave(&gpio_lock, flags);
-	list_del(&gdev->list);
-	spin_unlock_irqrestore(&gpio_lock, flags);
 err_free_label:
 	kfree_const(gdev->label);
 err_free_descs:
-- 
2.53.0



