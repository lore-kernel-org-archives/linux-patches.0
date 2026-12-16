Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445013;
	b=cQEfHT+kmbZazvJlhcivyrSpArTse7BHgSFJZMVLrSaG06O8hUJf25Fanl5Dah7aBo2k
	 eMVtOumGfCpMAbYyKDVXu+vvIQF9QLUgmblcqt2GvNRmF9WTY+fXEeYXQz6eypjtrRiRq
	 tyWX9IWsMogUcPOvZ/vzSoq2mMyLsHrXLutwA4VUEOUoI6Obqg8k8nTUjOcoMwM0pK4WC
	 VzF2wTSH5tjbgnRZRnt60uFyfUuBsBaFCXYH/m0bSlAGeaMxSG0MEiJdR9UHvLTYK8Iur
	 pF9xEa+HxG1QvYqnS6C6b2nbm9zlFyWK0Ez+ZZ5prHd2i1TrjBqNn/kId+EAflDDY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fK3UQlFGmlg3D/1dmGN3urCv3aYFfGN/W8UrJf6zA8Y=;
	b=gwIEw8m9k5eXrxeyZ2D4+kRmBZh5Ec4P8hyZgt9gSnVdByQAVB8dRfupxqVK139xPo08
	 LRXZPE542mp3KRKor/R/mtNtE+6M5IMgFPnpbPFgPL4ysAUju3BNKyhmoYcf91DAJhM7r
	 M4g7DDcn7glMNcJ/mRmqrlfpeanhbYR3fsTjZ8RJeoxSXOe++Y5Pcl7yGPtCZBi5vyn31
	 Q+nDKd0r/ITqYS4MktZ0d0zkIaXAuKAX9RhHb4S3kxD6wpTzLP3zqAnKyfiXZfNu+Ot7Y
	 LcRjfEg/rKr/OQQzUFvt6EJhwrdXeqBxGfKpQ5b8RsTqnUdpGgYipAGE3DPemRI2Tbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0WQUHnbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE94D606A329;
	Wed, 16 Dec 2026 18:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0WQUHnbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6591F00936;
	Wed, 16 Dec 2026 18:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445013;
	bh=fK3UQlFGmlg3D/1dmGN3urCv3aYFfGN/W8UrJf6zA8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0WQUHnbUbizxZdrAy/zhGREoGpMrHIdfseLhEgJ6dRaYzdT/BmRpKnkyO+yC6TabP
	 +QYN/uCKoUkH4JTRMlDa/1z/saTB4BLrt1tBwqG8nsT75zDjKDDyX5bxVZiVvV3a7A
	 G9pITtKtOkNNnILDU6f8qO/wkyyI/RNZeLgXfBb8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.1 311/540] usb: phy: gpio-vbus: free the interrupt before cancelling the work
Date: Wed, 16 Dec 2026 15:49:28 +0100
Message-ID: <20261216145254.846619271@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -330,6 +330,14 @@ static int gpio_vbus_remove(struct platf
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


