Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435209;
	b=0JiuP5XxHJ1FcyDntloT4rljyKt1I80wvsz7aC8Eakgdsk+6ZNqtUBydd+Jf0TteS57f
	 ik1N1gfCx3Ujgu9Vr8GreEh1YLqruFoL6K5EGHTZWxWL0YvfMWPD4tEQCtkBRij83rdCj
	 8u3Lb2PTNt322zzQBtBj1hRxpv8WvzqI/gfWveSwzB9lqR4mtC35MqGBJyuSvoBtisQy6
	 C2CbC7TFHw9w3abAaen9r3vyNuMaMhyHTcFNEGWAkE7McN4xlZwxRRnTKu2C1SzgF0lSt
	 dH/xp/ORPvkeyfEWKoKl4jUPveR6cLcPs07/gR50Qo8rRgR2SpYbkEiRUl+ReYE8cwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NQl8Ee6H7pxA0jWb0QjFSrWYMerYXcCuuCeEUXfMbmY=;
	b=P7FFfujiGAICW3dxfY2iAngDT+nsoifipbIB5DKD1EhyvZYi1FOHeudjmq/v2HR8kTzU
	 OMNRZXG+CnT/utbPn2D+jpRLP2b5J4dXeGdODAwdOx0pEm+mZjoble0Y1U15S5bB1O91c
	 WWmRJ5iYIEwPD45LKvg4df9fg3AbucGY4lP3C5wuGcDZ1but2/vDuDWG2GFSzsfX5OmQ6
	 c5ny0qZycm8HIVrIjLz6+SP7lUZSVAw7tUZBJRdQpC/KARN103i/Y328vcG4gOvuIaFpD
	 Yz8N2JQE8C9/ce/R881UaWrNTUdeOUI/IQIc2xn6Tu0F4BWWmzi/1xdLwtfQEs0jNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uA09NdZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3EB606A31D;
	Wed, 16 Dec 2026 15:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uA09NdZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E115D1F00936;
	Wed, 16 Dec 2026 15:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435209;
	bh=NQl8Ee6H7pxA0jWb0QjFSrWYMerYXcCuuCeEUXfMbmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uA09NdZ7AbpmQZfTjqiZaCrErORPcPBIrzpp8Kt87BD8xccdcq8w+L0SYO+sxqQR4
	 v/LiiSD9LJ0Co3onnLmnNTiaCWyEc94hHBJF4PKPn3Fjfb0+GAK46Qa5SxLgeWrWx7
	 ooARQagLm5Q7NfNyrcY58OSTr/v4XXzOYGsbFURc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 7.3 0580/1124] usb: phy: gpio-vbus: free the interrupt before cancelling the work
Date: Wed, 16 Dec 2026 15:45:21 +0100
Message-ID: <20261216145357.097728725@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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


