Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444293;
	b=VDdryCNQjCvrB98oLh2qA0PWJDHuZ1wwIle29PVE+TJGLUoMB1ab0rCQBx+5xeR89rSj
	 DuiOvKMdzS7Yk9H1HdieugfrvizGwjBoS52kwu8c9gERwF43zcTqzJZChfRwmb95wsf/l
	 0mHzQs8Q1P1fM4WmorhD/3+mgEpcxW5Iu3vqnCovI2yKW8pDjEFQ44RfuZ01nCajJk8k7
	 +D6dwHu4EqdCUOX62GLmaMtkmB6T8ISipvCnyi4fee5sYPczfxuI842M8ZxI6Y8J15pUj
	 D9rEKT8WYuZQxZH14HE9Wq+jIQBauCarloW2N8L9fEVOO3l3lmEGR3qK4y9iTL5z1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TxkFtB1ELrANQ/pokjJ4e6DASfZ2ywzYJO16XtmOx8Y=;
	b=00Cx8CvDHcpNT890CuWwzvJylNSTbu/xNhWokvq+XzbLFa/K51nHH+m3O3UuJ6A/3ZSe
	 yo5Igx5Xt+/ww6NYx6QUIIi9elCMxWpYVI4v/pY5/s8bWG9SG5aTHm/cvPdp4M0B4iT4W
	 lMzebkPVQ6hV92TGFFfb010+o8hEj0ADR3HBBTW226Pec/VT5Kvl4kk0JCbMhLF9oTQzM
	 r+FS85xtRoFhwW1p4XSTP78ATXA5Sa09skGG0daRacVfba91Tl/nLKYdGbd001358KIg1
	 P4xRbesh4bkkwn10uS0ed9jxZg14mMk95XSk+6iA/BrJUDfERc2TTLc2CJD6bHEyOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i8YCYCnf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7BB606A6AD;
	Wed, 16 Dec 2026 18:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i8YCYCnf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EABC1F00936;
	Wed, 16 Dec 2026 18:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444293;
	bh=TxkFtB1ELrANQ/pokjJ4e6DASfZ2ywzYJO16XtmOx8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i8YCYCnfuw79WhTpH4Jzjei4IToVkBsAdk41nhFhHLTUJ068QZ3iAZ7tFh0So1TKJ
	 ldSffrPF8dFg2kY8zbcxOqNUS1DbZ4GvbAoxFhXHkY51N58r/azQe7PRxcJNLBjZ9B
	 gPJ+CqDKHhft+3dI0wORRhVBownTZy6xWcLeYHoI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	sashiko-bot <sashiko-bot@kernel.org>,
	Yige Jiang <yigejiang86@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 061/540] virtio: Release the OF node when unregistering the device
Date: Wed, 16 Dec 2026 15:45:18 +0100
Message-ID: <20261216145247.828954597@linuxfoundation.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

[ Upstream commit b31ad78b6fc87209556621f615020fc02390f005 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/virtio/virtio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
index 0856ea73e83a8..3a063b3a561a4 100644
--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -338,8 +338,6 @@ static void virtio_dev_remove(struct device *_d)
 
 	/* Acknowledge the device's existence again. */
 	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
-
-	of_node_put(dev->dev.of_node);
 }
 
 static void virtio_dev_shutdown(struct device *_d)
@@ -509,9 +507,11 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
 
 void unregister_virtio_device(struct virtio_device *dev)
 {
+	struct device_node *np = dev->dev.of_node;
 	int index = dev->index; /* save for after device release */
 
 	device_unregister(&dev->dev);
+	of_node_put(np);
 	ida_free(&virtio_index_ida, index);
 }
 EXPORT_SYMBOL_GPL(unregister_virtio_device);
-- 
2.53.0



