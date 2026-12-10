Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913561;
	b=mpFyIu2bKbUBikBkzapHpEVxckCrNKCYNvSi2JBFUpYDtt5Fl+CroBucs1Oxn2kI7A7n
	 4Hfg6lBCeHcmRtTuSDUWy/kzulNbPctriyGTkcDLhuJijfETdq+0UHS9keZ39ddvxlYaz
	 jbO4Rp8rlHVK/casevWoyuvaWpboxoiaFcH/S7jlnhO8wxWlQWG9aOcUbmC6qM+Eda/U2
	 p224bYUXKJrbPpMVWN5GMIteaN8pR3Fz3ug2Z81SYhbNV+xrBkO5VNASa1tUZlxBfYh+6
	 My14HnNNioibsDrjxoMgbruW4qKlFzd8JuIEVmovwS3Di2KHi2WHNiStsP+HXvhPAjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l1cJoAjBna3uW11M99IKC3uwsrO7nx83SFqrzLb3CwY=;
	b=28Jq/iLIeIdJNQ7r4OO0osIJXIqo7/GIACx0zshPCVQiDhOLMCF/qaL2MILB7VnCszDp
	 vBxtSBAjT8lrNYs0RGe5rmKB4OC9X1Pw35X0nyLqxQmMtHb79NVWC92KlQS5jZlw4GbPY
	 HX/uO5Ui3NDo4Po0MA9c7uj1bqyyGtrqbHxwSybyn0ZX/0GF4BpszYvuh5York/UuW9H7
	 ZpmZ3AH5sDQ6fi6s0g0JV7ATui6qvr9+7ofcuEly3FsdX8r8QxOL5dLSM0JMFZStmF8K/
	 nnTc+AXGwXQ+0jUN0gW1gojWFCNN9m0Dve53i3VVuVITz9a0qzGWyqyl2ucVsrlLJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0p0tJ1U5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60536606A31A;
	Thu, 10 Dec 2026 14:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0p0tJ1U5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4061F00936;
	Thu, 10 Dec 2026 14:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913561;
	bh=l1cJoAjBna3uW11M99IKC3uwsrO7nx83SFqrzLb3CwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0p0tJ1U54rUmllD33V3aWjV3cN9bgKLNTVhuoKzTR8Y48Z08e7kvCwjhJVT7a0kmM
	 QQts2lY+D3vUBBMNFk7NCSZ1IFDGok4CLke36vrIPmunAAUQBB1/UulROOfQ4souiH
	 y3mMMWq6c/gfwIY9oJFmSYJ/H5Qk8oqb4PrzCD4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	sashiko-bot <sashiko-bot@kernel.org>,
	Yige Jiang <yigejiang86@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 541/588] virtio: Release the OF node when unregistering the device
Date: Thu, 10 Dec 2026 14:40:13 +0100
Message-ID: <20261210134045.646981018@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -595,10 +593,12 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
 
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


