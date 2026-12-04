Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382916;
	b=xGFYF005o6IRGrW5SAUCK4jl7+35sRpuIfM0PMvJqQA2cAlYYPFFG7LV+NRKjJtWTaqS
	 Z5UMqRfhzqt3g+prAZD+TvcJQ9hpOPz5qLEObwQveSJYyQ8zKRr7lxytmeqC3I2TR08E6
	 /Ml0BwliVMJ1nSoh3OSEHiq7geCd1VNdQbo+KEs9/Md0MeDuI5mq7fWtB3EVCvU6CRfQS
	 cnM62oDSGPa49v9tVaUPO5SrSI0FisGkMDuL9jCKHID2O5SxSWed+Fnnwj2ThYyG2uhvs
	 Zpn8w8i9LuMGGr/sS6AsbI208BSEcSzCNau8+7jT56RpLCH5Wx2y20XQLIlp2/1WH9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nRx1ICXveL5d1eeNrTH4lEbdCsnhxXqjVGZwpqrpCpQ=;
	b=hRGhZiNaBiaUze/zWl4yXRw/R7asyk9en2MusAaUNUTq8SDmQlPolFocpalk+l05twxB
	 WrOaXtIA2CFiVJOuJkkL0FkdLNQe8GBkQwSeP75lUHZWnlZ0WkwmhzqcH052BFAKTiG/K
	 Gna7aFCdUKO24kL8px+JV6GgblIFGbjnQa6prdw9TifCp/0NpJwJ4RNuT5qBbXznL9Efo
	 HWIeJJJY86+0LI6KxkLbWI+8EdVCEoG6mTjfuJmtKUKjssyRZ3LNM7JvzOMfPf8I/nHGV
	 KJyhCQqj+I617RUjfcU+vgirkuunLNFFjZ79SuMeAAkc1RDwjm07E29e6BerJa1BQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yj5wGh0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF96C606A336;
	Fri,  4 Dec 2026 11:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yj5wGh0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590A71F00897;
	Fri,  4 Dec 2026 11:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382916;
	bh=nRx1ICXveL5d1eeNrTH4lEbdCsnhxXqjVGZwpqrpCpQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yj5wGh0dkzTwOeozFLqA5owFeLFgo+FjlpC9M87ORdlC+16ZCzASIJUKopS16S1lp
	 O3t0dry0/JCtAGWLjA8xUqNW/p4hmLw4ezNWboUWmTuBi1BNg63tQUlmckKU3Uc+in
	 8VavN7Ke6CFUFASBCbSYahvk6pNHJwS3gTjR/4CM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 649/703] gpiolib: clear debounce period before the "requested" flag
Date: Fri,  4 Dec 2026 19:09:08 +0900
Message-ID: <20261204100645.050164448@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 8509d643ffb7be508568c696c9fe45eb1f84c33c ]

The debounce_period_us field is protected by the GPIOD_FLAG_REQUESTED
flag, so it should be cleared before the flag, else it could potentially
race with a new request.

Suggested-by: Kent Gibson <warthog618@gmail.com>
Closes: https://lore.kernel.org/all/20261105042905.GB8436@rigel/
Fixes: 81625f362497 ("gpio: cdev: go back to storing debounce period in the GPIO descriptor")
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261110-gpio-desc-flags-atomic-v3-3-2f463bce8086@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 832c76379f1d8..b7989bd2cc77e 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2518,6 +2518,10 @@ static void gpiod_free_commit(struct gpio_desc *desc)
 		if (guard.gc->free)
 			guard.gc->free(guard.gc, gpiod_hwgpio(desc));
 
+#ifdef CONFIG_GPIO_CDEV
+		WRITE_ONCE(desc->debounce_period_us, 0);
+#endif
+
 		clear_bit(GPIOD_FLAG_ACTIVE_LOW, &flags);
 		clear_bit(GPIOD_FLAG_REQUESTED, &flags);
 		clear_bit(GPIOD_FLAG_OPEN_DRAIN, &flags);
@@ -2535,9 +2539,6 @@ static void gpiod_free_commit(struct gpio_desc *desc)
 #endif
 		desc_set_label(desc, NULL);
 		WRITE_ONCE(desc->flags, flags);
-#ifdef CONFIG_GPIO_CDEV
-		WRITE_ONCE(desc->debounce_period_us, 0);
-#endif
 		gpiod_line_state_notify(desc, GPIO_V2_LINE_CHANGED_RELEASED);
 	}
 }
-- 
2.53.0



