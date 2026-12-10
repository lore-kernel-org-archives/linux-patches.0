Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915255;
	b=5tdLGDVP/YcDQLQGXMXYZVM/aCIKmoAgcRTH2Zt0Kuj84tL5zPAMntFVXHdEHdvNXq/i
	 syL1wFsXIVnqNuH1saT9qwM9CfSAlWpSX7R/kY95xX3rF1wperc4MrCgk6ozt/8CsjyYw
	 PUsOo0OL+nhzObCaAiCvEjO1X7SptaX+hSDb3xbWKT0r3oz1cBM4CAo4CfxNMqMAlTXOP
	 6pD3SM3CbZQnp2HUMQ3MAfNBmTozcXuzMWBz6R5nntHZJkkEuoq+B1OAgulSAXlP5j0+H
	 RfaVaaedLFJ5BEtMINgFWt95qp1V2ENt0/cq6+n4r/eOn7eeMy/G++GF44Vmh8tH62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SmN7vStgcWcCe66f3pSOwcsbtrrPlKosvjSgft2V0Sk=;
	b=IZM2ac1F+VuuRqzgcPnWNK+Qtww9/dm8lUUQ5ZiV+WH7rgotJrp+CtMrOB76xrS8/1ah
	 kD4eVnJlkCcTKQ4o7jsO1nOl8+r2skeHkQrvQYZUM0/nH6BUyT6sY6oz6zPc5g/PZVF0i
	 SIfreHxHuLuK0MZQ9Mei4H167n/7mNo63LTA4VZOchd/HNyK0DNyOwERxT7XoRI7SuYv8
	 IQIiUyuRIS5J2tAgO+KBsoC2V8HNWK+9WmcvwalX2lAqmDmRvxV9W4RX4GDbQo1e8KbPL
	 rAJAjm+zEJ3iJCqdCXqwIBn5UpH6Z19xRhQx6T6AGo9qT2HOlNN4I4dmcHpvwNcx7rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mz2JuL8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EC1606A31A;
	Thu, 10 Dec 2026 15:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mz2JuL8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6208F1F00936;
	Thu, 10 Dec 2026 15:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915254;
	bh=SmN7vStgcWcCe66f3pSOwcsbtrrPlKosvjSgft2V0Sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mz2JuL8/5jPWaokeXiRKv6q6kWFk9lkB/m7mA9WrTHC36HTcGEM2BiomVz7VcnpE4
	 rNxmAWrERfkCcsqqZVEHMcsVSiYgQgFUbg8449kZy/nr+GLeeJ7J/A/bOAQB998c+i
	 SVCmzCLewnkYQmGPRXLqPGjCDFGy4tVUYKFO7jaA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>
Subject: [PATCH 6.12 520/592] xen/blkback: avoid freeing xenbus-device before end of use
Date: Thu, 10 Dec 2026 14:39:51 +0100
Message-ID: <20261210134045.402912853@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1086,6 +1092,9 @@ static int connect_ring(struct backend_i
 
 	pr_debug("%s %s\n", __func__, dev->otherend);
 
+	be->device_ref = true;
+	get_device(&dev->dev);
+
 	blkif->blk_protocol = BLKIF_PROTOCOL_DEFAULT;
 	err = xenbus_scanf(XBT_NIL, dev->otherend, "protocol",
 			   "%63s", protocol);


