Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445124;
	b=ufuS9Nhhlq0iTqadf8sAdMc3vduCtZwY1lRp6SGQ5y2hgPINYVS//daZAgwxJIzK0JS3
	 kliBDfjTTHTlo9cK3Gf6UHmJGQZ/M9/QYGLz0mxP4R7vL8m7plM+lgk276qLsYKD5yZPX
	 zeps/wEM2Y/669BhgYUNcwcMX6PxRCRwTLSkvGU8Mf0OXHt3VT3iwJzQRBWO4uerW3b/j
	 OUBZ/itDrNX2wzDOnxjodXb+I+95EF6h0//t0bMBiYIEVrV9/SsL0xwqw2iPzPe4JEeSE
	 LgIFoLwhyA3eKGJnM20herKx8urXFj097dVbNenabRo9pxlV/zZRQI28IiauPq88qlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zT94fjIGsSk2aJWHbnXIknNXoNY+RY4yxjbRAL+wAi8=;
	b=cqETLPg7u6dVXTPuqQReN8PXUAS3JD97bABbnX80W0kaRa1XzZLCcLE4iHOYEW7Pf7S6
	 qsF5R7vZRtdKFl/ms8a80BTWvHyhgZrmn9Om5SxQmmQbyC3EmHGmiIhssEWbiVnnNHvJ8
	 fQFCaZGXXXlRl0dqszYQsJIU7sEuVuaTOF1SxkI+rsnV3onKfTV32gACcuPW8S38fUdQN
	 ypSyjIe0neRxlyfYy68MnqHZ7bPMGiE/5p/FN7lxGTgV9o926uv3auqiORaU7tWYlYEXL
	 yYSqzVECreA//l30CY4mb1+dsfWWUrsD7fwGS9W34GY3cEmJBVfY9R7WaETi6cx1aQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EBrxyztx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F0606A31D;
	Wed, 16 Dec 2026 18:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EBrxyztx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB541F00936;
	Wed, 16 Dec 2026 18:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445123;
	bh=zT94fjIGsSk2aJWHbnXIknNXoNY+RY4yxjbRAL+wAi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EBrxyztx7CaFcYXhzf4tgb9vnSaN09GjfqC8Ar6zG75aWXctDFat+EI7X4YoWFXyg
	 7ITueRaXU9T5FPwHOhqzVg2CnoZMTmjl/oLFAdfRXNPsq5Q3lEpsjGDKiY9OeQnWru
	 CzFe6T6dvhGW9IlEyh3v3r0v8cvmG7e/rEfiFEGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 347/540] xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
Date: Wed, 16 Dec 2026 15:50:04 +0100
Message-ID: <20261216145255.914477037@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: passed addr_len as the fourth argument to inet_recv_error() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 5cefcf6441c63..482e3eaaaf146 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -149,6 +149,9 @@ static int espintcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 	int copied;
 	int off = 0;
 
+	if (unlikely(flags & MSG_ERRQUEUE))
+		return inet_recv_error(sk, msg, len, addr_len);
+
 	skb = __skb_recv_datagram(sk, &ctx->ike_queue, flags, &off, &err);
 	if (!skb) {
 		if (err == -EAGAIN && sk->sk_shutdown & RCV_SHUTDOWN)
-- 
2.53.0



