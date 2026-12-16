Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437930;
	b=V8I8kVY69Js+FNYcFRwDfdIudtoQn7SEmKEFDG1u7XzxEk17IC8SdhcLRBXmXhM3c6UO
	 DyxklT8E1ofe6EuK7O8QSHz7xcnOiTOmyXd6S6Yv1GMiVkQWo0X5HywQB+7/IlIeGC6l1
	 lew5hJ+89lmLneukdN0y4PiRq9OwsfFBSbsKw9eU9ZiqrnbNi/b+0mrnpMFXCEhIPZkf1
	 ky1qwTcljBg7Rn+mHco/6SgT1Irnej7klf7rd14fcWnvufMlWP2Pbu8gUUDEtx7mhK9TX
	 x7aBPtKFaLG8xwlpttNoGcy/pA2bZI04OthE9Ew2r48H4hPjDop83cyaX0JVnxyibAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OcevxzWGMJ2K8q8VIfU2p2yxV0M8/kBcwX0dEJhA9Gc=;
	b=4drY7o3HqcAvzLFNzg0rJNvnAmJLChZn/rhnRNKI3Qv2j5wg3lCmtiy4+vBYZ0nR1mPB
	 JG5F3U102LEqzzoxIMZMztkVkM4h2JkB6Ff7lnPrOQovICyqrOknsDfZxTH7lMz3XYIp+
	 YGoLcMHqmtUQpCCBICAH6dWDZh2vIDH1awVVPlp59+w1llKw6duZRoUuOOH1tDciXDJfm
	 xo45uQfwYv2HW8BJQVEKxXPDzpA3lWP9d62QpeubwgkpATR01FcR4dh3R3fewGFyy1+x2
	 l7toErxvsfam26ZGZEhuS4A/hY6igX/n1A7Y3wzvGexC0kR7hsJBem/hQJZFLEoRihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W0RPxO0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E999F606A332;
	Wed, 16 Dec 2026 16:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W0RPxO0o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CC611F01570;
	Wed, 16 Dec 2026 16:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437929;
	bh=OcevxzWGMJ2K8q8VIfU2p2yxV0M8/kBcwX0dEJhA9Gc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W0RPxO0oeOyckuSvxvV93DmjF1qwMQNjMHtwHNCxkKrDtxhSlvXbtZ3cER1NLjs9A
	 fpI0MDC1Es1sZxaZQTpHM9IcJ9Yi5NJkfd1MbW4giheGHJ8vjG48Wbd3iYzYi8/JgS
	 c+ifGSopemvcDhBnrzTQxSAViAh0c/RdGpDcsZ3c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 161/986] tipc: reject implicit connection using service-range sent from connection-oriented socket
Date: Wed, 16 Dec 2026 15:40:20 +0100
Message-ID: <20261216145333.404072156@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Tung Nguyen <tung.quang.nguyen@est.tech>

[ Upstream commit c6a428a9770d6f8a0c66760452fc207d1788b82f ]

For connection-oriented messaging, the address types that can be used are
service addresses or socket addresses on the client side, and service addresses
or service ranges on the server side.

However, the current implementation allows a client to send an implicit
connection message using a service range. This violates the TIPC protocol
specification.

The issue can be reproduced as follows:
1. Run a connection-oriented server that binds to a service range.
2. Run a connection-oriented client that sends (via sendto()) an implicit
   connection message using a service range to the server.
3. Read from the server socket. The server still receives the connection
   message, which is unexpected behavior.

Fix this by returning -EINVAL when a client uses a service range to establish
a connection.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Reported-by: Andrew Stellman <astellman@stellman-greene.com>
Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261207051503.97059-2-tung.quang.nguyen@est.tech
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/socket.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index 45fd6fed8a585..2345011ad973a 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -1457,6 +1457,8 @@ static int __tipc_sendmsg(struct socket *sock, struct msghdr *m, size_t dlen)
 			return -EISCONN;
 		if (tsk->published)
 			return -EOPNOTSUPP;
+		if (atype == TIPC_SERVICE_RANGE)
+			return -EINVAL;
 		if (atype == TIPC_SERVICE_ADDR)
 			tsk->conn_addrtype = atype;
 		msg_set_syn(hdr, 1);
-- 
2.53.0



