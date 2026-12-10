Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916193;
	b=l06dnzjZ8LW9pwvSMTvhhsCj48zF9gtfKJQ+Rvr55uafxysVvp5/6DwZmsQbrW+VuDLL
	 Z6DVtjU/Jg8E5AdFV0vi/+kzSRbVK7aUtRCk/lAdr1HgbESXVm9dtiAzETWqSz9O7f2K9
	 wtXGHHWTY12HBt0r1GTn+t1VR4KgtUAF/LkwpRJ/U7XKYPqNFR2lkLBNHhtbbfcak/gQ8
	 XIEJ5Q+A36gnszwX6JuwE30Xg1JlkUAT0GnbgDeljnctl2ZDlmcB9jTBuO9MhxOFS7Wja
	 kG5eNY37IfF5tq23Uzcn1EsAUIzmACjGitGeRfX5ynWXYBjWT9zRf+mL549NMwD3kbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gZx6YKNh5iwCyLL8zualSwDR+StM2nIyPJihWBt1P54=;
	b=DvR1D4zp84VM1XDBKx5nOiHejrOOKlAZGC/lFdV77GvClao2plrwXjF/N0XST+7SuXMQ
	 v6ZqG4GDmqBz/wwFqaXiP74f6mbPd9wogeix3mIT/jLtPQ8gaumsaL8vTGf6WsKv35hhS
	 09qLL2ueEANwlNJgBr2LeIQKotZpJSQGssIfVu/phuQK4PGYCuUuetBzFWhB0SQ9u+HlY
	 h8Xn8uM4OMcpaHjw04QIPazc8QaCFTUC9BHXt4n6T3g/4Nsc98E4IOSmQ3BMLw4NPaqqb
	 zTceJit3F4hIV0X0JcQZgHwkOHXZfV/g2n7pQ+QZnttm4oXmBP+Rmrtv9v1lKA+W9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xe16jOXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C73F606A31A;
	Thu, 10 Dec 2026 15:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xe16jOXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A221A1F0092B;
	Thu, 10 Dec 2026 15:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916193;
	bh=gZx6YKNh5iwCyLL8zualSwDR+StM2nIyPJihWBt1P54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xe16jOXLrJOEhMWo195mksJ481euFKJG85k59nB0E1dPCzuNWQ5/XCCNSWk/w6dPW
	 08sSiotXL2iFndK1CCdDO+tAu1edAe39Vf9DONUoer8fW42iY2CPQNStZ1v40xMYJU
	 6EgSPioGwi/ZYKhcifXQqyYLkqi5ftftq8IvUAgE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 292/502] gpiolib: fix fast-path cancellation in gpiod_get_array()
Date: Thu, 10 Dec 2026 14:37:20 +0100
Message-ID: <20261210134030.910433174@linuxfoundation.org>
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
index c987d172197f9..d53ebe9b2aed3 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -4468,6 +4468,7 @@ struct gpio_descs *__must_check gpiod_get_array(struct device *dev,
 			 * hardware number is different from its array index.
 			 */
 			if (bitmap_full(array_info->get_mask, i)) {
+				descs->info = NULL;
 				array_info = NULL;
 			} else {
 				__clear_bit(i, array_info->get_mask);
-- 
2.53.0



