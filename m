Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438850;
	b=S7c82XVlhus+fj5/uBPERyq6ML42E3MP1V0paGz7qKRugnAH545ydLoNXsM72nM2uUrf
	 7hOHRyfoTkmje6mmBIs3FHdWsdmSiTHHWjH5ZSqQ7O+9BOvkZ2vKM2XaMh2i8SsOJiV+c
	 WSwOoL9YRloV4AD+uy5S7LLGSeyA/XyqZJnJHqT8t08HAAkW0yDEQoaASmJcwe4hPQnSl
	 mB6Bb/xi7Yh0L3HEMfR738il7cC0oEzy4r2BLHXSxKximXThuigA3BrdKrjNz2lhoOTx9
	 NiNeZeQWJQ/2M8S7s6h+qncTZrgyO0QxWfe9QfWQciNRkCDVfYS9kJQWafYOvoKX1qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=57BeQyt/jPzt3r2OHMWrezdDxZBi9s3xwhftvwnT69A=;
	b=kpnasf+9DVnWVAXTtb2n4BZEt9TA1pWROkooC4tiNL+Yo+V44oPEZHx8/wiTxdKz3U92
	 AVGy5/8q1ktIPDMsn6yedGHM2G3Im+17E/ciaU7RVXeajBvuAfaIoKAQQXu7L2QfE0XR7
	 GGpfeLwtGUiQgMyBMj/e5XLO+8QCGCo1NQMxPzGNbOqqGCmLfTaKf0HBeS0YkbOeDTJGE
	 WewBeViwQF5AlWxW04gCR8DpwySf9OUfcLPjFFxI7VEokRXq4yAHsvikc3ssvnXAfuWtw
	 MWmTJelNBpUDpKaKnAPUoiaG1D3hywwW4p0eCeZz93Wjzn1Y21AtLv0+lAg7W+64JLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NnlCRTwB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5AB606A320;
	Wed, 16 Dec 2026 16:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NnlCRTwB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C05B1F00936;
	Wed, 16 Dec 2026 16:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438850;
	bh=57BeQyt/jPzt3r2OHMWrezdDxZBi9s3xwhftvwnT69A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NnlCRTwBwgicaHDGymEHPNl7u/74M5n35wWZGWpvUqn7GhhGu9GsewdsKhFn2dDFL
	 +HamUzqQAmyQbOjj8JEVBuZl65y3zi7MFts9Ad/qXuwz9q1mi8OMtjqMZVIGHNy3Sw
	 0xmJ6p2B7Ap4aenSTtArtNPU8tOSWuj7eUBYFp4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.18 490/986] usb: phy: gpio-vbus: free the interrupt before cancelling the work
Date: Wed, 16 Dec 2026 15:45:49 +0100
Message-ID: <20261216145340.778372594@linuxfoundation.org>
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


