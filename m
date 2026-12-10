Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911188;
	b=B/5Rwv9C2ZHnaTJtZdkc+qBvuwaobxmcZALUyMrZ5yxfWyveowuw2ttkZyNglTZPYFzd
	 3QCvVUZM2s3vn5ctyjE+qs+q+f+55cdPaI+nQBvwnxaFzfE1AZMyy5J5vgJRMxPj/DYRa
	 M+nx8Av48O/hjFCBKTgx07jHmTyfXmQ3iHQXlegrfUXWKTs+i+4NrwGgUHAgQ+KnYE2UJ
	 TUfJiorBgDiUmMQgfz4j3HZiySUZ4cListW3QhNL+v8Q7a27MQTMj1K5THOwwZ/7XbHH1
	 yXFL7k2VboGahMptEZ3s7PFX+j4azhtfbMNM1qJBNJyFQAsmrZYVPJmhtGNIwHnFhiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XBxjo0AE5MoD613lf2dXV2w5QZvPQ+X5/N2wyzP0FvE=;
	b=ff15pNB8zd/X0kMNGs0MlXB76d084Riry+FFqnMLT3p27NtFJSuIlbF8pM4y7i00aI+M
	 FnyS4tdVGLs2rOQYOOCb+CNr05RaFSUdT7oL8EOq0+wQVDIeri+wDmqTvz8n7KiQ/o1e3
	 TrDpOb40+oAiydKZq5Skm2qaRTOHfWNgp0FpVKKdjuJMa2/g3MfDmQ8aq23X6VVoHRuEX
	 ca96e/tMh9cTOLU20tSz1QTiHbDxFgxcjdy5sRwWzpW07UX2eT2kT5OZ6l9jeYC91eWAG
	 ijtMpYvtREi0/RMFozpgRAyNuAvIPmvATK4TRJTQTVLAgXGeg3UD11vO3L5/LJi//Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GzluLS+D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FC8606A31D;
	Thu, 10 Dec 2026 13:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GzluLS+D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0031F0092B;
	Thu, 10 Dec 2026 13:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911188;
	bh=XBxjo0AE5MoD613lf2dXV2w5QZvPQ+X5/N2wyzP0FvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GzluLS+Dw8iglAJS4GuEPcdASvDTi3unABLklbNBrfs7+G3wrVakUwCJYjVdkQ8CG
	 9f4xN1yZKNDbkLUuJlbPVdYH6tLw/ZJzMbTajAPe+BS35y58EPNhq7mQ4opAkkBvff
	 JhzoFXR7ek9JYeBO3aVfbqQcrVHbWX0zsx9KdO2M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>
Subject: [PATCH 7.3 379/509] xen/blkback: avoid freeing xenbus-device before end of use
Date: Thu, 10 Dec 2026 14:38:46 +0100
Message-ID: <20261210134033.406049544@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1084,6 +1090,9 @@ static int connect_ring(struct backend_i
 
 	pr_debug("%s %s\n", __func__, dev->otherend);
 
+	be->device_ref = true;
+	get_device(&dev->dev);
+
 	blkif->blk_protocol = BLKIF_PROTOCOL_DEFAULT;
 	err = xenbus_scanf(XBT_NIL, dev->otherend, "protocol",
 			   "%63s", protocol);


