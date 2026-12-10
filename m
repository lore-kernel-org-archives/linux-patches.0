Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918034;
	b=um9xwFcuVDpjZGYZ8fR6GFszLr0cR6dJAo5H3iUFHmwnng1WwL4q6mofgMLJPeXeF5wl
	 7Xgg3X13kwYud31nZsbSfKiAFz35g47XZdqD5Rtky8U3oDilKfuws4r6sIpgSXLb41r+w
	 6G997GDbKSP6lpccyX0Vq9V/9wQgIPPTvmWWP8WREZUv1AxFGXvMEgse1/JRtZHHL8tiB
	 QvfSIxD84ba6lBZZCRdsVUHCocp7eEf7S1QXMR4eoLYsApbPLlT7jejU3zUAPw+WVAuHk
	 D8ajFbg88oF8zipw6VSnrnq2qt1Vn23I/Q0SPTZu9A/Uf2+0dqFUC0BVpZkNWoZaerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=59C5kDR9XkLkXHQTXwLqVWpGwxIzNkbLfYmJngSnPtU=;
	b=sPCzpHiGlk0T5uQHs/vLCLpnXZFbpTohnmEbGDa9LIwWbiD6Wg+d/MOEwPxbLpXk8Emq
	 3XYoGUuz+xSOBYk+ibk53ZPJOs7qK43PGf40EozP5u3KqjxIzzU7plxCAqplzWD99PBGS
	 8h0OMsB2DtqD/kfFqRJ6ml0E5BwLKw3D0daDfUX26zOWfgukytqrZ3EnCrgE92D8lWlhB
	 LDA5XUDBSxCZZ7BsWRaITAqJ9MyOdaNhAaPpgjuht9ptjf0dw/EuueEGztj9bE68xT649
	 phF308tPjFXVG2jvZd05VyQwsyuIYCwqMOgCjeiwYRjVBTmLRRZ+DLAUpDjhLA/OU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xHaxxQRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CAD606A325;
	Thu, 10 Dec 2026 15:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xHaxxQRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52DD81F00A1A;
	Thu, 10 Dec 2026 15:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918033;
	bh=59C5kDR9XkLkXHQTXwLqVWpGwxIzNkbLfYmJngSnPtU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xHaxxQRhG7y7TNUKRMTxWFhBaXTc2auxsQUBwUoE4xlPr5ikrD3ZQfuAAh7hTZ6Vx
	 almuXDLkFMZr2lX/BJXXiJNbUC5iBr7xhYe58tDOsRFvRYtJwJEA+WCnvxYSJVAX0W
	 WPr0c4kCQ/lTnyHBLFDdO1EqAzcb1wAZdLzu/3lg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH 6.1 402/443] xen-netback: reset the hash configuration when the control ring goes away
Date: Thu, 10 Dec 2026 14:40:05 +0100
Message-ID: <20261210134030.753126949@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Jiwoo Kim <arpe1618@gmail.com>

commit d369d8cad458e6d1cc66b92a3f9e03c7286b7b45 upstream.

The hash configuration (algorithm, hash types, key and mapping size) is
set up by the frontend through the control ring, but it is kept when the
control ring is disconnected. xenvif_disconnect_ctrl() only flushes the
hash cache, and only if a control ring was connected.

Whether to provide a control ring is up to the frontend on every
connection: connect_ctrl_ring() simply skips it when the frontend has
not published "ctrl-ring-ref". If the frontend connects again without a
control ring and with more than one queue, xenvif_select_queue() keeps
hashing packets with the old algorithm and hash types and populates the
hash cache. Nothing flushes the cache when that connection goes away,
because there is no control ring. When the frontend later connects with
a control ring again, xenvif_init_hash() finds a non-empty cache and
hits BUG_ON(vif->hash.cache.count).

The configuration has outlived the control ring since the control
protocol was added. Commit c0fcded2e687 ("xen-netback: only
deinitialized hash if it was initialized") made the flush conditional on
a connected control ring, and commit a2288d4e3559 ("xen-netback: don't
populate the hash cache on XenBus disconnect") added the BUG_ON() that
now fires. With the stale algorithm, the backend also keeps passing hash
values to a frontend that has not enabled hashing on the new connection.

Reset the hash configuration in xenvif_deinit_hash(), right after the
cache has been flushed. In xenvif_disconnect_ctrl(), unbind the control
interrupt before calling xenvif_deinit_hash(), so that no control
request still being handled can set the configuration again. A
connection without a control ring then no longer hashes packets into
the cache, and the cache is empty when the next control ring is
connected.

This is XSA-547.

Fixes: 40d8abdee806 ("xen-netback: add control protocol implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
Reviewed-by: Juergen Gross <jgross@suse.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/xen-netback/hash.c      |   10 ++++++++++
 drivers/net/xen-netback/interface.c |    2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

--- a/drivers/net/xen-netback/hash.c
+++ b/drivers/net/xen-netback/hash.c
@@ -464,4 +464,14 @@ void xenvif_init_hash(struct xenvif *vif
 void xenvif_deinit_hash(struct xenvif *vif)
 {
 	xenvif_flush_hash(vif);
+
+	/* The hash configuration was set up through the control ring that
+	 * is going away. Reset it, so that a later connection without a
+	 * control ring does not keep hashing packets into the hash cache,
+	 * which is only flushed when a control ring is disconnected.
+	 */
+	vif->hash.alg = XEN_NETIF_CTRL_HASH_ALGORITHM_NONE;
+	vif->hash.flags = 0;
+	memset(vif->hash.key, 0, sizeof(vif->hash.key));
+	vif->hash.size = 0;
 }
--- a/drivers/net/xen-netback/interface.c
+++ b/drivers/net/xen-netback/interface.c
@@ -816,9 +816,9 @@ void xenvif_disconnect_data(struct xenvi
 void xenvif_disconnect_ctrl(struct xenvif *vif)
 {
 	if (vif->ctrl_irq) {
-		xenvif_deinit_hash(vif);
 		unbind_from_irqhandler(vif->ctrl_irq, vif);
 		vif->ctrl_irq = 0;
+		xenvif_deinit_hash(vif);
 	}
 
 	if (vif->ctrl.sring) {


