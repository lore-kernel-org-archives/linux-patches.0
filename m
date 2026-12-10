Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914839;
	b=oCPSQ/K8dqYO5p6dOBawsU8MrXy1X8gMvGgwObh1SHYoT7A6Q/ezxBnSPpRBJd9Oagpk
	 niLYD1fdMUk6aNOJ/yGQqrw/yWHITDEvKr24h8haqao6w1D7XHNGmWIhpCy/URmrH9kYd
	 FDzbsG8jPC0Xr5yuotZrkQtZFI9W2VXeSpwIF6V1lHdJuO2+8JgoX1Rk2+3bZt+LxXUP6
	 PuQk+2zhckz+DGkghBZUXERIRMJ12c3UqcO+xnwpNvMVgAuyIwnc9BsvRxfcwRBnnXdvk
	 3LnV/iWtxGHwl86p/ZoxJoWFGN2TJqGLTyctF7Q4575Q4+S7TAUoNapSzwGnXpSvQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+bCMeyv9syMk/U17iH4plN/28N20nm+iO2XSpsZ0HgA=;
	b=wObipSQLPiilvBTzoELVAhb7IUQ+bKWLI5e0eNjOqEaOeP1oVoivMGt4TOoHVr+/6KCw
	 8I6xE1N7PFBWrrXYPZ4Ck6AU9oz3gEWmGVHibKjcpedQ761MA1cJRLqyCOiLne/Kl+nTZ
	 xxVSwGtzdNHbyTy1Q1coPhxeMy2O0BtVTwtT89CDPh4GqwsYBTOST+5qR8H3zPdAqCnJ3
	 +tfJdWhNdnGV49T75Uv25fuFXVukulSXhptcdw2DFjVUYxss7FygalKHDUgxQhOFLd+dg
	 IwIX7SF1vsmHhTJpytKpp2Lk1OnIQoP3Yszm2C7AGPMSvIziOlH8H5FwlXz9QlFcn8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VnANVXnZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37B760A2639;
	Thu, 10 Dec 2026 15:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VnANVXnZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03EC21F0092B;
	Thu, 10 Dec 2026 15:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914839;
	bh=+bCMeyv9syMk/U17iH4plN/28N20nm+iO2XSpsZ0HgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VnANVXnZHpI2QI2/FOosQDmc7xZLmDILV9wyYHfX3RkT+YiBixTezXSZq7bRsL0PD
	 /Ed5W9kMZxypcuofFGm+ayjMU30sHw6SBS375xz24VsaaeuIJy8U3O+KOrZP/yrvWY
	 DGcIOirYwv9XamxT3BouUNRVSmzCT/B8Hsysn5Xg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 410/592] gpiolib: synchronize updates of descriptor labels
Date: Thu, 10 Dec 2026 14:38:01 +0100
Message-ID: <20261210134042.682814688@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 82028344caeed2ea3536708906adee02e472633d ]

desc_set_label() swaps desc->label with rcu_replace_pointer() but
without any synchronization of concurrent updates. The swap is a plain
read + write: two threads can observe the same old label and then call
call_scru() on the same SRCU head corrupting the state of the chain.

Add a spinlock to struct gpio_device - we're using a single spinlock for
all descriptors as using a per-descriptor lock would unnecessarily bloat
the size of the desc array with very little chance and no consequences of
contention - and use it to serialize the pointer update.

Cc: stable@vger.kernel.org
Fixes: 1f2bcb8c8ccd ("gpio: protect the descriptor label with SRCU")
Closes: https://sashiko.dev/#/bug/linux-2f7ac8b6-5034-4ff1-9afa-5700ff44e3e9
Link: https://patch.msgid.link/20261105-gpiolib-set-desc-label-corruption-v1-1-fa84726ceac0@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 11 ++++++++---
 drivers/gpio/gpiolib.h |  2 ++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 1f154968a1de2..00c3a4debb4cb 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -141,9 +141,12 @@ static int desc_set_label(struct gpio_desc *desc, const char *label)
 		strcpy(new->str, label);
 	}
 
-	old = rcu_replace_pointer(desc->label, new, 1);
-	if (old)
-		call_srcu(&desc->gdev->desc_srcu, &old->rh, desc_free_label);
+	scoped_guard(spinlock, &desc->gdev->desc_lock) {
+		old = rcu_replace_pointer(desc->label, new,
+					  lockdep_is_held(&desc->gdev->desc_lock));
+		if (old)
+			call_srcu(&desc->gdev->desc_srcu, &old->rh, desc_free_label);
+	}
 
 	return 0;
 }
@@ -970,6 +973,8 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 		goto err_free_ida;
 	rcu_assign_pointer(gdev->chip, gc);
 
+	spin_lock_init(&gdev->desc_lock);
+
 	ret = init_srcu_struct(&gdev->desc_srcu);
 	if (ret)
 		goto err_cleanup_gdev_srcu;
diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index 87ce3753500e4..883d51981bdc5 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -32,6 +32,7 @@
  * data for this device
  * @descs: array of ngpio descriptors.
  * @desc_srcu: ensures consistent state of GPIO descriptors exposed to users
+ * @desc_lock: synchronizes the updates to descriptor labels
  * @ngpio: the number of GPIO lines on this GPIO device, equal to the size
  * of the @descs array.
  * @can_sleep: indicate whether the GPIO chip driver's callbacks can sleep
@@ -63,6 +64,7 @@ struct gpio_device {
 	struct gpio_chip __rcu	*chip;
 	struct gpio_desc	*descs;
 	struct srcu_struct	desc_srcu;
+	spinlock_t		desc_lock;
 	unsigned int		base;
 	u16			ngpio;
 	bool			can_sleep;
-- 
2.53.0



