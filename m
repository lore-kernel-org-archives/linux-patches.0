Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915154;
	b=pbpkL7acwyUvCX42A6ij6jX0VAOlgYf+hJJdxgw8mMvjBSuM78phAFNy9Bv6F0wlLKmU
	 B2ZpstQ2QJiP8jl3JBvYTcuhKy0E4g7eS6KfSjvQmnWvuL8dsTJWWXnjmeakmGbT+yGml
	 /ArSmRWZ2KWxh4/z6RSqfxaM366HU0OJ8OQVPhmb73ThXSM3No+IRCu+uyoOJ3eqQukLj
	 11y+xv1Vd5jJXSNJe6LUnp4NwHxN7ReKdYGxjuPsVy3AhxMCDJNu4sSJHmLo4pLxNz1C+
	 Fkjtx++iQarmqy7TCJTJH8GP5YT0OhPiRDKGuR6q9LjQtkcWOlu0oIn/WCumsbLMoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BB84jDocYrtau0UBnNv3kCObFJwE1LOko3/rpH4hPW0=;
	b=IcPtDJ/LlVX+ma77boKR16Ta8zESQtSFJ8wlGrdZ/DW0+7KXLURTQO2ZN4mljn9D2TwF
	 9y7jVA3cXdJZa39VpYLjiuNOu0Jrf2uJaoGmbgqoF32dbCBzd3CRBTmGtOdXaD7FeipKl
	 M+Iu76WWMZoVv2tlXmPZDpYScBCN/jvW40/tYZTWTyzpBv2A7Ieqlk1wwmw7tF6xNRRxf
	 pjbBcDlqIzTMR5YDzHfLF7uJQRF7Idij2lBV2fob3CdHjd4fU1hw/ehqoxxSMucI8uhli
	 g/kls9SbkOPuRe8O5vp/WpNvt9YclHcoHRkli5FEUPGiuRtFAReRye5v0/CsvCui1gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u0Hc7Dn2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B4A606A31A;
	Thu, 10 Dec 2026 15:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u0Hc7Dn2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC6B1F0092B;
	Thu, 10 Dec 2026 15:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915154;
	bh=BB84jDocYrtau0UBnNv3kCObFJwE1LOko3/rpH4hPW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u0Hc7Dn2qJF4qz2+3kt6b/LWC3pr8/S20vsZ2W9b3E3FX5X+XL3MUOw/NDT1RISRy
	 vXFhf+n5TeRLTXimdBObms2z5/p0ukD1RJzSe5eHz04xfLbu/8qmrK/my3B5zVsdJ0
	 ca2dEbN9wVY4i2c8JSpmC6lvNbcDTsAFJ+1EuvWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH 6.12 523/592] xen-netback: reset the hash configuration when the control ring goes away
Date: Thu, 10 Dec 2026 14:39:54 +0100
Message-ID: <20261210134045.476308408@linuxfoundation.org>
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


