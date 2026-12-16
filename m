Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436282;
	b=IC+NxTVFkHcXk0MsyC71mAj4vmdxiJcuXDJtzJkQHy7VB0DoQaISm6pZZ15WMc1kZTp7
	 dFEPkt9UM6/iR4SLLb5tgHhB307qYB/HtbqeJtMaUjUh+XF8QtSkEoQvDj2J9Pjxcr/vW
	 gJtWcWvD3KPSzwtfxtdOz+QeQr0SOAGHYSOzYuXUf/ZhruJMdxMjCmIvY9ypuug9AOvxE
	 ADqtTUlsgZCnJmic/ZeRVfVFBetjtIJrOGnZjwgkvXAb9PhPEM5P+IZDUk8WTlSNSjgGM
	 B5xugWsGCwraKTm07Q2EKXoJn+QRcDh3T68xoMenjVjPANwlybuPZ1g/yPt12kbzmbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jnKf0620Ah7Kl4o4g9T8WDlTfdAJOQ2+puPnGdzrQew=;
	b=ImSEQ17gjkMfWnprr8JCD3g1R/BMITa0DFuW+Q65bP85vQ1ZtYccP2sSUamLpandnQZl
	 vG6QIEYCj9sZkKcuYoXC/F+hFzdEMB5TYstbhTcOYF/ZKVXDLy/Rskkhusq/Ap7W8tu+j
	 309Q2p0KpXiW29pBkh4SJI0GUUnYWvbw3QTltcoyaGQSRtBxBafZgzf3BQH/DdwY+WM4l
	 mq6c1szQWq7B1fi+UW4j18nedO1SF8ZNMvYDKTVhOku55OycHzfR3BWRDMqtzod9i8mQF
	 SDAQ3OD5IiN8J47mkrJzTMmt53zvhqD4GZizHZ1/lfM6cpXV4SpfA4mlX3LSJgKeHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bk+BC+SQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDD7606A320;
	Wed, 16 Dec 2026 15:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bk+BC+SQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8498D1F00936;
	Wed, 16 Dec 2026 15:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436282;
	bh=jnKf0620Ah7Kl4o4g9T8WDlTfdAJOQ2+puPnGdzrQew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bk+BC+SQAOts9CkfkrqNRRsMVqSfbi9lxgJ3xXiyg0T7jwGdl1bZ3LzL3SAempPKi
	 GNIVYQPEZKICtdKGD4i+M3Bnja/Q5/v6q6oUZbLhorbNDy5zh8jZtwFuQenlfEz7fa
	 4cBRT4hpzWwYGNiMRGrEUBQgYOCg2qU/IL6FiNdc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH 7.3 0983/1124] misc: fastrpc: fix NULL rpdev dereference when session alloc fails
Date: Wed, 16 Dec 2026 15:52:04 +0100
Message-ID: <20261216145407.426035998@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>

commit 85f055e32e9fdb2059a281d2898666c442f839b7 upstream.

When a fastrpc client process dies abnormally without closing its file
descriptor, fastrpc_device_release() is never called and the compute-cb
session slot is never freed. The abnormal client death on the DSP side
triggers a glink channel teardown which propagates up through the rpmsg
bus and calls fastrpc_rpmsg_remove().

fastrpc_rpmsg_remove() nulls cctx->rpdev before calling
misc_deregister(). If a concurrent open() enters fastrpc_device_open()
in this window and fastrpc_session_alloc() returns NULL (sessions
exhausted by the leaked slot), the error path dereferences
cctx->rpdev->dev causing a NULL pointer dereference:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : fastrpc_device_open+0x1b8/0x258 [fastrpc]
  Call trace:
   fastrpc_device_open+0x1b8/0x258 [fastrpc] (P)
   misc_open+0xd8/0x1a0

Fix by moving misc_deregister() before rpdev = NULL. misc_open() and
misc_deregister() both take misc_mtx, so misc_deregister() will either
block until fastrpc_device_open() completes or prevent new opens from
entering it entirely.

Fixes: 7c11df42d0c7 ("misc: fastrpc: Fix device_open when no session is available")
Cc: stable@vger.kernel.org
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Fixes: 46248400d81e ("misc: fastrpc: reject new invocations during device removal")
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261127104354.8452-2-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/misc/fastrpc.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2708,6 +2708,12 @@ static void fastrpc_rpmsg_remove(struct
 	struct fastrpc_user *user;
 	unsigned long flags;
 
+	if (cctx->fdevice)
+		misc_deregister(&cctx->fdevice->miscdev);
+
+	if (cctx->secure_fdevice)
+		misc_deregister(&cctx->secure_fdevice->miscdev);
+
 	/* No invocations past this point */
 	spin_lock_irqsave(&cctx->lock, flags);
 	cctx->rpdev = NULL;
@@ -2715,12 +2721,6 @@ static void fastrpc_rpmsg_remove(struct
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	if (cctx->fdevice)
-		misc_deregister(&cctx->fdevice->miscdev);
-
-	if (cctx->secure_fdevice)
-		misc_deregister(&cctx->secure_fdevice->miscdev);
-
 	list_for_each_entry_safe(buf, b, &cctx->invoke_interrupted_mmaps, node)
 		list_del(&buf->node);
 


