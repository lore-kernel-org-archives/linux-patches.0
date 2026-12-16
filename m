Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440890;
	b=kMGDg1FTIVqxOQe1ndfHgXFjB660rDH0bfttKq7bQqfJBHLQSHxbrdshpyZ4TgcFti3r
	 jqOFEHZua0Oeqog7LynsjpQnLIMmPPIT2u1M7dEpqm6Lp958bQO3nUVHoZDi6uUmUnr7F
	 Mb9ZwX4LahGmuxeR2ew8v0GTqXwyRAGCC49+e1NPj13HAf8RiPe2cZbIdET1QWOlI5elD
	 wZdR9QhzvizWAekp4BdKtJVVboLVhCuFoyZhE+Yp4fD7v/MH4iaK4GTrAvyATaRS1uMHt
	 sOAxPN9cZomWTbUFGSsLdphde3nEsd0wO+N/xe8YWCA6Mg3x22oBaUfBCMF17RMGRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1S3TgSS/XtolWK1jAAIuhsN1JsVT1qgqTVbKJ5zwHEY=;
	b=htYOOU3KQI/guN3F5QWDYjl4aDWr/C2RaaSpES7JYguWaa5Mr9OohK6v0J+b2Byj5tdA
	 2fmLLTYJ6/XuJhcdJWUVgjAIj3nzFxwT7odAMmUFWoaJkESS1vjKDFbxZLR6j54vjc6oB
	 xswbpDcUubW391cFgH2ndmjOc7krCNsDkAhLLYuEq0co7ddTCN/AZ3Ge5no8kXY28V4If
	 VFENhFo0U/0xXoiv+VYTLlvZIK8/uZ6Ff72U7jqeIDIb0Mltszg8rJmxHwDOztUiTJ8Sm
	 oQRbYMSeTOds/YOQq4Lhylt/r0cm2GzbgMeUSwQfQ0Pc2ppRJVwzaDiehulZHCPJASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rM4FYCFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B6E606A31D;
	Wed, 16 Dec 2026 17:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rM4FYCFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF961F01562;
	Wed, 16 Dec 2026 17:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440890;
	bh=1S3TgSS/XtolWK1jAAIuhsN1JsVT1qgqTVbKJ5zwHEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rM4FYCFvJUPSL82f+cn3VFshePyNmVXzC6lJ+gP0jA5cBqf8cKxfyHgG1dRdwG9Ox
	 alq+vAnSUguU0whWx7QAxTZRrWwLPNbsAwo0WWJ0gxUjrf6k9J9YC1dIPkUBupdTDI
	 p3/RhQ6xu061oIpUyH+VnlAL5nqvPBsa3PIiMgU4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 230/747] nvme-tcp: wait for in-flight TLS handshake callback
Date: Wed, 16 Dec 2026 15:45:00 +0100
Message-ID: <20261216145312.041271171@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 284894b212b5895047c4159525467510d707de5a ]

When nvme_tcp_start_tls() times out or is interrupted,
tls_handshake_cancel() can return false after handshake_complete()
marks the request completed, but before nvme_tcp_tls_done()
finishes. Error cleanup can then release the queue while the
callback still accesses it.

Wait for queue->tls_complete when cancellation loses, before
continuing cleanup. Preserve the original timeout or signal error.

This follows the cancellation/completion synchronization used
in SunRPC for:
- commit d00e32f84ca1 ("sunrpc: wait for in-flight TLS handshake
  callback when cancel loses race")
- commit a89dd5974588 ("SUNRPC: wait for in-flight client TLS
  handshake callback")

Fixes: be8e82caa685 ("nvme-tcp: enable TLS handshake upcall")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/tcp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index bbecb613f237c..607c2175d2bc2 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2111,7 +2111,8 @@ static int nvme_tcp_start_tls(struct nvme_ctrl *nctrl,
 		dev_err(nctrl->device,
 			"queue %d: TLS handshake failed, error %d\n",
 			qid, ret);
-		tls_handshake_cancel(queue->sock->sk);
+		if (!tls_handshake_cancel(queue->sock->sk))
+			wait_for_completion(&queue->tls_complete);
 	} else {
 		if (queue->tls_err) {
 			dev_err(nctrl->device,
-- 
2.53.0



