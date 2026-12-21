Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869987;
	b=tVXVqN196fOqK8XwenrACT5gpktfQIDp20n5lLm3PLN4+Dw56YSlf/CwGYTCXtlvSb6Z
	 4FGGg8Zu0OLzQM+gGp6KfcTv9TrzHM/VbfXppp16DOFNyIP2mHDxwStXhjSTwLQowlwzl
	 27A9jyZxtszZgQeHgexB3cOJrEq5Ckj5xSgeQTA8WitXdNMIGdoqEiS8PmNBTeY7ivBk1
	 jsKA/htQ/2klex7nWir4+IP1OX+CgWi8PhYPgraqzIHjUZAusua/VlVpOheC1V/Kf3NDP
	 GRdfMADYwVzG1ZWzg2HHPUBnpR+IGSyl5UjcsrIyfnr5cZFnh9G48Wg+lSn9lxtBWnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=psjfNNvgxwRL2fvcRwO8d3GPWSnwJTAJg7W+DBWwKqU=;
	b=Mjs6JKt4ffqAXcykDg97+jg9GCuuV0fjeWyCRUIrMl1TeE1MsYuJ+0zaUzc+s4R4efDw
	 DwTsMZqzPKH0wurh0+U0Hqw340RQ72uwuVnW0v/kp3cnVfvkSJIwTOJ2a5SWFvn6+R9G+
	 BvaUdoPZlXqxRVDqKR+/yRxC3YOQ6tY6n/lR0gq9J6su4xQ4ZEOhBNiGsAhrHrcYlCOwF
	 r3UaYj+SM5wdk3QwIsSTpqPt+ir9i9NC1lQwvIMGpDjR3nhJUQVsHiZbtctvXtQtwFT2B
	 oEWRu6dF8/m6A4KTfKoGSJSoBrqg4IFjCqTNBgc1zuLP6ECWyWA/qIbiNntHeI0uXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n45Tw4YC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4877606A333;
	Mon, 21 Dec 2026 16:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n45Tw4YC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243CA1F000D9;
	Mon, 21 Dec 2026 16:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869987;
	bh=psjfNNvgxwRL2fvcRwO8d3GPWSnwJTAJg7W+DBWwKqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n45Tw4YCLTFcRyj8TpY4X+lMIZkWVzzABmKqI08XjM+WuzjL9uNA33vOZVEOmk/FG
	 tmMlJPz7oOmNpAEuSeDApUbLsOAxnuUp+jfybPiQOBo95JLorZ3g7tdA3teW/3H5gX
	 BYLhu8mo7r1IdobTeyguXYCp+GaHS5tedPgmjYgM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 255/336] gpio: bound the gpiochip ID allocation
Date: Mon, 21 Dec 2026 16:53:16 +0100
Message-ID: <20261221155109.299258311@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index d76d1a6d74057..422e9d27d62e5 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1078,7 +1078,7 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	gc->gpiodev = gdev;
 	gpiochip_set_data(gc, data);
 
-	ret = ida_alloc(&gpio_ida, GFP_KERNEL);
+	ret = ida_alloc_max(&gpio_ida, GPIO_DEV_MAX - 1, GFP_KERNEL);
 	if (ret < 0)
 		goto err_free_gdev;
 	gdev->id = ret;
-- 
2.53.0



