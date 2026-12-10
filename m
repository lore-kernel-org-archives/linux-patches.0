Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915969;
	b=xsXehdw/CVHKt+Nbc8Pr8VYblPRVVnG8xFkcpTwCRDk7t9Y3mM7WlRk9G7KdrVg5/XZc
	 Ne88/N8sThzupm6bZCjZNLFuP5oqvCT1+LLFBBwOBob1Xe0W+3xSpqcI4mWzG4MKm3RvB
	 bkVaTGpoDxzYRS5sPGJaF4PhFf4/OZvGyZzwlwrL0eVRZraGija5TuizYQgywUSkugcUU
	 NnTqrpw9g1gtSsZaQVDVG/jICSBEbQv9wev95imRGwh+1ERSibvRFOoXA9UXTiy+u0zXK
	 RWYoyqeoVES79U2q1pFWf2trRwhH9RdHokN8CjwO9Q05Ksg7f9bIK3ox0GYlB242G9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EznmMvPaftqGdgOrXhTdlAQ0ymvrRZwHHOOSn+3x0Hs=;
	b=5erB7a25uhV9+0f7jjVBa8nPmr2Ds/0Z7SuRfZ6HRTOv4wETAW8ZNgKGMSFa4cHHyjJV
	 nxQomuUdGdlXY35c0ugFvOchK7H1BaUlXrYC1JT8VZDwIhJ8TMTlP2jeR0M1vHARLQR64
	 qfylrv87gvRnOI5aymR2YhIcdlCOhCXVNPcMMtMsDxyiJIwhcTeTwhNWyGTNgu6qaPcUQ
	 5Fu3kD1qEsiGsf6a6r46ehdMTYtTWjP46J9MoejzgiWsRUivUqNaO1FhmJzkv3PNe0RY+
	 mAs7BOFirG97vne6qqYoegOZqy4CFLr8bVSkl0C+4GfreWr/ObjTykkNMuDi5xb83KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oe53pd50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2F9606A325;
	Thu, 10 Dec 2026 15:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oe53pd50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422461F0092B;
	Thu, 10 Dec 2026 15:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915968;
	bh=EznmMvPaftqGdgOrXhTdlAQ0ymvrRZwHHOOSn+3x0Hs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oe53pd506jWugmfp9pPIwI+XGWo0xj4M0gypIexzUt7QdoLIt1050DAk8JmgnoLKT
	 W2Y/E1Laaad6to/3bHi0ODUhLo7mp5AqSMslQ6ttgxkwOJ26s85W8EAjoAnvcdQibP
	 e32wJx3DO5NX/6BOZL2XLZ/VCXoHTKD8hOOvv2yE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 215/502] tipc: initialize the whole connect retry delay
Date: Thu, 10 Dec 2026 14:36:03 +0100
Message-ID: <20261210134028.917565339@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit b978a3a745a650488570a957256f9c1d06621bf7 ]

When a connecting socket gets TIPC_ERR_OVERLOAD and still has its SYN,
tipc_sk_filter_connect() schedules a retry after a random delay:

	get_random_bytes(&delay, 2);
	...
	delay %= (tsk->conn_timeout / 4);

delay is an unsigned long, so only two of its bytes are random and the
rest are whatever was on the stack:

  BUG: KMSAN: uninit-value in tipc_sk_filter_rcv (net/tipc/socket.c:2244)
   tipc_sk_filter_rcv (net/tipc/socket.c:2244 net/tipc/socket.c:2379)
   tipc_sk_backlog_rcv (net/tipc/socket.c:2422)
   __release_sock (net/core/sock.c:3344)
   release_sock (net/core/sock.c:3941)
   tipc_wait_for_connect (net/tipc/socket.c:2559)
   tipc_connect (net/tipc/socket.c:2658)
   __sys_connect (net/socket.c:2185)
  Local variable delay.i created at:
   tipc_sk_filter_rcv (net/tipc/socket.c:2207 net/tipc/socket.c:2379)

Use get_random_u16(), which gives the same range.

Fixes: 6787927475e5 ("tipc: buffer overflow handling in listener socket")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/179553307367.1670514.861086873017775410@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/socket.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index a46e431db5379..43076407d0551 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2241,7 +2241,7 @@ static bool tipc_sk_filter_connect(struct tipc_sock *tsk, struct sk_buff *skb,
 		/* Prepare for new setup attempt if we have a SYN clone */
 		if (skb_queue_empty(&sk->sk_write_queue))
 			break;
-		get_random_bytes(&delay, 2);
+		delay = get_random_u16();
 		if (tsk->conn_timeout < 4)
 			tsk->conn_timeout = 4;
 		delay %= (tsk->conn_timeout / 4);
-- 
2.53.0



