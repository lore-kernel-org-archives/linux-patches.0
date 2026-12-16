Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444521;
	b=mIrudHCTSoOo8OgvyHS0rmnadVTnDrnEIV3vQajF1o2kblVNcWKGj7THWbinLVqZz98J
	 mHs9Q8lwABbiWVegwHGss4SpuhRShT7L546MQrvEq4USbVA9wTIKnZqoSeEXx+wzAFt7r
	 1XxjRz24LdvA/px7YJvyBCI++pkjD8P+4Mx4cn9gguWElnnKClQw8guapH6FdcUu0MdR3
	 hyWThkWMhEZ0v0ejfAbPVUZ8+0Ggrz0oTAeFwUwMg03MVN5eac4c+itAoYdym0o7TAGsc
	 4Lr2uzh40058dVTRQsd5g3VehIY8yPhEBegKHWwOZwG0wAK6SwauzKwaW7MAfVf6VUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a5qC1PQNtkwJMfv9NyGHlxjW1ubB3wn/EsRbkHSDriQ=;
	b=dtMlRh5vC1jMKHCkWPkCM6whHDzLgmibtQik7iq0LYL5mzNNIj7zp7nXax14qtK90aci
	 +byqq0ZcbWz66/+NPGkNTdEVLjNYNmmUTXDFDikgeeO52+Q9RdMwQBYNYjjBOtOw2nqML
	 sqZODAfdpX3CjQXIIQP4iZgCugDohoOJw26SuC6BlRssVc0qrGdW/JkplO8r+pHdteDZY
	 zbeZdRbZfw6XJbueA979guxSLXNbxlJx4BSCihdCK1UbVsMKREwjRcERkwz+U1fKtj3PA
	 vn6XpFdOnnw9krejKF+Z2RmhiGkbNwlaLfKnmHkOivRz0KoI7XEZhRwidqlGJQFpmUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o8KdLCUf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8440F606A69C;
	Wed, 16 Dec 2026 18:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o8KdLCUf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5641F00936;
	Wed, 16 Dec 2026 18:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444521;
	bh=a5qC1PQNtkwJMfv9NyGHlxjW1ubB3wn/EsRbkHSDriQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o8KdLCUf/mAonS2zXtKkYUZTyysVGXi9VkLFTzWQMUw21hIjM4dFXUxvWjSxNROTX
	 GZv3WBgzA/2FYAToNz9fAbj84eOwDL0fkkYmdvJuQOF4zQrPooqMTz31k3wRyLnkQX
	 9VrBEGwE+HDk4tCX1rTteA5HEXfve8G/VUuCVf8I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 138/540] tipc: reject SYN sent from a connection-oriented socket to a datagram server
Date: Wed, 16 Dec 2026 15:46:35 +0100
Message-ID: <20261216145250.014692832@linuxfoundation.org>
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
index 85690f150b730..72e439d2f942e 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2378,8 +2378,11 @@ static void tipc_sk_filter_rcv(struct sock *sk, struct sk_buff *skb,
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



