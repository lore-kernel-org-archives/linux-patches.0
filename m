Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916639;
	b=kjFIOO9TFyc3qjLdGc6RKSn0BI9ZgT4DSt1OavGOgUsiRXK1ASkJTepMC10Q1LJQq9HV
	 OhSMbDDK2OnHxKCSYzhtqbJENbzcw0eM+dPyBNh34vuUhWy0GWhsTLp/9msOjUUDGdlL8
	 hJrrDtDZkyRp38EQ709f8BK/HGxGDAcV5yORVsN/lqxStpEuqacWyreE3pS3Nj0pG3SFl
	 s2VKELEBKBMT3Bjiq5fCxQ1Jh63stglg92pzdcofYvhF3PNgqrH7gKgag1+/S6dZ0OIuC
	 MgFN0RP7DGuHiCaSmeQJvMThgCG32ov2xH++fc1m/bXhjwEwhG5lQUtgtjOIfh5zZOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OnaIZTzUE88HHTn5oq4Gz6MPWne44aXI8vuxhPRA95I=;
	b=rvBu0PrxYcVK610J4N5H4nnztSwwwQd2aIbESEjuR9xZKXaBBxrNbqt043D44VdE/o2V
	 Kj+vZgxPwhktw7LQRcnIZjOoEK1c3H1hmD3nF3EkhCLKk5wi8TCE3N8t3aV06oBRnYdiZ
	 plL+3tuQ0fX63eoi/8wVeteaiN+QGp7BjHKJ35HM6tDjCf9oGTrGEtpcPfpM5q58X23IB
	 tZHyRZH+cHMHuDEwvMV6n4i89h6Bdubu4d+u8KWWjuuPp2qZRCKVGKvu656uXBo7fpVtK
	 UGk3z9k9rizeSvUjaPDNwzjQ3h5gz/SRYz2Psm34fQFGRjO+e2txyfBBcGgFRDPE/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZQLPGBAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64211606A31D;
	Thu, 10 Dec 2026 15:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZQLPGBAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733CD1F0092B;
	Thu, 10 Dec 2026 15:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916639;
	bh=OnaIZTzUE88HHTn5oq4Gz6MPWne44aXI8vuxhPRA95I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQLPGBAosr01vdufPyOw9PT3gFo8XHc6YVBpIKCiZ+D5/t14Yh3aaZp8jM5IkRF6n
	 BdbSIyr8/Kty1lkcNE8OnfB9JEXNY6HQSPH7VvVpF6upPsChXJXGx2q0ZhzIJNP0/5
	 /sEUJZ5mVsHB9mri2yWLL3SUwe/V8/rX7FE9VZXM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>
Subject: [PATCH 6.6 447/502] xen/blkback: avoid freeing xenbus-device before end of use
Date: Thu, 10 Dec 2026 14:39:55 +0100
Message-ID: <20261210134034.970975294@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


