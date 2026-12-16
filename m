Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440872;
	b=DnS86wtV6Lc7Qb6LS0fITuHWq3l2eLLBj8oJXyQEGE4fAPvM483TBzyiX1V4VVWQdm8q
	 D941PNwPu0rcfk1/MkEhaH6kV+71To9uGkRdcsTNhnFmynpi+p/SNuhkRD8uwdjehuLjc
	 Guf1Hvgj0KZP9I86ZTfkhGd/yKrPvfuYdFA2M5ZjsA/psfKeAln2pttGHC74RNrX4xoJ4
	 fbXsCziDltj11DLYVmAZV9hguXLJxnFaDRk9gywgj/upXLZ976W3+7IOAAiXuHfngQ3Fw
	 GRQqspJiAfAaNCimh5AQEH+lfoNpBTGB6/36pBuGD0+sKdPmGDREN94CVKHwAkM4rfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ojKQiUf2unucne8WUqFFfLZkrirC3xWeqoQfa7v72qs=;
	b=LgHD6sGjhTZ6xmxP9doQiN3a/FHOn2y0fLLe59dXE8lz/rBxeUSwyOSq2Fq+7lwQeT0S
	 neLRtb6L7BQAWCUEKRe/Ke33DydAVgk2cEDCBN0Avk14EJU6rOiX//LiFNTsHhhUK3d2m
	 TwmMPHhmvD/kbhXCCOujt5A3Emt67eU8+mzhmj/nCWWsmzKcgI67ZG4WYczYD/Az6ospR
	 +pJ20028WgMuixv1oLcPkC2zc6AIAqnEeAGcvdnDLoewPsG0xF2hDv5B0ObUYDcI45qBZ
	 jMUZs/pfW82c/b+g21PY9HHMbIeUV7/QGsKDBnPeUKXvkQ58tKbAHM6EELykgci1c5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RK590A0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39BD606A31D;
	Wed, 16 Dec 2026 17:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RK590A0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2156F1F00936;
	Wed, 16 Dec 2026 17:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440872;
	bh=ojKQiUf2unucne8WUqFFfLZkrirC3xWeqoQfa7v72qs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RK590A0Mmj/F4+jHWi2ax+FPcAmBpusQweJQcm1OlBtCP6zxJ+XGw1/x9U5cgiyQ5
	 HxxqhzQJfy6prAQABkqvutSJjMMV0/uY//jIMRq2q2pxcaE9BxR35ZXbqv7SZaslWA
	 Lhb2PrQs+gUAlyIjySbsGuxc8ldkhgl6AFUUmVxE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 185/747] tipc: reject implicit connection using service-range sent from connection-oriented socket
Date: Wed, 16 Dec 2026 15:44:15 +0100
Message-ID: <20261216145310.704629465@linuxfoundation.org>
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
index 1a22f1bfc7249..5430e4a62536a 100644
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



