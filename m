Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910972;
	b=ARxr2zySxi49YyjEtxncFtmXImHisMcypUyqA+jrPG+8wMP54WVH0qZ8+W4TM0J69sK9
	 W4UzXEnc8Hj4MYMcjFvzKw06X+MsYYY7biAL7BFBDbK/LPGSZ778+j8IyicPo1322nIRn
	 aJj7PbSO/w/UvV6WrkvhEOZkTxntp4BJ+WDXfi7XgTd1BjyTujPLSfqZc4qrj6dQUPLKN
	 UIbvoeRdKJ/sH2fBTQ3odfu5XrzpkpyMk7PzgvDOmPo+LQ8+IQvg9qSbQrg/nUwPGlhZF
	 XKqfwB2jis7jAKiqtQUgACoWUdaYYjq0ZyjY3+ezYpifpvTmt30V4SHQ6qk0LiWO1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2JkVqeR0GwfDWiKYQgL3AtfdrMlGSiCKUeJIcwVrQk=;
	b=HFp+7UEMAoQ/qbv1XphBt9Md5nOUF6AQENfCiVedVXMg+Tie/LwCFdPVlv/sHNvsdCek
	 GN8/KvXcK9HXyNy3Mhjlzr+rWSBrvmMJD7R4ntkEzGUE5K8Mu/nPLhBlmo0j3Y0nLCKdX
	 GMNFsP8YhuZal8VjttEF0yBjQ7O9ZUVOC8eAjwe7zSyFw+nh1ObpsZyCHnJwNgg1vB/e0
	 YzldiIsweVO+dgWAbX8JuDH12dhemkcScro8W5ZQ0v+3es0SUnIw4A8NH78lIFxylQ47p
	 M9RoNtvNK+JWLXMT3GLltj+QtgSzx/2BYFL9rVmPSmdnBXd7CuhMoNGDC/SMwlbux+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PFayLHA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4FD606A31D;
	Thu, 10 Dec 2026 13:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PFayLHA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FEA1F00936;
	Thu, 10 Dec 2026 13:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910972;
	bh=W2JkVqeR0GwfDWiKYQgL3AtfdrMlGSiCKUeJIcwVrQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PFayLHA4ckQHLaVguGrsKxhKhQoUIsg23c/AmFmEGQhZSut0VNV9LWf1fN3DEwkW2
	 vxt4uDywkHyp2KwxxWSwviVPCpqwlSONRgwGl3DvJrcQZfnm4PvPxTTeu3ZOk2y3LZ
	 KOaa9GBNUBv/GliTW4wCeJ09U1XAERrAIAoq61Lg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 302/509] tipc: initialize the whole connect retry delay
Date: Thu, 10 Dec 2026 14:37:29 +0100
Message-ID: <20261210134031.357339857@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 26771a98dc7a6..c607563bb35a3 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2237,7 +2237,7 @@ static bool tipc_sk_filter_connect(struct tipc_sock *tsk, struct sk_buff *skb,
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



