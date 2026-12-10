Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913358;
	b=MShEkn2p/ej9ZrXsDcwX4ATLuTIX1NVaOhxIPzwofngnBhNgOnvzI/LsuTRD9JdGyx2E
	 1nuzmCkaJwhJ9d3Gs5raFuNJkaNOWWAxO+VW0qqYFWvue2ZQZkdqEf3wMmJPB6Nyq0ioe
	 j2Vq8Z8q7Z1EUSFvdWTt7Nf/NZAyAGXIDaL97O4Z98znpW1hKRpGsP4bHxnHXiCIs5Zom
	 y+Zehrrv/vaS3AkOoMFC/s4PwfEAFbxAd3d/gie+ruhYowhQc+DGRR8xTk24XDInd1gqz
	 ORdpgBfXFnCJCOIOAOa6To8Xk6DBQBji/e5pDPoFYIt0NtBJtU18EkK2JV0pcbBEREg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SJdSPy7TrrLPBD7mM/y7izIoFYdrwwOzHlkbc5QGuZ4=;
	b=qnoO83+CfituUFeihXzhdfSEAdUJheTIIC22MbzaO2zSlQE7S60U8Twa4M/a/+oWijoV
	 LnZGE6EbY4EpU0mRfa2pJ/ZxvnMP7VDXkBrORJSpIx08N2IFc2xvWuwf62ofyMU9xAEZS
	 j9vqQ7W8PPgJwmMK8/7xOKjzGDoVR/IWNKa2I39cukV2duR5sXe/+7n+QGu0ulhUztPH9
	 OdjxAegf39i/pA13oewpWs1zAabEgXQ1mCiDIIBXvgYA98n7jc+G8X1pC2A8hVfqKy2WM
	 bb7Xq11pJiwWGx9NJPw2jPX+bEWyuz6+5Ku0YHxDTpoKqynsP+JHNmtZQ3xXG/3Na8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUesFBDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C2A606A69E;
	Thu, 10 Dec 2026 14:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUesFBDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798171F00A17;
	Thu, 10 Dec 2026 14:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913358;
	bh=SJdSPy7TrrLPBD7mM/y7izIoFYdrwwOzHlkbc5QGuZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aUesFBDVo2DLuyohcHTPYRIpxDtnyEtMih2CKEEqDwCP/nwMo0U/9/Jmu/p80m8U4
	 zOeO00mjOa+UGHIQvnDo+ZzyM4XLEM9E5QgO40e4g3b197xZkUmIB/P3rnV9EvjzsF
	 1mMw3KnZeYPuSKya7mA8vaev9LN/syOxwEUyi2vI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>
Subject: [PATCH 6.18 467/588] xen/blkback: avoid freeing xenbus-device before end of use
Date: Thu, 10 Dec 2026 14:38:59 +0100
Message-ID: <20261210134043.795366120@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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


