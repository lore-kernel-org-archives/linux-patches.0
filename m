Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438868;
	b=KCNJ0LAsx+EraDiyhI/mQN5AFdlDJP1OsFsfYx2qn7RLz8a33UmAZSnqQTfkV3r63WkB
	 f31XbxiszxOxwc7fFkLmhNDGrnHi8+phHxciXQFdRApU8hTvmoLPt2t/wazSUUnDQHjnT
	 onp6Tq6xPT/KikhQBQ/7NOvRNdCtS12yg/xL+o7E6l+2fTaOJCV+7D4JvlyQXKqhONmy0
	 o4RhTq58wHXNBygJHL8hpoZ0mEAP9iYbnmGAdcVtUIQca2XvSrUKL7OGYiCj0sfNNx2bz
	 0k+VkNjv8LQqBJk8eck6NlQ2ai87xNZj3TwQmPiiD0GTJ7QQNu6se80mXIh7HyMv4hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QKR2+VDDN2WZZUk8njBtrcsNfdhffw7SPiiwfGWQKi4=;
	b=V9/x/ZfdD4eGfmebxVS3zoiULh8R16+hnrTMHycHzLW+W+rOxGRsa+2R0e5x03S7Mwv3
	 8w/au0m9nrmKAJYA7wKy/0eLyli1FG4EGlp4Ckeibzyt53Y+tf0gpZ6hypASgkMJDJhJY
	 ANsHX9ULevAMwOGkBhR/XgDg/M2doaJYzaGDWjKbWOtGv6UzrLxy4p+3IUFZ1otXWlj/+
	 2lSgZTqSZgla7pe2L3+yfbYmH+xcsHWh92Aa1Ak3Pw9J4sp1piH6K5I94toX2ufZSkaCE
	 Ba7M4IuDOIeU0oBMMQydVDom0Pkq9ArIexKaXelVqWhfIOFCqb3M7EPPhmoiRtj/U6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2kxqdi+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18D9606A31D;
	Wed, 16 Dec 2026 16:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2kxqdi+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E2A1F00936;
	Wed, 16 Dec 2026 16:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438867;
	bh=QKR2+VDDN2WZZUk8njBtrcsNfdhffw7SPiiwfGWQKi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2kxqdi+yKgLnKcT5a+Mp24zvYjsBPP4/VPmbSvcp+QlhYeQDrOxEgubsADX4jQymv
	 dANKbHZ7VEZlyl3/1+KDT+4LDr77LsiOA/rdxHZhIuHilzW+6Sd2mG7Q2NYkfdg0bo
	 LnvLoqZjwYE6Bap8liBCmLotp7kHtHuahEOdSUpI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 495/986] gpio: sysfs: free the chip attribute group name on unexport
Date: Wed, 16 Dec 2026 15:45:54 +0100
Message-ID: <20261216145340.887865231@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

commit 5ba3a9580adaa9ad1cf7b0af497934f3d7496307 upstream.

gpiod_export() allocates chip_attr_group.name but gpiod_unexport()
never frees it, leaking it on every unexport.

Fixes: 4fa93223e03e ("gpio: sysfs: export the GPIO directory locally in the gpiochip<id> directory")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Link: https://patch.msgid.link/20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-sysfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib-sysfs.c b/drivers/gpio/gpiolib-sysfs.c
index fc06b0c2881b..5746f7a01967 100644
--- a/drivers/gpio/gpiolib-sysfs.c
+++ b/drivers/gpio/gpiolib-sysfs.c
@@ -959,6 +959,7 @@ static void gpiod_unexport_unlocked(struct gpio_desc *desc)
 
 	sysfs_remove_groups(desc_data->parent,
 			    desc_data->chip_attr_groups);
+	kfree(desc_data->chip_attr_group.name);
 
 	mutex_destroy(&desc_data->mutex);
 	kfree(desc_data);
-- 
2.56.1



