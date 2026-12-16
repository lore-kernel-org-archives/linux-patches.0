Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439799;
	b=CgD9LZO6u8OLzn/C3fcmbHM63DXJOfqmg/XSQO2iWuPpsU+GcH6MbS25qIMJ6H3HCkY8
	 HHIUduMXR5W+Wrmo9WwTNoo8uS/QgeeXEAe+azfft5FCLQlwDmVHkfQfUt2AQilndXX/r
	 4agTtz+XfmeFMTOfC2em9f79/7LAlUMh6C5C9rOSlDxfecW3UkOzbFWqcGbGibTVogTlK
	 ZzkUK1BIvHeZOVRoqMMAp8utOmi/5hBSKnQMkyaNMiUgL48SgBt2UJtKhNZgFBNf41BZd
	 KF0LGHk+smSd6OxUXq41POzUMh2wTcTU1t5MStsxJ/vvQCu3kh+tu8oIwAyXsinVU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WAAnq6wMOri4iDb2lP5od9R4TbY82BpvfgqsAn6VFz0=;
	b=iaTmLu6jAfc1vjnejcRDclmtrnjkGf97vpqNU4SqwlPBPDj9nsXpLd3R591c8jDREW4s
	 fEsln1g/dtuzDXNM4c6GSHgBBP4N7EYPEt5PyymmBvtlZcoZCRRINe2zWowKiwgFDoBGD
	 uZKea834z5dXPSutJmhlLNjwwWzAIboVXUpBzSWfNx+HikQIAuIWEGivWfp1t6Tjlso7u
	 WsV3SncI0BmmMQ+3+EUuiOq5vAZVTpUA+jQbUkVB05O+JbRUPfqQWdjhKPCo4LachG6GX
	 DfXytppcx7rhVfLZPM/9NTfFhn6waJY4+8K8RxXk56C/IzHcJMuNIZPJJxmdxAviYvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BuzXI477;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB8A606A31D;
	Wed, 16 Dec 2026 16:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BuzXI477
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6E31F00936;
	Wed, 16 Dec 2026 16:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439799;
	bh=WAAnq6wMOri4iDb2lP5od9R4TbY82BpvfgqsAn6VFz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BuzXI477QrO7FBaIElvaMY4RcK5nvH0hnG6NPPCv26I3koWiUvaPPVnKuXq3maL7v
	 FE44M00LSr4alFW7E8PS96LfqteM3KAdv6LiSMDtiadDr7AIFrsb/bzWyiIUAj1YXb
	 I9FADQBxPmU8pqaA56akkVucE/RQ+ASi3BvqI70E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH 6.18 825/986] misc: fastrpc: fix NULL rpdev dereference when session alloc fails
Date: Wed, 16 Dec 2026 15:51:24 +0100
Message-ID: <20261216145348.693281595@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2464,6 +2464,12 @@ static void fastrpc_rpmsg_remove(struct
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
@@ -2471,12 +2477,6 @@ static void fastrpc_rpmsg_remove(struct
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
 


