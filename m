Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911518;
	b=OCQAcVxVaLZPmG6ZyJPu4+IU6MmErB/zR3DuLUkJJqNQbeSNDZvDTReQ1NzWy0L5RLuH
	 XtzcxBAZWKIYcjCUFkYyFpSc3pLSUf8QqqFmbZciAgzk168zcnZZ3+KQPAqTrXcQyQpqk
	 druF7W7AnwvbRLa1/CA3/QyFD8zz3dvml8rolZMMjijjakACSSHU6qyrqFq/0LHP59F5x
	 wMLOnJiHxWjaFWw9FdB2/Vp70Z39MCzXClSFJpt+83vcBJ3rIQfrh0Euscl+M/X9QKUEA
	 InZo03OHbEix9K8IthaZbzW1stJH48N7aGKdYVVA+jzXhVrdUS41XNdWvT2ImzORf/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YkAUGwnfySL90Lc2PU+/SZ9uDx1l13fHsIT+qjJFaw=;
	b=aPBlTh9Sm0gvHGJLImtOvo4H7saRW6W5JCaaZV+ad3CaUH0NKoE/R2YHLj3izYsaSJ1P
	 ei0xVDGqqfvZTOogeqij5dPtgrwLREDEA0utgU+Ba+LfHVosGlEJcHNSxlsA0F7gcR7Go
	 AL6u1LBu+TiEDXBhxGDnVpS0qJ+ahLVFo3GbLSgMH19WV1nHNmrd5TOc9EuGayNxJU6aF
	 IVZkGCHSax9O+arjJLjKV866Q7xVs+aExbk5tlABFBNspxfmwLfwa0GwPg4fVgFkE20j/
	 um4z2q4DrfyKRXW4SZy/7rNrboDWYspdNmlnx5uTzHr7CKerd+dK37G8sUI9WysLAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BEHIgv5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED52606AEAA;
	Thu, 10 Dec 2026 14:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BEHIgv5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC691F00ACB;
	Thu, 10 Dec 2026 14:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911518;
	bh=7YkAUGwnfySL90Lc2PU+/SZ9uDx1l13fHsIT+qjJFaw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BEHIgv5VIOTKXPTGv+LcC1BS0LrbSFWs0UY9xxypBVmq8+LbixADrvGR3jfe+h1Y6
	 HWhUJ7TnqfR0rAZ0pRJSYgxA1sB67H62lqMLQRcO6V6nTZXYQAZpdJPZtpwevwG8TE
	 4uc+U8bBDBrqtJWU9IJR0lSl9EsrxhgrM80rAmcA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	sashiko-bot <sashiko-bot@kernel.org>,
	Yige Jiang <yigejiang86@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 7.3 455/509] virtio: Release the OF node when unregistering the device
Date: Thu, 10 Dec 2026 14:40:02 +0100
Message-ID: <20261210134035.413552299@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -381,8 +381,6 @@ static void virtio_dev_remove(struct dev
 
 	/* Acknowledge the device's existence again. */
 	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
-
-	of_node_put(dev->dev.of_node);
 }
 
 /*
@@ -604,10 +602,12 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
 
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


