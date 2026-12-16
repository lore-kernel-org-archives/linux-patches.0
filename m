Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441466;
	b=VQeXCxL3G/V2uhmhGrRu2U62Qg5w2o46Cj1ILX8IbgPMHvJmwwEZM2wFLMwCCUVl9aZl
	 rcyYB5lShlzlLMeuFm94FWGx5uqie569fclXCKjm7mwl4vsqSST/Vqqb5W2BAqBXuJj+9
	 vYf1hbmcFdcKio8lb8FMUOcSiQSIWoanfo3cJW+Kw2QeBeYNWCWQe4HyS3xrvFdy615VG
	 xd6utxDSytTkMxpa9DZhJnJoUDheOxoKMIxTPvASOIznVRSba4lxEeZ9saL1oLoz91HX9
	 cHPbTIUgtrKE8OIWBEcl3XgUxyZP9p8f/tThuV1/X/1ET99/n3dgPsSrH19xwWje+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qxHiP8uL4L+8r13Mg2fffTXOoJJa1nU1aSERn1CBVwY=;
	b=xloaLvlBsbdcbIAS87j2nQvK+DrYja0f57F+qg6rC3UVBDFhkreu74ISHLlS830xWee7
	 k+iPYSAAAG17WX8XyDZwkNQwhL5UIjZfFl0KmqFsYvgHYjaZlM+BX14jONDK/vPI7xeGR
	 Qj5o2jU2AqOP04dw3H5E06u7H/cB84a52TdsQ8L2DIVoMnQlWXzXmS/uVaatDkWIJn9Kq
	 PH/mcCxCPDVPgdrVCW73qXYL6ibk5EyzZM0mVHVOQei0fb6U565Dv+Dj8BJIf7wDngMMe
	 2Zv7LXI61gcJP9hSjgDS/SfM9gqKdW0dAHKEA/t1BrHiK0cKVNUFIxv9cpNJ5uvSfCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YpqKJFlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6451B606A31D;
	Wed, 16 Dec 2026 17:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YpqKJFlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43831F00936;
	Wed, 16 Dec 2026 17:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441466;
	bh=qxHiP8uL4L+8r13Mg2fffTXOoJJa1nU1aSERn1CBVwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YpqKJFlVIho8MHBmzGLLq3xM5l0XozR28+JuOiEFQE9qKnXkvFPwh1+I8fyKF+se6
	 Z6J8B3aO85PTBtjWl15zslfNWcvWBYBCty03qzemDNtMoZ20ofP6Ketbo8bM58PZ+o
	 8PJCKrrjsBE6ytLfqoGQWKMjOeXzTShjnmal6h5U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.12 435/747] usb: phy: gpio-vbus: free the interrupt before cancelling the work
Date: Wed, 16 Dec 2026 15:48:25 +0100
Message-ID: <20261216145317.841652791@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


