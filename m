Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433387;
	b=O70KoFJi3tYFQULyz1ARlj5UkA94bhIFzsrOYntDexglT3jok3zmq4W7mFD+28+j4FBs
	 XC1of82w9YEeeO+zAVshenJrFlXeTDX5pMOtTmDSQ/e5VMVepNSQzAO8FPLKazgbu6cvW
	 Z+YPPNuW4Ob4LVSd8xn3KLnVPZQW58hnf2fHo6EJdSU3tpXkYHS6kNUiZQCHHilxv96Kk
	 /kbX0pswSopjYI00Z5Lf+L5l0Znsi/zADFRZ6s0r5rhkYgR/YWsNUm1UPHejm/hpFbHcP
	 WEVqpWFj5r1joK87+v2/WhvCx0OWUM1yEdmSPTxKvnGLcYKFW+GC6DxjocabuMep6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHLbLZcLRd+gDqFz9qDyj+Dh3EY3mvitfa13AFxpWc4=;
	b=hdyQ6NdRyfVW5FqM5mc6fszd4GgYCmwcWRR32gn4yblOrWrRx737fDlF5NIhi0toAT5z
	 kXWRFU4kR8r/O90laESyyZcNczvVNAInOGGiARgbVb1sY7ZikDdTetjryjfnoH3iUCAP0
	 EygPj/wOwQ3TcWh9/tHdhSm1eV/ym9Bh/o+hplJ7TKT2ngKPl2H3b6yZCIy5hcOHtyvWS
	 RhYg06ARUaDZEMBDc3cw3wCZsLwVuLuuIqWBpwG99GWI7ay1OroL2KGXmCyU7BUqRoUlQ
	 5oG0ZKve43inLXh+weYdFS1iUmmmmjl8AGjWVdxkdhrZJZTTPUb1GI5ic1oCSJrRfBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vYDCbRee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AD0606A31D;
	Wed, 16 Dec 2026 15:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vYDCbRee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58671F00936;
	Wed, 16 Dec 2026 15:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433387;
	bh=gHLbLZcLRd+gDqFz9qDyj+Dh3EY3mvitfa13AFxpWc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vYDCbReehrORUlpUqcEB66TSt0mfF/IVQEmpAh3MZmsUqwEg9xo/LlN2EMdv1RAkJ
	 EHLiDIlunUeBZgJ10Zjx+/TLqTfk6QSRyfsDCutUTEFRmQu5RPvCxykhpOL/+PkgMG
	 vjTj5tgFVmpN4fUF4Puecj6WqIIA43MIjUqXmhMs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0159/1124] tipc: reject SYN sent from a connection-oriented socket to a datagram server
Date: Wed, 16 Dec 2026 15:38:20 +0100
Message-ID: <20261216145346.557609752@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tung Nguyen <tung.quang.nguyen@est.tech>

[ Upstream commit 9cb17d13b7c6afbfa9e8e3d023b76decde88dcee ]

For connection-oriented messaging, the address types that can be used are
service addresses or socket addresses on the client side, and service addresses
or service ranges on the server side.

However, the current implementation allows a server socket that is neither
SOCK_STREAM nor SOCK_SEQPACKET to receive a SYN or an implicit connection
message. This violates the TIPC protocol specification.

The issue can be reproduced as follows:
1. Run a datagram (connectionless) server that binds to a service range.
2. Run a connection-oriented client that sends (via sendto()) an implicit
   connection message to the server.
3. Read from the server socket. The server still receives the connection
   message, which is unexpected behavior.

Fix this by sending a reject message (TIPC_ERR_NO_PORT) when the server socket
is neither SOCK_STREAM nor SOCK_SEQPACKET.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Reported-by: Andrew Stellman <astellman@stellman-greene.com>
Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261207051503.97059-3-tung.quang.nguyen@est.tech
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/socket.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index 4ed895b75bf3a..486620193a602 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2377,8 +2377,11 @@ static void tipc_sk_filter_rcv(struct sock *sk, struct sk_buff *skb,
 	/* Validate and add to receive buffer if there is space */
 	while ((skb = __skb_dequeue(&inputq))) {
 		hdr = buf_msg(skb);
+		mtyp = msg_type(hdr);
 		limit = rcvbuf_limit(sk, skb);
 		if ((sk_conn && !tipc_sk_filter_connect(tsk, skb, xmitq)) ||
+		    (!sk_conn && msg_is_syn(hdr) &&
+		    (mtyp == TIPC_NAMED_MSG || mtyp == TIPC_DIRECT_MSG)) ||
 		    (!sk_conn && msg_connected(hdr)) ||
 		    (!grp && msg_in_group(hdr)))
 			err = TIPC_ERR_NO_PORT;
-- 
2.53.0



