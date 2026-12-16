Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442477;
	b=fs80pk7cdYcgHIQNH3q295qFqegjDraXkbUOpv0oQ1MXOTsysv0UJWFPSneprc3nmjfx
	 /L7yqMUrt90zwDsILKPaG2CglBU/AsF98cUEgMJ8ILCaKyYF4Pkv5Bog7M4BTKGYnVY+F
	 AZrgnm/SBXRiKK/Z3Fd05hRycdfZYNWUclP1J0UcMgYosFZA7RzhEqbFbZY/JYlD3Bvqw
	 yebN61jvyGgmMbMr2Ce9wtpoI3oIBKZ2+LP9jbW2P/X8P/iCvQHgcFZOQYjfmPQYtee+9
	 kzGSVdbPhozl8VZFCP4I7fhy5XRn5Of8vqbSKXCw0TiNlplYbBExEGG0A/yaGAwVnRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7FJbByhx56bc/+r04qg6ky+fWwQwvh39Hd+6i9MbMAA=;
	b=ehEkTacw8bNlWhg3+pjCQgyLEQWJuAou1gF9pmJbT1xRY1kmy1w5sp97HafCnRNJLnYe
	 RviVyJnhCJP4vcpNM3LTsJChif0Ik/7X8F1KhBBtHtdSLXCwXWelRCxSmZCMOAKgIsHNR
	 nwcy7b+sc1Vsuf5b90BChzrVCGwH4Vd1EzuPmoR9oFHUUDx/4krgBFEDqlzOfZ+aP9wdw
	 YmgUNpd3qZ7n7/wDBzKVaQ+pgw0zY5rHPCugipgLe34U4StUlWW79V7bXoKAP1Hy8ITfK
	 phgpX6v4rJoTnYSMr2sPE/eAzd8NS0MucSyfNtD1S0x06p6CTQM14lD6Oi/fUL0NLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PVym1Fhy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C70606A31D;
	Wed, 16 Dec 2026 17:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PVym1Fhy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8381F01567;
	Wed, 16 Dec 2026 17:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442477;
	bh=7FJbByhx56bc/+r04qg6ky+fWwQwvh39Hd+6i9MbMAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PVym1FhyrxRao/XBAK/+rHmh3otV+YurXL0sciuvaG/YzNbIWxUvzPceww3ShDiiE
	 /2tvKya18MhvvHhE4G5iW4nnnjF25VKh+ErlloQWuZ252XyBYilk+5kg2o1p4rCQaz
	 Lb/KtVQ27H4PDT2q+M0E0tB6ufdkY2fL+4DpDVmo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	sashiko-bot <sashiko-bot@kernel.org>,
	Yige Jiang <yigejiang86@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 051/631] virtio: Release the OF node when unregistering the device
Date: Wed, 16 Dec 2026 15:43:47 +0100
Message-ID: <20261216145255.370558631@linuxfoundation.org>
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
index 630f3d1d453b1..e492d4cd2535a 100644
--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -338,8 +338,6 @@ static void virtio_dev_remove(struct device *_d)
 
 	/* Acknowledge the device's existence again. */
 	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
-
-	of_node_put(dev->dev.of_node);
 }
 
 /*
@@ -528,9 +526,11 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
 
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



