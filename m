Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387262;
	b=R03CvAlVceiIqeGU5tZ74+5hfsDwOD1nfOhX8Hn20F3QqYHa6cUIGWjw3blgbDOjSeoW
	 5gn++KqQWHdzn2gV2jh6PV1TH6pJbyNgNNOYKnAhBmpMsWkGk4upqDihutxkLLb2yA3D5
	 WLRuWxQBcb4kmJZV8TJIaMItWM1v31U7JdIcFYCF5jLTzKeghA5sMSOTPo2z1z/4xfp2A
	 trNi/KYNwVbFHfrPfk45xDH4XpMBhHQAqVSH6EwknrGDg1LBk2AESwZRkqm89EQpWSSCd
	 jWJqKkmeiDyI/CDxd6EonszMZToUalv+yPIJaZBCAqduV4ZH8XVa1m/OQzDa7aSjPug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LEJlDa7Qr6AB1MmM8PnEObiHRI2uymkpb4bAnUak184=;
	b=26vu81aOJFUIH7j+Gw7GJTXTj0Ivjnk3xUsNrWTVMpXJApot3YAZ4yoSMMuvpIbqTeNd
	 eB7JrnBgBpwvVR/8OWeefplAIcw/avJ+zG7MzDjfMbOxQBcn3YB/v1T/SoJ5F7hUsmzE0
	 YcBrmHH0WQWkj7zWy6cEBBF4mMIhfIVx8jvoE8mb/c6tXBktzeVhPN6psn0worPRBL6LE
	 1F/pkfxqVUqiOtmzXmcFDQvJA0Udn2bgH+0NgtRTXXKcP7BQzHELYjxyph6w0SAGxQ8rN
	 9xg9kz289HMfRWpQ3QIbps5VwDc6F1fz3vbl4+6sJnZOQyKK+7yOWQm90CSgtc+oScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="EPTrj/55";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCDF606A32C;
	Fri,  4 Dec 2026 12:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EPTrj/55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A125F1F000C2;
	Fri,  4 Dec 2026 12:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387262;
	bh=LEJlDa7Qr6AB1MmM8PnEObiHRI2uymkpb4bAnUak184=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EPTrj/55oQFKAEGn8kMgw/TCoGV4+nczT1gy4J724jjPol9AaxIumbYw6QXiV2Wld
	 HR2OxBGOfPKqVsE9GsB+S7w2sCZ1betBzFwKVHXbUVukERqAHG2YPrdABSkLYy5BO1
	 kSk4USHmXvf8ZelrRSgnqmGReIeWU71tgdbMSfIU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0171/1059] SUNRPC: Balance queue accounting when relocating a task
Date: Fri,  4 Dec 2026 18:55:02 +0900
Message-ID: <20261204100648.672792342@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit f14b157168ac106cfac6d577e08726488b1b886c ]

When rpc_task_set_transport() relocates a movable task from an
offline transport, it releases the request and drops the
transport reference without decrementing the old transport's
queuelen or the switch's xps_queuelen. Releasing the task
later only accounts for the replacement transport.

The stale counts affect transport selection and can prevent
xprt_delete_locked() from removing an otherwise idle transport.

Use rpc_task_release_xprt() to balance the previous assignment
before selecting a replacement. Pass clnt explicitly because
rpc_task_set_client() can assign a transport before tk_client
is initialized.

Fixes: 82ee41b85cef ("SUNRPC don't resend a task on an offlined transport")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sunrpc/clnt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index d29960fde3f76..cbcc4d9b7ca2f 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -1159,7 +1159,7 @@ void rpc_task_set_transport(struct rpc_task *task, struct rpc_clnt *clnt)
 		      (task->tk_flags & RPC_TASK_MOVEABLE)))
 			return;
 		xprt_release(task);
-		xprt_put(task->tk_xprt);
+		rpc_task_release_xprt(clnt, task->tk_xprt);
 	}
 	if (task->tk_flags & RPC_TASK_NO_ROUND_ROBIN)
 		task->tk_xprt = rpc_task_get_first_xprt(clnt);
-- 
2.53.0



