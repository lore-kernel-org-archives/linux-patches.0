Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918025;
	b=WNgvf+RWsHDYb+BalGZWHEiO5KCAbyvXiri7ihgWeLtejYiKk+ajwH/1QLZOe7gUeztu
	 Cd6NGSxoidlzbfOWd5ey8s1Cn45rgZGtKFMTgoWns7xN6guMuofyz+bLyR77E+ycvWBTo
	 VrO8xKdoI4BcdPRsRMoELic3lsJt+L5kUozdudtA5novtgtMp1VnO7C3IZiBqeiTcEN96
	 k+0buIRC2NAQX6rbO2iUld/6c/KMTElMWPSHg/rcY4BFXBdbsUGIKPBvX2GHqdGc6/NCt
	 r4fD4KYix6IrL4PdmVqkP7FT/lPf94fvb9+1WYlDbstzwPfTbsvq9wdgM9tNeCx6wMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m31yWr/WKJtTb5x5j8/h9TuOsTw7XM8IYYSKierV0qk=;
	b=Z2vjxltXvqAbP1iQ+0vqUgfmfTuETg/bqqV1hxkb0sOVfL825++jRbTXVrTN1nJHbC2E
	 cBDtxLah7G5atAkeqbq3Ern1Kluqx5UnV8zzdlnFeEyGlW/8AluxKmsq9zZ6MWhH0sME4
	 RZGt1N9K45FRiYxyWQz/NYwUzmn91XhbwQcVexHeqETRW9DjQV6K4J42fHLCP2JOCaBF9
	 U70ewPD8OnaKdttcdp2oXJbBy6BAWZrBdjqihQUInqhmPEuRzUEZfUp0ks8OkgA9uDUYf
	 Sudrjpl3pVdXZkeIyNuEnuJR/0U0pUZlSAfJbP61r6f7gfTa6T2y9qGNqctQrtRm6yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HzVa9b3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3160606A325;
	Thu, 10 Dec 2026 15:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HzVa9b3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42781F0092B;
	Thu, 10 Dec 2026 15:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918025;
	bh=m31yWr/WKJtTb5x5j8/h9TuOsTw7XM8IYYSKierV0qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HzVa9b3ylWCB+sx6lMemMVgrWumx7yIEFKPJ705sPAF0PzwfL02T6VM0zpgoVO4re
	 ieeAczKHcq98kYcGRmpfiw3w48hyd8L2NQtVZoVFGE+V7Kj1uFYT21eUSADj37PVAw
	 YajCrQgQUdWaxIpOyaxwFkXkxAXqrV3lUEKwLFzg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>
Subject: [PATCH 6.1 399/443] xen/blkback: avoid freeing xenbus-device before end of use
Date: Thu, 10 Dec 2026 14:40:02 +0100
Message-ID: <20261210134030.677698973@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Juergen Gross <jgross@suse.com>

commit 9a4a429a9682a019397fe138615ea4aa99c6203b upstream.

The struct xen_blkif memory is freed by xen_blkif_free() via a worker
thread. xen_blkif_free() calls xen_blkif_disconnect(), which might
use the xenbus-device.

Avoid to free the xenbus-device before xen_blkif_free() is being
called by letting connect_ring() take a reference to the device and
drop that reference in xen_blkif_disconnect().

This is part of XSA-544.

Fixes: 814d04e7dfc4 ("xen-blkback: defer freeing blkif to avoid blocking xenwatch")
Signed-off-by: Juergen Gross <jgross@suse.com>
Acked-by: Roger Pau Monné <roger@xenproject.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/block/xen-blkback/xenbus.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/block/xen-blkback/xenbus.c
+++ b/drivers/block/xen-blkback/xenbus.c
@@ -25,6 +25,7 @@ struct backend_info {
 	unsigned		major;
 	unsigned		minor;
 	char			*mode;
+	bool			device_ref;
 };
 
 static struct kmem_cache *xen_blkif_cachep;
@@ -340,6 +341,11 @@ static int xen_blkif_disconnect(struct x
 	if (busy)
 		return -EBUSY;
 
+	if (blkif->be->device_ref) {
+		put_device(&blkif->be->dev->dev);
+		blkif->be->device_ref = false;
+	}
+
 	blkif->nr_ring_pages = 0;
 	/*
 	 * blkif->rings was allocated in connect_ring, so we should free it in
@@ -1085,6 +1091,9 @@ static int connect_ring(struct backend_i
 
 	pr_debug("%s %s\n", __func__, dev->otherend);
 
+	be->device_ref = true;
+	get_device(&dev->dev);
+
 	blkif->blk_protocol = BLKIF_PROTOCOL_DEFAULT;
 	err = xenbus_scanf(XBT_NIL, dev->otherend, "protocol",
 			   "%63s", protocol);


