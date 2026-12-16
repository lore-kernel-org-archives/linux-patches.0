Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437933;
	b=d1iZiv7HBW/IP4K6tspHW+cuKlTnBj7F2ntxP65l5nYo9gHU1L1/6tQgczaP+vV6tbx6
	 rTR//axfw2kYXrTslfDG+XVR77gNgobft1kbaN68hqB3mgiD/1+7iHOSbsTrkel2P91F9
	 CYA1YQWVvG2yyZPL0T7aw+v7uVRKdxLJgK3mt9XSDAXIyeHR8HVbZV0oLBeWrqw7LNDh3
	 GjFVsqR5aKysN5NaDg1Jx7YrhbbEQ2NAK483BsJa/aQO7Gx8dhS+gKsAVg1Qs1RT4VYRJ
	 LJZ+UdeD3wH/oLHt1v5CcSq+FEHDr7sKSuhd72YDRcjITWIpUmI6/3YBaaz3zQDzWhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TAWB1ReA0i+tusD1281MP6Rvo+/iV45DxGPcXj4zT+w=;
	b=WksZycT6Q8SfMd+EW2H4Dk1IEY/ZoqF8z/Rhzp+nrV6Lm3QRJ2h+crVc8wPALVnODB7g
	 siJuBGzPaZmS11ivyBJ5VD2z5i+AujRTU1zs50IIFJsOCMCsQau9Nn2i5SAdaRrwofkSS
	 ZYxdsmTiXOoGO00yRzzJUdWEerXoHZUiv6C9BGs0KG3sF/SGDnGHP90X2KMo9eewW+jp+
	 Ij/+kECCW2LjtsjjoC26Ai5RVsz+mGxzBtXp2CYK/eygUbMpu2drhcPvu8i7+SRXMykiQ
	 4r2CSV0vBd3z0OeUJLWyrrVhI3F2OW+PgC7Q7FtRzyK4nXKuOCdw6tN33rRS7pPfJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NfFqsYvf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F98606A321;
	Wed, 16 Dec 2026 16:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NfFqsYvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5691F0156A;
	Wed, 16 Dec 2026 16:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437933;
	bh=TAWB1ReA0i+tusD1281MP6Rvo+/iV45DxGPcXj4zT+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NfFqsYvfJcroIz4c0yEGyHyb91DBBUi0TkF0MjXOhvu3G7Ds3kgrccw90dAgELd9H
	 2ZLMhqEEifhw8x5UBAmYDshTaKLxZjZJ9TwtVty2uQSKGRdWQk7bWyGfdPyk4k0cqP
	 CLibtGL9fdxLc9Ca/8m2THPdJPM52fFLh5NRKXq0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 162/986] tipc: reject SYN sent from a connection-oriented socket to a datagram server
Date: Wed, 16 Dec 2026 15:40:21 +0100
Message-ID: <20261216145333.427553204@linuxfoundation.org>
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
index 2345011ad973a..a605e0e2fa3c3 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2376,8 +2376,11 @@ static void tipc_sk_filter_rcv(struct sock *sk, struct sk_buff *skb,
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



