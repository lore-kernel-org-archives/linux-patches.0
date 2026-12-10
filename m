Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914557;
	b=hkoRQOwvPcyqbIPW9ud1rlzCsAkn/e0lX4RZo3ufGQhxeHFS86BceEPqVNQJw1PvNaog
	 zNJRm7qFw2FdroR3U+1Q5d6EuanPuAE8iwgs0I/8+HOk35q9IMAhOoUU3IBZ+b8PyhrkY
	 XEN6o8e9hy/p3WgDPadOSFwRrQjGqVhBxT2YEZ8oBoB3x6x35MkepPFkwoWXrlhVa5Blh
	 74cQEKrFXX3HRrw8qDoDUZmTj1orCZIk0tUSD6LFsFyFNaox4j+WTno/xuP1Posg38ttG
	 t8Lh6Y5iQ8oQnCk8sAqZ1Vs7jkvJd4dhJd/AOfAOeQJIYff2cItcYKgfitdpFNRDbng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LNAgr4QGVlZRNWnavxOZi0CoERSmgin/v3g0wubQXa4=;
	b=tXg7XCCTl9/GtFkEP0Ri2V9OZ6ThEAJBlLEy2h1NYRQOrf6t4/NPEQOH10otA9it2TDj
	 Okl5mCvp+V0Z4bca0NPVViDVobPGqEFYkdawKv+HFK+SL9cLIA/OiOhYdqt1VHsP4jHUW
	 P1rV/1voa6tF9W0DaoOuTSJX0z8GYzVuQjCdX3F+gVaW9wwfeaxBLWyv4eZfQ7GSyGgKF
	 BPCBHuM0WruXv72JMZR8EDf7cFTwC9sQrszvSqizzlm8hlCx0hvnsW1hENYxfSkxHyjBh
	 kZPifqjmi071C0bSbO3rqeh9K40SXpi/hxHeRzwskzeot8nrJhEdi54QA85bpo7e0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qb4qsWnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD7C606A331;
	Thu, 10 Dec 2026 14:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qb4qsWnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBECD1F00936;
	Thu, 10 Dec 2026 14:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914557;
	bh=LNAgr4QGVlZRNWnavxOZi0CoERSmgin/v3g0wubQXa4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qb4qsWnSFlipoJCi20T7W1K3wZy9WODKclPJF8gqK0K4YEhbZj3ICVF5nUhHJip3J
	 4CgdJfnR27oUTDC5xbsMqSTBMknV2Scsu0PLXn3ElkuxfU8AfoCF552UVxtZRLXQny
	 Y49JsoWitlmf3pHi90JFyHLrQ8qumQFNGzq8CxQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 271/592] tipc: initialize the whole connect retry delay
Date: Thu, 10 Dec 2026 14:35:42 +0100
Message-ID: <20261210134039.349747597@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index fd5700c6c5b08..1a22f1bfc7249 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2236,7 +2236,7 @@ static bool tipc_sk_filter_connect(struct tipc_sock *tsk, struct sk_buff *skb,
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



