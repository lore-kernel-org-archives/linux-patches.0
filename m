Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442738;
	b=XLzuzvuWBKFf3XA6K2XGucrM5W4vJffwBystRSc9/F0Vl6NfQB2IB67fUD/s/2L02Hvj
	 6vjVMjSNVerqki1E/WVuu+H4rhxYGTLaz6bzmY84TQGqvuRJ/dqoo67m4/e8wbmGIahxP
	 B4p+CbrTUQxa8Qzk3T8+L+AReJvoiSQZ/GwymIs5ZXduIPuhg6wILRCJcM18h1v7dmdlB
	 WJ/RCPGTLrbD3QlPW/VQAx3zC8sSw6KgsfkqSLnr4sL8eWrVKWvGR+tpuebyrFoqIZhWF
	 myM5Apn2lM0JZrGMisLDUT64JIh4SkocH75v4ByAGJKCX664Do/Efa4yPb3pbEA/e3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vvut+B60zlif850RcTrWNrBs5Wg/v/+nW7ET4CoksSU=;
	b=cgDwzQ7Qbo7a8FI9JNzCh7X84rXhV5F8wLqKQ3zBlxDw69NgYZMoXtNpO6TGDtaR2GWL
	 tkyLRB1so1LyH80X1Fw+WIk0BPaf4BsGFcEVIYCyPEsLkCLE6zi7g4mrMrI/UWXOLkGbm
	 OFaM3Gf5s3LwhL59+keM4+p0rR+o9gK2KJExcw22a35pRKonZShOBtWOcufIpS/n1RLd2
	 Q4whZ1W/bBGSyerI4nm9U15NJqKKLE5wapFc/mWljtW2yJ4iGouVoG+ipej/fwy8f6qRN
	 hoGz/KU1o9pSxhNLek1BIxne5m1gRb3WbSzm+7//j4LJmhJP/GYBR2+JbZMUqGuDL2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DkR24L1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063EE606A329;
	Wed, 16 Dec 2026 17:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DkR24L1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8FD1F01567;
	Wed, 16 Dec 2026 17:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442737;
	bh=vvut+B60zlif850RcTrWNrBs5Wg/v/+nW7ET4CoksSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkR24L1A4MdCksZ5KDEqeSxRHAkGbTzesxV/GbLrbbwf9Zc8eaj3xx1hHCEyhDW4m
	 kwCQ2it7dkJsC5hOoMbUi57wqmLQ+2w0qzsnCPzAsPhQ3LbYtenD7HpnL6h0aptDgI
	 hUC7g/W5ij/uzfDt+aFasbmAtXd+ZoEl4Jenj12E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 143/631] tipc: reject SYN sent from a connection-oriented socket to a datagram server
Date: Wed, 16 Dec 2026 15:45:19 +0100
Message-ID: <20261216145257.936636569@linuxfoundation.org>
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
index a904d0504bdb4..3814eda6ca03a 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2381,8 +2381,11 @@ static void tipc_sk_filter_rcv(struct sock *sk, struct sk_buff *skb,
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



