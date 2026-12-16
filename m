Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444066;
	b=CTyPc4Cw/JxvxdzJNerVBFyhbiPvy7KuEcSXUFFvka9ZBLs7Ct0petO5pgME1aNjqPdP
	 ty49PtoLd6nwrvBbl7Kc4ZxQmUGm/MmyL3XxhAbz/uURBX7gULjCZ2ilzF0KVH16oUw75
	 3h2P3ua0mZNDWFarzxt3m9jj3SrrY3VwA3m+RVIWKTb7bp8948TZQL8HdoD3x1V5Ixc9g
	 J5knWNMzbznLt1cr/gk8dR7BQlqB4b6/1ijmpM3yn9MsZJhhsOjyQS+XdaNo4efdIQkTb
	 mFMEjHUA/m5tSJnW9KztprzlwefdYplUf5oAgF1LgkZM+thwDM6RUu9ivgCaaKymH6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i5/jcXr9kSddDYYDXLgIqFWqsalWbn9cXoPUfd82i+8=;
	b=PTvaw1o/DAcnebJf7hxNORHhLpyXs0lU9DbB21aIPNbwcxv6d6N7srberb4xgw3JXnl5
	 zbQN0eqAM/BtLeM0hDdd7GA+GyVF8EqrH6zY/87fuaXN0DgiqXU4Q7W3Fe8zEsMx3xjvl
	 0KF6BSH4fYx8d+txEB6PboQbaKG6djp72bHZS0qoDNcy+Mm16HOlflH464Ph91Unz5DaO
	 o7o6nDUdwiiY9qgYQFR3QAX/PwEt19GI72cniJrgO3sXCZOiH/BJGacYIE3w6R35hUbtO
	 bRAH1UtEiq2C1YklaXVQUJAxExv+ERxqckNtw7LzM3QMXka5Zs6fqw5YXWyw1uGrJwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x5Ty4nye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4E5606A329;
	Wed, 16 Dec 2026 18:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x5Ty4nye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC2A1F00936;
	Wed, 16 Dec 2026 18:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444066;
	bh=i5/jcXr9kSddDYYDXLgIqFWqsalWbn9cXoPUfd82i+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x5Ty4nyeiKUjte9dJHu36v6WBujEHLAFp1XxfYhCl1B8z6n4SBpQv46tuIYwIJ46r
	 fT52yO/KmJUqoH/udP/L/xBWur/N9N5/rIOIECmRvilHqMz1I/9B4Ei9DPJFk5Czf0
	 Tp4qVSbomvxK40dYJGNIQp4lT5QdmNFQPNjBsXjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH 6.6 607/631] misc: fastrpc: fix NULL rpdev dereference when session alloc fails
Date: Wed, 16 Dec 2026 15:53:03 +0100
Message-ID: <20261216145310.375138985@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2459,6 +2459,12 @@ static void fastrpc_rpmsg_remove(struct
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
@@ -2466,12 +2472,6 @@ static void fastrpc_rpmsg_remove(struct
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
 


