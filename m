Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443403;
	b=GpJdYtYsFVd0r0h2dSBYFJBddfyZWEX704GXEx1o/ZABqMmB/UycL9SadPdra/Wfpg/M
	 JBDIv87pAwW6fqo9Ab4qUMb/FL6RnP80dyQqGRRR1YqW4hMFaoZgV9Mq7HTdGIlvp/IMe
	 U9drV5kHN/iUhs9dH/2Zi6gHHEdfqxOy5kmB5zJHQH+Ooo98OireSb5T6/k1kFI3qL9cn
	 ESUYBCyTSVSfsykr5sfV0dhIsSNMrQkABh52ZwYFYIct6spF5rBvBYU5ffQ5YbWwHhv5/
	 2gB3+CiZXrftUDH5YfioHcoshZvRnLTj3JGS8V/TG9m3FbH0aYi1Wv1OUjfEHNDvK7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+OC0LwibSNOETnWhQ7FnfkTvQqv8yQxN3ah3Fpfnxg8=;
	b=EfaNmJKLL9cfmebdFGur2SWEsL+oKTAIYeu+oxNtrB2K6DvIvDoZITTUw8Ew+AfS/Dr4
	 bK5EDIBZr9UJ0OR63fMmRsBendRwl71TW4dX9qfY+nJ2jA5n5e0Qyg2CzvbMhFgO4+nve
	 /Z07z1nKnUtb2Zx7Er1hbOupFq7MmqKJ2A5LzO3bgL678aitBppHtezNwvETP/iGptw3W
	 dkrrrtGTM4c2f6ZekEBVK+D8MlX9HiD0lr+6FF9MJqPxqSvi13h8WfsJ97pNFWLKbO5EZ
	 JQRDza2lYHqz7/A+vRHr1rpxGp5NT6g6IiKwm45iyjt3m90LBWWxlwyZGZe6X8faM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uCyLOK4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06814606A320;
	Wed, 16 Dec 2026 17:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uCyLOK4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855E51F00936;
	Wed, 16 Dec 2026 17:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443402;
	bh=+OC0LwibSNOETnWhQ7FnfkTvQqv8yQxN3ah3Fpfnxg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uCyLOK4Y0lSIylmf+p5twcBLGL6GywUcuddot+TNSgmjmpIQsTrEEb4V74z4/Txfd
	 wYJ/7So0XOy/zWY0XDRDz7CkNCmpaLuPVZapqgQ5CciHNT9Tk47zoPeXlixMPBUy8e
	 H5tmv6SopMSkA0HSfxjrExOgvTxS7E+OY3x33x+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 374/631] xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
Date: Wed, 16 Dec 2026 15:49:10 +0100
Message-ID: <20261216145303.996258842@linuxfoundation.org>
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
[ sashal: added the addr_len argument to the inet_recv_error() call ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index d6fc455465552..0369145f8151a 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -150,6 +150,9 @@ static int espintcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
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



