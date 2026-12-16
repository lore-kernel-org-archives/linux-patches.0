Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442326;
	b=v9xH7X8U0SHBeGjbZJreFv+idjUd6vgLNBJeNDds7Rc0ebry5RHHsP3fy0LBSFcQeBIh
	 WVxP2zJ4Djju1RqgjFkLDTpt+Ti3txcurDPQu65wdiv7ksbdbxctjUR85llTjkL4Kf+a6
	 5qgy21DMlEV++TX6ALBalzQ2dZjht7wM1q/O9MOzdQLhqup51WvsxCSKMiOSLzjHQS0ig
	 PJARnGi0Uo1v/Xb3jFTvDN29kqJCo2GIPmnpqs5Gnwn8ez6PhQg2lwU0iIDeIeM0sJZP5
	 P7J2LmD8HDcoZ0oOziL4JgklitbWhCzIH6rKmK8DDYb8t4jl/ApVbr8uJ3tJ/dCkObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RTGxYq3aa+oCOeood3Wl5I8WoxX0JX9IrmFEBqjC8gg=;
	b=wwROqxyqugcBaa/k7vmmeQW037/7hHYOJEMUJcDAxaqdyAqaDCgfia3Tv2FOqbNIWXuB
	 CnZoDNczfZTtpbPn1vNiPmzs1AfRcNHqI4dGyme1uwBNqRuGgZxADA2p1m5CaSpfSMuZ3
	 IfFw+K2aULv/bM+pCJ1wIiXiEUNXA8i3DSlH5zEbK1Mjb2rmtimjGum+sJVfVwBnBlsAY
	 GK+XvD3UegHZ0wKav3IkpdCgXONs+UzWlXAR9kxhkqUswHQRXesxs5WZC9yRzCRl09L41
	 Tm7hJmf4TTxDbllRlDHQL++hgYEKtVnhiZFJ+3UE5/fsBbSEOEGucqseT681jfoZrsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aIVyOs5f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D75606A31D;
	Wed, 16 Dec 2026 17:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aIVyOs5f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90431F01562;
	Wed, 16 Dec 2026 17:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442326;
	bh=RTGxYq3aa+oCOeood3Wl5I8WoxX0JX9IrmFEBqjC8gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aIVyOs5fc32H20T5qOyNK1voM9fZn4IAtfgyS8ars79ycJWyOd1ofUXi/lbJ3Bopu
	 bnPQ6YuqytOn+VL/sZiiv5QinT2UkHTak8Hz1yagWEcTv0QaT9KXOSCSE3ycW4ykk4
	 Cv/Qw7oFAQlFbtpJNIlLJavCH/egk8LXu38td4YE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH 6.12 714/747] misc: fastrpc: fix NULL rpdev dereference when session alloc fails
Date: Wed, 16 Dec 2026 15:53:04 +0100
Message-ID: <20261216145324.479690669@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -2475,6 +2475,12 @@ static void fastrpc_rpmsg_remove(struct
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
@@ -2482,12 +2488,6 @@ static void fastrpc_rpmsg_remove(struct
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
 


