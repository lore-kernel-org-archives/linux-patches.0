Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443341;
	b=jAwjtSjt1jCHBFbUNSDI2e+0szwxihJUpuHrb8TRseZdKiwL5gg0Qi8jSRry4Qw4904Q
	 JvYmIhvLio5np0JRaROEUoO8y5PdpbJJN0WIj9FFy7PkavWNjc3No2PpE4CRujnXSlfb7
	 LMm8E+RPqX8a3UaMqs0XCQ704tJlNtfDL/543nxNZqLjSgdHEX/wYDNbVuUOtszeVakHt
	 sqmsmQvAMl8xOdWlYmM+pGMUpX5aHjeQsQnvjLxWk//UHXHyxLL9TgcoC1dzcFuhQXeH7
	 yw6DmPcvHjza3WlI+nj1lehgtSrmaxJEDY/X3xz39zVUu8MbG0ORxmZfbICajKvRmMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GypU9C2TKQzpr+xrgupRjWiUIpYhQp0PTisngdkg93c=;
	b=U/iJXOyId46Ujl2WEB5PUaNwzHzNeivhY0Md4X9o+7yLQOnqOI5tkDOtpfKb4cd6C5aL
	 3rIH0CmzKjOfyTFVf7iUZwCdix1x1PJiihmDcDynNRUMZor01PCAY/i8u8qW1nd+mcYIc
	 025bWHg2ckCpUEPw90+EEBW9ba8sOqC5nQA4c46WrFG6S8hC+qJn6R1Qx5RX9aFEt/Xp2
	 pzdSlAb/sJ1bxTUFsmlqwfG9NIm4dWZVPPYKj9D7VN46cH3J3IRqq2w21OgRq/y8WwhJ8
	 oOjO/M/PrWmE1q1Y1PHybW7AIxDI/LeDssAbSkVk/fM1hTrLW08ADEotsZ1MVXigJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="EKb/E580";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B893606A31D;
	Wed, 16 Dec 2026 17:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EKb/E580
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD951F00936;
	Wed, 16 Dec 2026 17:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443341;
	bh=GypU9C2TKQzpr+xrgupRjWiUIpYhQp0PTisngdkg93c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EKb/E580YU3zWV2Cdg7s0U+fnJbwsGNVUaH79cXg51aju0g+XFw7xbk4V+kQDv2lH
	 0B5ICqxrWAOo4s0xESgNs8csrthNFaNFqKQdlz2wI5HgAtsuIckS6odd6LXK40gOVm
	 R1oYH01INLUjXGAJq9EIsJa1slJU/luv93z/OET8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.6 350/631] usb: phy: gpio-vbus: free the interrupt before cancelling the work
Date: Wed, 16 Dec 2026 15:48:46 +0100
Message-ID: <20261216145303.402257025@linuxfoundation.org>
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

From: Chengyu Liu <lui2012qwq@gmail.com>

commit cee5aea1d1e98c1e29d74a72058013eb1cfec4f4 upstream.

gpio_vbus_remove() cancels gpio_vbus->work while the VBUS sensing GPIO
interrupt is still live: it is devm-managed and freed only at detach,
and gpio_vbus_irq() schedules the work with a 100 ms debounce delay.
A plug event landing after the cancel re-arms the work, and its timer
then fires on the freed gpio_vbus_data.

Free the interrupt first, which also waits for any running handler,
so nothing can re-arm the work past the cancel.

Found by static analysis and confirmed with a KASAN reproducer:
slab-use-after-free write in __run_timer_base() within one debounce
interval of unregistering the device while its VBUS GPIO is toggled
(object allocated by gpio_vbus_probe() via devm_kmalloc(), freed by
devres_release_all() at unbind).

Fixes: c2344f13b59e ("USB: gpio_vbus: add delayed vbus_session calls")
Cc: stable@vger.kernel.org
Reviewed-by: Neill Kapron <nkapron@google.com>
Signed-off-by: Chengyu Liu <lui2012qwq@gmail.com>
Link: https://patch.msgid.link/20261113063409.47485-5-lui2012qwq@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/phy/phy-gpio-vbus-usb.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/usb/phy/phy-gpio-vbus-usb.c
+++ b/drivers/usb/phy/phy-gpio-vbus-usb.c
@@ -330,6 +330,14 @@ static void gpio_vbus_remove(struct plat
 	struct gpio_vbus_data *gpio_vbus = platform_get_drvdata(pdev);
 
 	device_init_wakeup(&pdev->dev, 0);
+
+	/*
+	 * The VBUS sensing GPIO interrupt is devm-managed and freed only
+	 * at detach, and its handler schedules the work with a 100ms
+	 * delay; free the interrupt before cancelling the work so a
+	 * late plug event cannot re-arm it past the cancel.
+	 */
+	devm_free_irq(&pdev->dev, gpio_vbus->irq, pdev);
 	cancel_delayed_work_sync(&gpio_vbus->work);
 
 	usb_remove_phy(&gpio_vbus->phy);


