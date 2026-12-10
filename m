Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911197;
	b=Rwb57u6mKZdZgObpFLfyNJl+cnG8kf3EVr0WFAFU3ILEaGir+3lZtec33pPuNtJkpaaF
	 5TjCx8Ed4Hi/xpm2qXXl2Ley2mQMqFf7XtChSWZl22riHoduUahtz5aRcR8ecDiXYRlh2
	 2/gTPN8cXwGd2GUCKJNBea8vPkq4kkf8TQWVhGIHxqgoDjq/XJElr+hXEThtiLKK7kv7A
	 4biW17kgpW7D7xC/GpaC15vtSd/eU0kB7Jcs7t8jxQ+JL2qbm0iMEo+bofk7sUFK6xw3c
	 sjJk0bSt0mZSaeAuvnIZFY7ujt9GvH7dVtGbw9FmvdHqNsmRRqxAPbJYPO5l2psiYcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=evuh9QL07Hy45QOgy6NpUJMorhmIe/nhc7RuLptly0o=;
	b=OqVhGAD65/Wcw1g4Wfao9fqumstYoavlyF20KDhv2dSsLlObdqoDi3IVjlWGCLK/8C23
	 wDKcFM3CKdCEvTXukcTOAfcVbE/Goy38TvMgqdj7gYjrHezgzd463XpWIGvVOJLDcVFtk
	 g+rnqaGFNcXGoAePlSnJIoCKnUwHME1RPKPH1KTYv/WNkD84oGycW3TNvBPZIU7WsrZqH
	 qg/SArzg86gdRymdTbMhMrZT7FibtxsL40J72TvPDJ8unG8LAtnuxI56+s9LdEXdpPWya
	 BjMSvXE/AIHcJQW4N5Ou/L9v8DE/wQ9lJZOgn3kcJEUd3oe6soEAviEDUelYL3LzBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SIoX2/mq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F41606A68B;
	Thu, 10 Dec 2026 13:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SIoX2/mq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1FE1F00A1C;
	Thu, 10 Dec 2026 13:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911197;
	bh=evuh9QL07Hy45QOgy6NpUJMorhmIe/nhc7RuLptly0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SIoX2/mqiqIS3riMagaealkzpF2E3mc7a5uBFYfACF9qLeAN3lnt0a+ZRouzqDIwk
	 NjJ9hb/zvvwZrWZDwzKlbY3kGqCgDrf0UbYoDH99OeDjfzDmKKwVwSZJ5a/Xrojhsu
	 5Ud6be8BvVKpi5jXthVfWV5muNofzsa/b/qDziNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH 7.3 382/509] xen-netback: reset the hash configuration when the control ring goes away
Date: Thu, 10 Dec 2026 14:38:49 +0100
Message-ID: <20261210134033.484994350@linuxfoundation.org>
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


