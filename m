Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385905;
	b=UuV7pGy5rpgoPeN3tXS6lxOsz/t3lzwuQB5Ib8cVBJZBNnzBn2D8fTLbBGmqEL/dqs8z
	 6L99mx30X1B31jsFfW1dd5ylJmIPzKa5+AQ2L3uV2FHSV2tQN96/RIAI1DOVg8/qR7mS1
	 mxJUnzJ2v07jCzfi2uvfh6YedL3XDwCypCGGk/fFcw8fopT0PfZ1DGURuSk99Wo/FNP2H
	 p+FOpz0fOeD0eVOToZclTYLMQgGxtyX0LdQdyQpI8lWrl899ggQonP+BJ5idz414u1QQF
	 M/fU8jpxjkngJmXh876/+YVEAdaG4ptujSGXvldgWwybL4BLN8gplSS631InyN8Knnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmuupjg9D9l9yvAw/LrAmiR6ghoM30ZQjS7j85ESdl0=;
	b=aK8CffBhAIdyM/UFYjFjLIN5pG1JKHPsgqS2D+P1HNEbMVG6tu8RMKObrGvU9SIYZ66d
	 fMvDgYu/DWikFGXoDCbzpks87iedRC4xJRBFal6dMd12BzKfmkHR6P4D5vrkIuV0LnrzT
	 VsF53ocsrQ8CEORfAsWwv6x6iqLE9SUWH8izejtDUGNu+KG6c3Eo805W3EKnpcwUsYl1m
	 fcM/+KRS42N0R9fjrhZhuVMMIwU8kG9DFDURM3YhVo0etrXEJKVcXHO0c0xPYPSsW0HE0
	 JSRa5lhUdjR/teZF7rF9jc35JRm4vVMrJZ0yzjNg1NM4EceA6SFWf7ifRp5zrqspdbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LDNngO9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5845A606A332;
	Fri,  4 Dec 2026 12:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LDNngO9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992CC1F0092C;
	Fri,  4 Dec 2026 12:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385905;
	bh=vmuupjg9D9l9yvAw/LrAmiR6ghoM30ZQjS7j85ESdl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LDNngO9Xw3ZGzUosfNhTDPxh8z8STCXidiEQL6ecer1a9xB+qUOpfD7AVJjcTPg+e
	 EMVis5109T4n4egN0BAWOSnAjKZtR7QZDGgFpxOP9mUIdxnY8xdHDSDrDYJp3MgQtL
	 tShwR7nLWHMCFa61GM9FKKxR8EcmRi8/YBJWH/zU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jerome Mohm <jrmmhm.kernel@eldare.de>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0741/1167] vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore
Date: Fri,  4 Dec 2026 19:02:48 +0900
Message-ID: <20261204100721.369010980@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
[ sashal: adjusted the virtio_find_vqs() hunk context, keeping the old callbacks/names call and omitting the rx_buf_nr and queued_replies resets that this tree lacks, while applying the same braces and memset. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/vmw_vsock/virtio_transport.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
index 1fc8025bfb06d..15b5a918918b6 100644
--- a/net/vmw_vsock/virtio_transport.c
+++ b/net/vmw_vsock/virtio_transport.c
@@ -562,8 +562,10 @@ static int virtio_vsock_vqs_init(struct virtio_vsock *vsock)
 
 	ret = virtio_find_vqs(vdev, VSOCK_VQ_MAX, vsock->vqs, callbacks, names,
 			      NULL);
-	if (ret < 0)
+	if (ret < 0) {
+		memset(vsock->vqs, 0, sizeof(vsock->vqs));
 		return ret;
+	}
 
 	virtio_vsock_update_guest_cid(vsock);
 
@@ -624,11 +626,19 @@ static void virtio_vsock_vqs_del(struct virtio_vsock *vsock)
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
@@ -639,10 +649,10 @@ static void virtio_vsock_vqs_del(struct virtio_vsock *vsock)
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



