Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917281;
	b=qYQR7SrysQVz0OsvJ0p3WpU7X96rIUdvKU9Di0Unw6E3gRr9vVQA6KKgVUdXXPwEYV3+
	 qeGVfvMt0WLjzlleme+tn28/ik66mCN5HE8o87Uq8GRKaGBmH8oRHtbquGtXcwHx9oQ4v
	 jHZGwk+X/GEJJwc16SjwNOnVajKOVQbalBRIt+ckhdA4pNoyBa+vuKO3xOoEMualVaBPI
	 NBtbtOjmo9i1GclDmsWjes/+LR8Vl4do+dxJiFqMeVtJ+mPtWKaQCYBNVSU5sTBKrfe5W
	 4Lmmq3ru++XF/3SGb5AFaHyHMnLjKHBv3XMnseKawDbKI5RXi5Tmed3Xpz87FrOpI/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CiBCCTbUN6uZRMA82QYjUm3E7bdH9u7Q0GLRxjHDCgY=;
	b=Mi/yA2nNV/vq3wA1FwMCP3NU8HDc73YheEc/GIvgYl2WRLEcTXR5Q4QFGainB/r3Ymb2
	 uDHS4AaYEmqLG0ms+JmGmYVQlOBHJs/WCVye600iKZg/vWyWXV6g1czq+ejm7gnjCajiN
	 fQJYMm59Dkv8t7K8jmqojZ+mct+E6wT53oPz76XaeyNLfdXea+LM+6hyWdpllOROKC+5w
	 K3oD69ilcOpI+x6BMmlB9sk/SKm5Jq0lRnJEUvEvnH8tw2lE4gDrAvX1IVvcghSuK74W4
	 9ARIeJ58xOU/tRelO9ONjocKiA/uo5XMjGTthyKkYQUZPGD86eoFhgp2YCAQHIZiVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t9WBQLAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4A5606A684;
	Thu, 10 Dec 2026 15:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t9WBQLAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0A191F00A06;
	Thu, 10 Dec 2026 15:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917281;
	bh=CiBCCTbUN6uZRMA82QYjUm3E7bdH9u7Q0GLRxjHDCgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t9WBQLAxI8xqh/X8LMzRSZ0Pb97yu5OcO/NAGTo+lbyZYMn0lrBQ8rpCmfWhkMO+m
	 pPHVR9Lk8NYX2le3FEK1ar8oYB9iocmH6ZIDBoM/u8gMiaiyPlYT4UA/j6yCawu/gn
	 WWST2le/0673uPzsZg0e9FoqbfSQNK0gHnuX4M4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 173/443] tipc: initialize the whole connect retry delay
Date: Thu, 10 Dec 2026 14:36:16 +0100
Message-ID: <20261210134024.673262493@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index f141efd6d67e8..e6d75186126b9 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2238,7 +2238,7 @@ static bool tipc_sk_filter_connect(struct tipc_sock *tsk, struct sk_buff *skb,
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



