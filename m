Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915230;
	b=s8AMiIEbCO0FWYa4Hb5Vj0MYlDXxS/uH4+EOUUm+yRiB56dSRNAr/9uKFHtkXVTXqdPl
	 OkChUzlGvI+JkXjHU8FN7nPOADahlAcfYnpVBrqG/H+Qb5O5/saI0/ChY51ImunVFVFbU
	 tN6KwkfYo/flbLUr4leqTBUCwT2sz8S637uWaVl9HntJlPay9U4q/Kn4QqvpYSK+moW03
	 D6za9ZHidnDp0mr2QMc4rgn/AwIc9rwugcVe3/yZ2IqHwAkgRb1v5J44umg3AUvHQzvQ+
	 HAKSbSVHnYrmPnK2VAVlytXAhTf9bLMaXwIbVyUqEVykNeCXXSm+7RVkLGYrtw7unyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mRiDxBLVjBSeT6Nua1wy/0yY4EA7w8ggqEcwMv9t+mA=;
	b=op11A5l/3DCU6tbjdTmlB5C5HMjFo5gtxADSz4a+xTWc1QXu4shfDr7trQxEnKGxqSh2
	 f4v24H243lsAV8R5Wqmfh6hpHL4RnDXnyLRDeoOwWU1tVmOexhNY1EZJalK6evrG4dZSb
	 zXcj1+s1oGdulKa6b8bR5+Rc5+wK0Olt7BqdvdrwECDs8jGiERjLo9+pvsTYkbhlQP8cJ
	 grRPdM4xuUjr0BCwAPdx+cHuqVMhnfN3CdzDPO09bT2fHYwyVP2ZbLnZbVpZSn+cTbVqX
	 YLxN42W46OdGTIqxhUkQuPWrMFQ9E7N0XqgbVx8TLoWa5T1w5PJpG+iuD53h9I3R6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z2StYzHO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DBB606A31D;
	Thu, 10 Dec 2026 15:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z2StYzHO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C9131F0092B;
	Thu, 10 Dec 2026 15:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915230;
	bh=mRiDxBLVjBSeT6Nua1wy/0yY4EA7w8ggqEcwMv9t+mA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z2StYzHOozyrzZeKL++eaVGMIV8078MNLzOzT16gwfcstVdiKEbO0y4gHL1wsAl4f
	 FJTpqE952boKtmeNEUhQE8xQmqlV8UNclMjKhH3qBjO8q/AtFUv3UNk+jgnFsMCBpI
	 K1obDbBcwCstEcysfi1D8P3eX0Z6TdDhFkc4u+ZE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	sashiko-bot <sashiko-bot@kernel.org>,
	Yige Jiang <yigejiang86@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.12 548/592] virtio: Release the OF node when unregistering the device
Date: Thu, 10 Dec 2026 14:40:19 +0100
Message-ID: <20261210134046.078264225@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

commit b31ad78b6fc87209556621f615020fc02390f005 upstream.

virtio_device_of_init() acquires the OF node reference once during device
registration. virtio_dev_remove() currently puts it on each driver unbind,
although rebinding the driver does not acquire a new reference. Repeated
unbinds can therefore consume references not owned by the virtio device.
Conversely, unregistering a device that never bound to a driver leaves
the reference held.

Move the put to unregister_virtio_device() so it is paired with device
registration. Save the node pointer before device_unregister(), which
can free the virtio device, and put it after unregister has completed the
driver removal.

Fixes: 694a1116b405 ("virtio: Bind virtio device to device-tree node")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-203883@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261119085343.virtio-of-node-a02bd3cf522b@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/virtio/virtio.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -375,8 +375,6 @@ static void virtio_dev_remove(struct dev
 
 	/* Acknowledge the device's existence again. */
 	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
-
-	of_node_put(dev->dev.of_node);
 }
 
 /**
@@ -569,10 +567,12 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
 
 void unregister_virtio_device(struct virtio_device *dev)
 {
+	struct device_node *np = dev->dev.of_node;
 	int index = dev->index; /* save for after device release */
 
 	virtio_debug_device_exit(dev);
 	device_unregister(&dev->dev);
+	of_node_put(np);
 	ida_free(&virtio_index_ida, index);
 }
 EXPORT_SYMBOL_GPL(unregister_virtio_device);


