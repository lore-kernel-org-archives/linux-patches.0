Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384616;
	b=a6JYNTRPmFM7AQNu8iqtVgI1j4BK+5n24NBNCmjMvQ23gvXFwaaLEL/9BDDpQBj3PXdE
	 xluinssfE0flMv8mdgYM2SRLzz/7fHJLcbClzZuGnxtUaj1fiKRSMlpBZJSg37qZw1VVp
	 UX2EAC/V2ol4emMrRS4Pi4burhSrQHSWZ+E6ig2Ap8BxxH83o2O4xDSeZ/+ctRHKE2mho
	 gNJYYA1SZDxynjrxdgjLKRnLDAHrFoEPvjSe9oyZIMxPIiTnPqUWVl8uz+iRWGkImpTT9
	 iJZBDbjGKy+c/NmtWLvXke7aYSZ/xxA2CpCCtdZHT7/9bcZHXrsAep8hmezAWGMrong==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vc6GR6M6XFfHQAn1BaNVCb++hYY7JL5hrWE5UBaSVQU=;
	b=RjaYK6mF6Q+Xxi43w7e6Cdf1Pcx11PIEKhhpf+ebli43ZdCNMDk7O+2DFZQp9WBh+A0+
	 eTuLdxwsuCkFZ0wr01FeRdmQdFZQYWAggHdw1s8pO0h0FakeHKD3sphSXlwiMl4JmyUXF
	 x2+vC6EdoMdkN0kHELZvCOXsXic9Tryb/cbDLKSfIFKOPO6Nv3zio7vvUnFD7aw8GvVMZ
	 wqnvbYboANjH/OztrRverJCbhbPCJWXj9AJEWCCkjp1Si0mzRxz9Q9ox0pg7TQc5yxp9u
	 gu/amuYUsUMR24xdgdcRODbelPjMCKKzps6LmbvjM2dlMgewIrBkbTel64tFqeO1Rcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U4TDu2oh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943E0606A322;
	Fri,  4 Dec 2026 11:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U4TDu2oh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2ECE1F00933;
	Fri,  4 Dec 2026 11:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384616;
	bh=Vc6GR6M6XFfHQAn1BaNVCb++hYY7JL5hrWE5UBaSVQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U4TDu2ohtYb04AwMcG/T2cPJn9H0j8GV2M6TXzuqyVElzbz2N5g0pE9EZ0m0ek7d9
	 lel2/Bdnf7csR5jhDQHPmXegKBXJr1yXRT7QyfPbdX+WT1L5E6Iy72ww3na0xf3qr9
	 DMoEMLpQFGHahXVSTIc8Ez6gI6WJbo0ct8MX4QO0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0223/1167] SUNRPC: Balance queue accounting when relocating a task
Date: Fri,  4 Dec 2026 18:54:10 +0900
Message-ID: <20261204100707.879128867@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 417037595f6fb..32042cb3d5c9d 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -1184,7 +1184,7 @@ void rpc_task_set_transport(struct rpc_task *task, struct rpc_clnt *clnt)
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



