Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384249;
	b=TH73TxXUjdcbSNI0kdI9V6TzIxlJnN8bSv2hrUgTxcoUSb4ABOUdB5llN+Wq8HWcZv2Y
	 AZrtiKQX/c4BUQHvYhAPVetkqd6LOAYqrrdI5ivzQHqRE7i+cL0ZsOgXITN8e6lkQbK/v
	 zBRMGDcOy3STMlP+YFSvpu/gg/JgzfEmy8eBXJCDEuyZvBz4uS+M+DyqO//rSNiK8F2UX
	 Ja2xbFuWFOZFyg9YV+i+pXs0p8Xd2FCkJZFnGK5lRTM+6FVg/2RJLPWhSADjB4Tr3R3cO
	 kdAhI2pGnFueHMuqC4WDxC0ouaIpti1Y5a+fjda0E44WLWte4JD8XMpu5yVG7FCzbOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QUlAzCgP2zOSftZUrzEFXw4vAEID82qL/oHXhUUNmSs=;
	b=YJkW3N1oawPywSJTfLpEoBnn9F1KWX3YtzUwvQz361JPEYm9yJ1E3GayNaX+ZXnJPai7
	 dWcjecAvN+B3WvUBNRfYQ+eBM2kVTkpWcRSxCFrJJ0dJnG/x67vxOPG/IFOc/bHvKhQH1
	 A4zQSgeyInHCLRSaNYzvH/ljbtUMgIMflGDxCPCD8ug1QFQ6B4UM19AGA8Zo4euIW/DFx
	 djx5oCbvhzU4F2E1/5lYxEQ9lrUTt4KDGN0h6NwLIkeNuxYlvGuAOghS9Yz2yKByz6Mt3
	 VUiNJoXRwu+acLyw/KhrJ2Lx6no09nZEKSnEqJB9YiB0BlAYEMHMPpPaV/ymgOmTzWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o5Kyuw5q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A29606A322;
	Fri,  4 Dec 2026 11:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o5Kyuw5q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8CB1F00897;
	Fri,  4 Dec 2026 11:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384249;
	bh=QUlAzCgP2zOSftZUrzEFXw4vAEID82qL/oHXhUUNmSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o5Kyuw5qYYSThkcjak7+JYZ/HOEUpYMnjZJzLKK1YXOBVc/Oj1P1uazYR8ir9wBLJ
	 NydH1oANuANDYA+L6gIPweVEk2kt9KioHMItzJ3OotAdqfXgJIWw0k+cAYxDAk8zqI
	 bSPISE06uAzkOCjyzGqYfPQKM1qMGfhhYZAiCRS4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 551/555] gpiolib: dont overwrite the entire flags field in gpiod_free_commit()
Date: Fri,  4 Dec 2026 19:09:54 +0900
Message-ID: <20261204100629.527782595@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

commit 63d7aedf6add8a24415af4c010588f63fa7296ab upstream.

Use set_mask_bits() to clear all request-related flags in one go
instead of risking racing with concurrent users and overwriting any
changes they could have done between READ_ONCE() and WRITE_ONCE().

Cc: stable@vger.kernel.org
Fixes: 35b545332b80 ("gpio: remove gpio_lock")
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261110-gpio-desc-flags-atomic-v3-4-2f463bce8086@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Kent Gibson <warthog618@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 2fcf98ffc1932..81436cb78a476 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2431,24 +2431,23 @@ static void gpiod_free_commit(struct gpio_desc *desc)
 		if (guard.gc->free)
 			guard.gc->free(guard.gc, gpio_chip_hwgpio(desc));
 
-		clear_bit(FLAG_ACTIVE_LOW, &flags);
-		clear_bit(FLAG_REQUESTED, &flags);
-		clear_bit(FLAG_OPEN_DRAIN, &flags);
-		clear_bit(FLAG_OPEN_SOURCE, &flags);
-		clear_bit(FLAG_PULL_UP, &flags);
-		clear_bit(FLAG_PULL_DOWN, &flags);
-		clear_bit(FLAG_BIAS_DISABLE, &flags);
-		clear_bit(FLAG_EDGE_RISING, &flags);
-		clear_bit(FLAG_EDGE_FALLING, &flags);
-		clear_bit(FLAG_EVENT_CLOCK_REALTIME, &flags);
-		clear_bit(FLAG_EVENT_CLOCK_HTE, &flags);
-		clear_bit(FLAG_IS_HOGGED, &flags);
 #ifdef CONFIG_OF_DYNAMIC
 		WRITE_ONCE(desc->hog, NULL);
 #endif
 		desc_set_label(desc, NULL);
-		WRITE_ONCE(desc->flags, flags);
-
+		set_mask_bits(&desc->flags,
+			      BIT(FLAG_ACTIVE_LOW) |
+			      BIT(FLAG_REQUESTED) |
+			      BIT(FLAG_OPEN_DRAIN) |
+			      BIT(FLAG_OPEN_SOURCE) |
+			      BIT(FLAG_PULL_UP) |
+			      BIT(FLAG_PULL_DOWN) |
+			      BIT(FLAG_BIAS_DISABLE) |
+			      BIT(FLAG_EDGE_RISING) |
+			      BIT(FLAG_EDGE_FALLING) |
+			      BIT(FLAG_EVENT_CLOCK_REALTIME) |
+			      BIT(FLAG_EVENT_CLOCK_HTE) |
+			      BIT(FLAG_IS_HOGGED), 0);
 		gpiod_line_state_notify(desc, GPIOLINE_CHANGED_RELEASED);
 	}
 }
-- 
2.53.0



