Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912080;
	b=LH2IxHpF32ygL7lfmaqL+lVVzMSqUdKL+KmNPwGRRp/tQORyuoDf5SiQ3dcmfA5cQN6W
	 7ja9G5LzyAsqrdiL0BzriaLMZg5kPKGhYtLugNTqb2+J4K3nvds+5O+4JA9AdBFHo74Xk
	 VPXECvRD8DSpdByBX/ZVQPxiMAM85KQo+rNSBLyfCCSU9akYjTgvx+g0gQi5+NJ1tKWso
	 6BzpiwdaOVgJflWuoKRrtmhQs9a2Py6siw5AJ5U5rAMq1vKPi7Ik/tx6WWDYrWG947G2I
	 kLQ9AKULi8XRKUjTAdGCEigAreIlbWSA8/2SRI303fQUcDIC8FvmN9TI12sIjX64Vog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P7FbQFEnzEGud0/UDx6lpCsl0HuX22T8Nyrzpiox85g=;
	b=AMb/rxOKcfKnOF0hS+uPJD3uKHoSOm6scMTQDTE2BPocTrAY+XHgOsBoEM0tS44wIPV0
	 4fFUDaUTMRYtbmd7BmRak2U5FuLB0KmilklHoBvNZNi357vhMzE3AJEPIhbbTIVTjnvwO
	 Go7pCU2XhQenbu8pStgL+uUFCewgZ6z6dpSBY2HcctgD2foDZriH/lHTTk8jyHwUOlMcT
	 3yKXlSougUSSct768hDS6k/vCdwe3U6FlXrYZQzINT6gBYlcr890KP0i159fsa5MTkCqB
	 u3VdG+9lobkrYsmFxXAngR2ZXUtj2VZqY1AIobHbdFLbHiqxHCVhYz+E9wmwKgh24rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jq6OMsGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7AE606A31A;
	Thu, 10 Dec 2026 14:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jq6OMsGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F231F0092B;
	Thu, 10 Dec 2026 14:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912080;
	bh=P7FbQFEnzEGud0/UDx6lpCsl0HuX22T8Nyrzpiox85g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jq6OMsGZhZy/wem+2wrF9VP5x41HUpiCoQne7VYGFY4T5YBix1RyO19ze8Kxu7iEn
	 +83Wj97A6KRTM6GN33m4vppVUFCx4Mhm4i7v7Rkmhm6ttdHPQnRghWXpwH4ne/CuAX
	 ncLk04ETInnwQBO6FyznP4tLwPOZvUte9yiYIS+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 148/588] xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
Date: Thu, 10 Dec 2026 14:33:40 +0100
Message-ID: <20261210134035.901183749@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Baek Kyu, Kim <pocj8ur4in@gmail.com>

[ Upstream commit d60bd31718cd22e24c1deb9666adaef3343bdb9f ]

An ESP-in-TCP socket can have a TX timestamp queued and report POLLERR,
but recvmsg(MSG_ERRQUEUE) returns EAGAIN because espintcp_recvmsg()
reads the IKE queue instead. If an IKE message is pending, the same call
consumes that message as though it were an error-queue result.

Handle MSG_ERRQUEUE through inet_recv_error() before reading the IKE
queue. This exposes queued error metadata and leaves IKE messages for
normal receive calls.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index e36a637b4ce76..29bd555b0e5e4 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -151,6 +151,9 @@ static int espintcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 	int copied;
 	int off = 0;
 
+	if (unlikely(flags & MSG_ERRQUEUE))
+		return inet_recv_error(sk, msg, len);
+
 	skb = __skb_recv_datagram(sk, &ctx->ike_queue, flags, &off, &err);
 	if (!skb) {
 		if (err == -EAGAIN && sk->sk_shutdown & RCV_SHUTDOWN)
-- 
2.53.0



