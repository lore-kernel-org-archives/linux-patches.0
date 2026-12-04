Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388672;
	b=33fh/NxTJD5S06CsMitScIBGyCuY/Hsl83+OOgAQMmHHNixFiH8KyC3PbAfa920LGadP
	 2FK0AySqWuFs8S4ylhr2imqqqvZXoktHd7w+QRAalhOjO1A7dsphHI9cAK6wWxEjl9GyS
	 rR5lP5q5bmkfopHJUu2ROm/vXzu2VBjyMDaVrbzFr/YoARpQn4UYaubQlM7sEx+maal/2
	 vm92E19/84dBbtgPntbqsm3/CE643hUF4CNS1Vz4F4dPX0Sc/5Mxf0/g13WOEAB2Da6ZF
	 GrWXjUb2vMvYpf3tY7AMOLCL7MfTUTF8JpWNXJWxB4OhATXc6ax4MYYJsGdHrwAo/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p8Xdpb7QAq2QnMkN3mpHHRggWMEuMXC1Vazu1dxaNpY=;
	b=FBn0zbjQCB1pSHqpxAEZuuPcR0OfucONmzjWHRTakEqYhrKqZecchBPCtTS9JmGSwtX+
	 3eSw2cmAebrbg6CNoAUoaC/CLDwDryXWFA4uNtCiMpY5YnDvPuK6XJHfV0TyGI2hGgZju
	 tY0NaQI4SB1HtDB4FCtrM1DHLLf9CIssjNJCDq3Ay2XKfojqsuaeWo4eUnYmD01wv4AzA
	 nUxs2cqsy86HQcoZRPkrXANDdnV0HwKNZiq3WXwSI0/Ztk8nMl9dCY/tR/Xv/z1ZZgWCL
	 dVUhSsangNR9qRJDcqjj/I2HoKGtHwEViG+L4+lpOpxuZ1Jrm8B2f3amNbluFTD6cqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FGhxsQua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD03606A32C;
	Fri,  4 Dec 2026 12:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FGhxsQua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318E31F000C2;
	Fri,  4 Dec 2026 12:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388672;
	bh=p8Xdpb7QAq2QnMkN3mpHHRggWMEuMXC1Vazu1dxaNpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGhxsQuaeYMHVLRSAeLMSPCKpn8kwyQI8ojS69WxV5haQwSYDLNH27nxNnCZsdN9J
	 PX16l0KiSy0Q9AmsVJHj1hEfWrI6lFJtgg3sN8MMAAtP1WRusPCdXFaT6gNgjkzN2u
	 DWtxgypW3/cqpuaOiEJveE0Yy4sdYcp0obTy/3+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jerome Mohm <jrmmhm.kernel@eldare.de>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0707/1059] vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore
Date: Fri,  4 Dec 2026 19:03:58 +0900
Message-ID: <20261204100702.289853333@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Jerome Mohm <jrmmhm.kernel@eldare.de>

[ Upstream commit 2a24ba1694f14299fbde3fa107e5d56629f2f8b6 ]

virtio_vsock_vqs_del() frees the virtqueues but leaves vsock->vqs[]
pointing at them. If virtio_vsock_restore() then fails, the driver
stays bound with a dangling vqs[], and the next freeze or unbind
passes a freed virtqueue to virtqueue_detach_unused_buf():

  BUG: KASAN: slab-use-after-free in virtqueue_detach_unused_buf
   virtio_vsock_vqs_del (net/vmw_vsock/virtio_transport.c:785)
   virtio_vsock_remove
  Freed by task ...:
   vp_del_vqs
   virtio_vsock_freeze

Clear vqs[] after del_vqs() and when virtio_find_vqs() fails. Return
early from virtio_vsock_vqs_del() when vqs[] is empty: the detach
loops would pass NULL to virtqueue_detach_unused_buf(), and a second
del_vqs() would free virtio-mmio's IRQ again, which only WARNs in
free_irq() ("Trying to free already-free IRQ").

Found with the help of Anthropic's Claude and reproduced on virtio-pci
and virtio-mmio by failing the restore with failslab, without other
kernel changes; the virtio-mmio WARN was found by the netdev Sashiko
review and reproduced with v1 of this patch. With this patch neither
report appears on virtio-pci or virtio-mmio guests, and the vsock
vmtest.sh single-VM tests pass. A find_vqs() failure after some
virtqueues were set up was not exercised.

Fixes: bd50c5dc182b ("vsock/virtio: add support for device suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Link: https://patch.msgid.link/20261109-vsock-restore-uaf-send-v4-1-1df8dfb5d5de@eldare.de
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adapted the virtio_find_vqs() call context, which here takes separate callbacks and names arrays instead of a vqs_info array. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/vmw_vsock/virtio_transport.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
index b4b09d0b04325..433e77db6d2be 100644
--- a/net/vmw_vsock/virtio_transport.c
+++ b/net/vmw_vsock/virtio_transport.c
@@ -559,8 +559,10 @@ static int virtio_vsock_vqs_init(struct virtio_vsock *vsock)
 
 	ret = virtio_find_vqs(vdev, VSOCK_VQ_MAX, vsock->vqs, callbacks, names,
 			      NULL);
-	if (ret < 0)
+	if (ret < 0) {
+		memset(vsock->vqs, 0, sizeof(vsock->vqs));
 		return ret;
+	}
 
 	virtio_vsock_update_guest_cid(vsock);
 
@@ -621,11 +623,19 @@ static void virtio_vsock_vqs_del(struct virtio_vsock *vsock)
 	vsock->event_run = false;
 	mutex_unlock(&vsock->event_lock);
 
+	virtio_vsock_skb_queue_purge(&vsock->send_pkt_queue);
+
 	/* Flush all device writes and interrupts, device will not use any
 	 * more buffers.
 	 */
 	virtio_reset_device(vdev);
 
+	/* After a failed restore no virtqueues are live, and a second
+	 * del_vqs() would free virtio-mmio's IRQ again (a WARN in free_irq()).
+	 */
+	if (!vsock->vqs[VSOCK_VQ_RX])
+		return;
+
 	mutex_lock(&vsock->rx_lock);
 	while ((skb = virtqueue_detach_unused_buf(vsock->vqs[VSOCK_VQ_RX])))
 		kfree_skb(skb);
@@ -636,10 +646,10 @@ static void virtio_vsock_vqs_del(struct virtio_vsock *vsock)
 		kfree_skb(skb);
 	mutex_unlock(&vsock->tx_lock);
 
-	virtio_vsock_skb_queue_purge(&vsock->send_pkt_queue);
-
 	/* Delete virtqueues and flush outstanding callbacks if any */
 	vdev->config->del_vqs(vdev);
+
+	memset(vsock->vqs, 0, sizeof(vsock->vqs));
 }
 
 static int virtio_vsock_probe(struct virtio_device *vdev)
-- 
2.53.0



