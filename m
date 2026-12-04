Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387259;
	b=2xG/m6+eyClVmK2AK34xteHlMp0WbAA97PMTIHOeSJYNL1v9z7+rUq1HR+pHhzSWu/wj
	 yJ3dU/Ha4OQrXii5gerlXkeYdrzAT2frOCUYU+74pyYo1JnIWd2MYFFeKGEJnfrW0DaLL
	 WNI+PHN1fhbR/kjoq5RAsXwB6BJaQKmBnYMBMfRL8Iy0QLy+w3OfR8xmyYlIFBNdYrU2c
	 e2i2J+bkRCnhiSg4jKw/3mt7qrTeFk+ww4AWteOYgo4gi7992Qju7acpIN1QkRuk439KX
	 XDSlvELzfM19zFgS5Q+/0dxDqUfgIgGk2JCW6+gwhJ5tb1bVG7I3XaWKCjWh2Wi6F8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S2eXvS7F/GAiVT9wTKOj53MgK7EnoLfMA/AiEfoQ5J4=;
	b=5Dxu+vSLE6ZKbFLzV/YUwFnfHFtD3Y25eb6XBQ9aJERfIPi6mY0Y1qOLFPOukL/LegQO
	 DQbrpZhgD4I4kT/73TaXj4L9qM7+PLoMAsUCOlFtka/o5KZGElKh0LgcJl3Co5kkxz4QB
	 4hH/glFzO41zGdWweDAcm9cBxkD79gxo8svcZyGZdtG0pLVU1WScM9NIfJBuJFfW6XwBx
	 IVuv6VgplxdHL5lzfa658o4ErtxETtofvKGZodGvloWhqwgfpT0+M4GN0aft9u8LYqDhE
	 hfrk1VcK3mTqgwnTckNd/+Ly7WnepPq0IKwmOCsov1S5ToOWDr+wLFU6TbpDXrdO1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MBP4LIoQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90EB606A322;
	Fri,  4 Dec 2026 12:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MBP4LIoQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544E81F000C2;
	Fri,  4 Dec 2026 12:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387259;
	bh=S2eXvS7F/GAiVT9wTKOj53MgK7EnoLfMA/AiEfoQ5J4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MBP4LIoQx79Ge/brF0Dysf+T9zeLmlbasxlDeq9VRRTbKIUb/nlJsdzsL1gSWQ608
	 LJF2RdVmxCwsFPKmXfkzsraZiqcimd+UEVhqJTNnqEAZNA55imsqMsHDnDwxQ7h8he
	 yzJ6cSwpgFO+zbyBirFBOuV0CbNWyB37NZrf6P3Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0170/1059] SUNRPC: Balance switch queue length on transport removal
Date: Fri,  4 Dec 2026 18:55:01 +0900
Message-ID: <20261204100648.646964379@linuxfoundation.org>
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

[ Upstream commit 8acd94f02a960c8936df25a7af9c02c8ea87064d ]

When call_connect_status() moves a task off a transport marked for
removal, it decrements xprt->queuelen but leaves the switch's
xps_queuelen unchanged. The stale count persists after the task
finishes and skews multipath transport selection.

Decrement xps_queuelen alongside xprt->queuelen, matching the normal
transport release path.

Fixes: 6f081693e7b2 ("sunrpc: remove an offlined xprt using sysfs")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sunrpc/clnt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index dac52a46c82e8..d29960fde3f76 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2213,6 +2213,7 @@ call_connect_status(struct rpc_task *task)
 
 				xprt_release(task);
 				value = atomic_long_dec_return(&xprt->queuelen);
+				atomic_long_dec(&xps->xps_queuelen);
 				if (value == 0)
 					rpc_xprt_switch_remove_xprt(xps, saved,
 								    true);
-- 
2.53.0



