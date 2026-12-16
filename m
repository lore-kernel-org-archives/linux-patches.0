Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443605;
	b=y+9Y0al+Zau1VUTrM+7XnW/hEb2btpdRiZ0wB42s3sK60S9xzymVCDg50IWkzmeI5bYo
	 mnB5r8nTSLKLi02ElZkwvetFEsCYWHrFj1y+vhrWQFuNS2L9WjjSMdNiggF0L13sDZKhF
	 9UKfDyNpEJqVWqxDozEAzqgCMak9TUMZSWoCSwbBoRhpKj86uUgVrCVeOZF2qLFSko5EG
	 cTjia+fFWQyClgLECur1ePOSte0KTQ5bjr+qMMklRzuZRX+x1aqIVwprNaLuKVpGpFp/h
	 qQidgQFLBqkBJgLWClo0o37aqz7Wfd2MJ9xeRzxrVMaQBfCnddZzfvAEdUZ1n9Lu72g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QrboHw03Go721xs+X9o7ae9VyEhmz52mXLrEeEz2nmc=;
	b=u4uJZgIdlVU0BYdONBMggrYzazNA78eNf5ntkdzTuA0VW4ynuGHLabH4UYuiss3suKh1
	 ExQVvhT4z8lDqCiRqi5PJY91CqYTiqwUDqMIW9MP+PP7VLe/8u9N3XYXehgiyBhnvlzRE
	 +25pjoEOG76sAWrDop+cOL3Kl9D2mmJLWFZMSElD7pozNZalZLVfLkFLk8glNTAYbLzjS
	 seGlMpouR/3ccuHmDWhURzd6qzZuHHbSzY2GLkrobA7M6t3aUhhHsjOxWCX87tD2ZMFay
	 tsLBnNt0pNJcE5tqD4UELXHTZbndiVDB9nJFc5OIpR6Mb3q3LHqHxoBL5wkD8GTefrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o2Ws6GwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D09606A31D;
	Wed, 16 Dec 2026 17:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o2Ws6GwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC341F01562;
	Wed, 16 Dec 2026 17:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443604;
	bh=QrboHw03Go721xs+X9o7ae9VyEhmz52mXLrEeEz2nmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o2Ws6GwFHICDei+dOrJURX1VbKKOPmWY0CHVBCY2ODSthoMjqZ3ezNf33gXUaRxMO
	 AnTMa69nf7/TywABpCq44uxMTOgqglLhczyCc1uljPW2ljdJ/viWSILc8DdmJCkL7q
	 cmaGMSyyGgq7oZxt2vgo0Cb0pynrjZSPGUtkc9JI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Linus Walleij <linus.walleij@linaro.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 407/631] gpio: add SRCU infrastructure to struct gpio_device
Date: Wed, 16 Dec 2026 15:49:43 +0100
Message-ID: <20261216145304.845602895@linuxfoundation.org>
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

[ Upstream commit 47d8b4c1d868148c8fb51b785a89e58ca2d02c4d ]

Add the SRCU struct to GPIO device. It will be used to serialize access
to the GPIO chip pointer. Initialize and clean it up where applicable.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Linus Walleij <linus.walleij@linaro.org>
Acked-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Stable-dep-of: 539b7b053a24 ("gpio: avoid undersized array bitmap in get fastpath")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 13 ++++++++++---
 drivers/gpio/gpiolib.h |  2 ++
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 6d85ea11864f2..9fec926b4f290 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -629,6 +629,7 @@ static void gpiodev_release(struct device *dev)
 	ida_free(&gpio_ida, gdev->id);
 	kfree_const(gdev->label);
 	kfree(gdev->descs);
+	cleanup_srcu_struct(&gdev->srcu);
 	kfree(gdev);
 }
 
@@ -895,6 +896,10 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	BLOCKING_INIT_NOTIFIER_HEAD(&gdev->device_notifier);
 	init_rwsem(&gdev->sem);
 
+	ret = init_srcu_struct(&gdev->srcu);
+	if (ret)
+		goto err_remove_from_list;
+
 #ifdef CONFIG_PINCTRL
 	INIT_LIST_HEAD(&gdev->pin_ranges);
 #endif
@@ -902,15 +907,15 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	if (gc->names) {
 		ret = gpiochip_set_desc_names(gc);
 		if (ret)
-			goto err_remove_from_list;
+			goto err_cleanup_gdev_srcu;
 	}
 	ret = gpiochip_set_names(gc);
 	if (ret)
-		goto err_remove_from_list;
+		goto err_cleanup_gdev_srcu;
 
 	ret = gpiochip_init_valid_mask(gc);
 	if (ret)
-		goto err_remove_from_list;
+		goto err_cleanup_gdev_srcu;
 
 	ret = of_gpiochip_add(gc);
 	if (ret)
@@ -975,6 +980,8 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	of_gpiochip_remove(gc);
 err_free_gpiochip_mask:
 	gpiochip_free_valid_mask(gc);
+err_cleanup_gdev_srcu:
+	cleanup_srcu_struct(&gdev->srcu);
 err_remove_from_list:
 	spin_lock_irqsave(&gpio_lock, flags);
 	list_del(&gdev->list);
diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index 0670ab3a707e3..7b2e91376dc6e 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -48,6 +48,7 @@
  * @sem: protects the structure from a NULL-pointer dereference of @chip by
  *       user-space operations when the device gets unregistered during
  *       a hot-unplug event
+ * @srcu: protects the pointer to the underlying GPIO chip
  * @pin_ranges: range of pins served by the GPIO driver
  *
  * This state container holds most of the runtime variable data
@@ -72,6 +73,7 @@ struct gpio_device {
 	struct blocking_notifier_head line_state_notifier;
 	struct blocking_notifier_head device_notifier;
 	struct rw_semaphore	sem;
+	struct srcu_struct	srcu;
 
 #ifdef CONFIG_PINCTRL
 	/*
-- 
2.53.0



