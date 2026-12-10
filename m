Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917492;
	b=pFULiTjzJY1Wdcph+Tcav6gpHzq+ZRj9PH9vlVnkTIhnoGocRnZ0K5xAEfxYoFZ1IAq+
	 E/hUj4dIKvTcXmn+eM32yJ/e8msxou2I7gUrOLvg8KR7vEEgX8RpgnEiGOrpX67floLK4
	 txQJrRoXOCJkMYQvAclEJf4po29Q1HRUEr63KRMuz2O90R31+fgw8hMpsHtXqEtHSLYtu
	 U6mlPY/QLCInO8t2lGwJtz8XMb+iJxf1SeJpvxTYDIOUwFiRXtqXIFW0uOh8RqtoKO74T
	 D20bKp9wsivbNfJ8nJ7p5sMeo1k8l9IQ2lTrIR5b1L/IEr0cPdUpuCE3CyKkfAwaa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917492;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P3QT9NTDc6BNnl1zj29hmbehaH/To/2/zeSM2cIA+l8=;
	b=UjG9kp9dKuwR5RROUVuRaoKpZPyjn+OJHSeOAsej5LeMIDw8ahQ16sgqyFr4TvrkFHY4
	 bel/ZCsAiMlrLeQIVO+77ec4NW++FKVZ3EPFgbSpZ/KnLXPwlP9kql94oVKW9SOCjMAgw
	 YzxUAejY4Xs+pPcfmhp0T0Y1+fxXfCknLKCSM1a+nSdh2oeaoz7ItIwZQpzBHlQGWWBEJ
	 RAXntpDHyZndcS1swYdajlfzZRyrv2Nw3mZE82wbHB3pm9hZ4vmZxWVp6b9/+a6CHViAu
	 mUzbPUduKO4iLBsnPV/RUCX0sfzvRz/hnf/yblNTGWKKXcfnn+tlzDXS6Y9FiXopG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WZ5+skAb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4907E606A31A;
	Thu, 10 Dec 2026 15:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WZ5+skAb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941AE1F0092B;
	Thu, 10 Dec 2026 15:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917492;
	bh=P3QT9NTDc6BNnl1zj29hmbehaH/To/2/zeSM2cIA+l8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WZ5+skAbpBfr0jgWwJKHF9QKetgOYC+jivQMGLg2p29ox19V5ec4GO5EoPq8sVQkY
	 OumLnZo9M5I9Ylfql6QutT590ImHj/C/+uoaI2sc90czvFRcUWGtUHyk7notfiBqBq
	 AMsnlC3kFZgiYhchb0PwCiIImPcREvZwdBvFTRwo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 249/443] gpiolib: fix fast-path cancellation in gpiod_get_array()
Date: Thu, 10 Dec 2026 14:37:32 +0100
Message-ID: <20261210134026.743020321@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit 51c85306270972f672737dc5e28332e2b41b26f1 ]

In gpiod_get_array(), when a pin on the same chip is not in hardware
order and the preceding pins form a contiguous block, the fast path is
cancelled by setting array_info to NULL. However, descs->info was
already populated with the array_info pointer during the first
iteration, leaving descs->info pointing to the aborted array_info.
Consequently, subsequent array operations still use the fast path with
remaining bits set in the masks and wrong hardware pin numbers.

Clear descs->info alongside array_info when cancelling the fast path so
callers do not erroneously use the aborted array_info.

Fixes: c4c958aa64f3 ("gpiolib: Fix array members of same chip processed separately")
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://patch.msgid.link/20261105-b4-gpiolib-free-v3-2-bb47ad58642d@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 6fcce2c52d994..f413a8a638022 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -4326,6 +4326,7 @@ struct gpio_descs *__must_check gpiod_get_array(struct device *dev,
 			 * hardware number is different from its array index.
 			 */
 			if (bitmap_full(array_info->get_mask, i)) {
+				descs->info = NULL;
 				array_info = NULL;
 			} else {
 				__clear_bit(i, array_info->get_mask);
-- 
2.53.0



