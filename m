Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441522;
	b=SIWvL3c8fVID5F1MvKnePwYCdkx4zy7vOWUsxWCtT23J8ni18aUkVHaMMd0XKxlAB9hM
	 jy9CRqjFifnNVzPOj2PJGBU58aw/MiPxPoGtAPKHb3ui5aJLxbYKe7/UF5rdloqMrAZix
	 5mI1aMNX03AuDQCY7mRYy3dAcB9lRpAOOtmFYhWmERn7gXSTaPgiVQZttUI0YDNPxWrMR
	 XS+9WZyhkO5c/ZczC5gpbvKYiGvv5z/sLv8yGbfi8dsIOGMO9sAYoWbF5OKfkcxs/G94x
	 Osxz0Jb83FOIqt7fOZiP/vvy4k+aVsIcmZRCrvwLARDhMVHjlLzO2dd74bBBcfNsmUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rlwkVk27OV5oLQeEt5YjJbQJNwYsoqa28tkhW4zOvqo=;
	b=cU1SWq96KIW28Fb3JDWrPEAk7BW29nNyGQI9JdhvK4sqAuJ4CrcDv3aaMHJ2HrNo8dzX
	 of40YyWjT0x3t9/thj5lFn+wtMTFNM530NPPZdKZ2aTfZjaP0Xt2KZSzH/Xk5TZsSLjwD
	 kqmjQgCotYFNytrG7E1OoU3yNcie1wAI3Jn9tedO5579CVtYZZGFlmc9oVfEPv8mr2CoW
	 20Ci3/A6+bD701WMi3RaZbt8hgWjgO3Z7CfSWPph6Yn/h3k2cXHXTdbu5LgECICxPIA/Z
	 zMdAPGhez35i8PwpEBySAMtCHZ7tKFy/C7cdq1G5KcO1QO/lv3kBK41jwqd3FGF3ztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wvR+wG3R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC53606A31D;
	Wed, 16 Dec 2026 17:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wvR+wG3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279251F00936;
	Wed, 16 Dec 2026 17:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441521;
	bh=rlwkVk27OV5oLQeEt5YjJbQJNwYsoqa28tkhW4zOvqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wvR+wG3Rphi96w/l6GgNpk30jVwYrda7Oq1l1fD4YXyJW6ZXGjeemSHKKk2LCYBwj
	 50GnTTjolDp/5s457RrydDzMKCwN7nUiTZc4TWxJOaItl0Yz+OGU8Tq3rVJy6Y2kfW
	 QEcVP9IcnODehB7bcEjLBXzoMK7755s5vXR3roao=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 454/747] xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
Date: Wed, 16 Dec 2026 15:48:44 +0100
Message-ID: <20261216145318.367692360@linuxfoundation.org>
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
[ sashal: Passed addr_len as the fourth argument to inet_recv_error(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index f12c119a02f89..56d6ffec25f15 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -151,6 +151,9 @@ static int espintcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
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



