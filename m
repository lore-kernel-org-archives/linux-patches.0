Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913366;
	b=WDWhDbPjQDpb9Iz1SopqUquZ+/+socRXMP8c16zocnnlcJwrX32g1qI1++xC62cJXxHA
	 cvhqV9ZH4urvE955oY0y3hibaIcR8kuY4GeHPWFrTkBv1nwOON7+Daj7HmngbBtaCch/W
	 N43/r1k2BlaKRh2qbfQUBFNO2r6NyOgM3fC783gAdP+gF45T5IRYonq2nLA/aJ0+Y6SJR
	 dqzPj3Z/6MqPM5o9Air4RiTpkc8u87NFpRAlbVOuGKcrsp86aXOZl7O8VjR/Kq8AeRPtp
	 ZKqlvQcAe7rVhlAq+iABF1061F5xZ0NfYT3fPUNg4cKxs9b5JMVnxX/FfMRh511q78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FX0/jAUZZH1AccO4wi1U5MpmyXvF6PfDVOlfhk0Evtc=;
	b=l2RegpgUQ+Q9IB8QMHDXseJwWeWNZIaKXsk2l1q32mwviophrEFjnw9i41Zt4ltbBEQP
	 dUYSsJ8TxKSMLsqOuqlO759YHaTcXAQLE2zwHZ+sTOVvN4YPiVlCSK2c2ueZwoxdKdi/S
	 l7kOfz5g2OmHVOSoL9qnUP61+wfmedmAeiVgf3mi8VTf3f6G7ZKYmq09DG0sS8r8Ha1lb
	 levY4EB1j4NZfEekGLLUVh1y8YtwMOu1kR6tmtJwS0Xe5mTjJFtMyUVTsuYGkTasKK4dX
	 T4UjyFl3qQXWgB9j1oSMM58jZ6xkWaZqQ97SBkNCfiu/GA1gtzD3toQbZP+aqPMUfwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=okzl9ZZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B54606A325;
	Thu, 10 Dec 2026 14:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=okzl9ZZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60CA1F00A14;
	Thu, 10 Dec 2026 14:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913366;
	bh=FX0/jAUZZH1AccO4wi1U5MpmyXvF6PfDVOlfhk0Evtc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=okzl9ZZDyz3UgCTA7NTiMI4HXlRX9EVglZTId+BhxIoud7Kk/tLI7V8nGSV/O5jaB
	 WruMgbzWQb6vwIPrfxkmeY1pZ8Ig0dM4Qmfkb7QPt9HoFbNKx5cPIdgt5C4T7EB16G
	 HgRK/s+m3ZYCPNOnLGsOtEp+cMNvlWRYFAIOtrd8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH 6.18 470/588] xen-netback: reset the hash configuration when the control ring goes away
Date: Thu, 10 Dec 2026 14:39:02 +0100
Message-ID: <20261210134043.877332454@linuxfoundation.org>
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
@@ -818,9 +818,9 @@ void xenvif_disconnect_data(struct xenvi
 void xenvif_disconnect_ctrl(struct xenvif *vif)
 {
 	if (vif->ctrl_irq) {
-		xenvif_deinit_hash(vif);
 		unbind_from_irqhandler(vif->ctrl_irq, vif);
 		vif->ctrl_irq = 0;
+		xenvif_deinit_hash(vif);
 	}
 
 	if (vif->ctrl.sring) {


