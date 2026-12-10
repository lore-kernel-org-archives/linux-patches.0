Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912356;
	b=anAs5wEtsSOAfNcAM23Ck9IrdgWqYZZLu1lxvHngcd2GXJcfovMdHLh1BXO0HGIuJYV4
	 y2qDy5YtNqm7nK3q2YkSRKvE3OJolc2TVbSVFsEPW30a0A+eNZPpfT7/v9dvi2EquUZgc
	 2w0K12zziB/TTAGu7WHW6haDOahErZz/V8B4zHCsWyO2WtTyIjFbX3eDWEd7XRcw4TrVR
	 oZMuPTcf5a7pOgAY/VFGpqetwxCHK+lU0Mo2GQTXOT5QaFJ3tBodG2p5x4PK2Mrr4rYvb
	 JmZYVK0d9KR/I6yodmxrfzD3L+3vjLnT5FaCl+YJNVpgkU7li+u1JYbwfeZLb3dbn6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DAUjFcz/ArLinYjuo9NuaH5Kh2JVG+DgerGnnds9JSM=;
	b=MgMl/5HD7qC3ZZNcH1XmkTtm0kJHGK3gtHWW89kNofEZtRAiGPBO9KHYBtqPXEtwAbvQ
	 HcsUaVMeWY23SHfj7LONBgNtpcvyvqsYUqgw+n/YkQ4s9o5LilRyUZXku2TlT0RDE89xM
	 2/RZX+g+cTVm2W/pRuZKg11ltAtBNHVoIASqq8tzqfOCyhJKkY38exbJ+JOT++q8qzoO0
	 RD2ijotgmG/g5ExhqNHNUrhpS0uDchA2LEd1wipnHG0z6TCLTJn7xUz9zUUTTfjPyYX4s
	 etaUMmPQGjLMuX+v6oiKyYld2uUpeBhK58c64kLJ/TSz2nBgyIgbqALymff5oKALpyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdjmyuk9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AFE606A31D;
	Thu, 10 Dec 2026 14:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdjmyuk9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4BE21F00936;
	Thu, 10 Dec 2026 14:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912356;
	bh=DAUjFcz/ArLinYjuo9NuaH5Kh2JVG+DgerGnnds9JSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xdjmyuk9Si2YKuYpwYJXyhXsDtxjGAiTERUQ6zZT5l4Hb9S8Faa3kBg+tTFvvB+qY
	 Z0huCytOGfxw1Mpe2WDJumlpEf4d1RTahI2sZKij8ZsbvLqcoz0WHOWL4bMMw4OKTF
	 Z0aTkyn5EurBolcIzoQIM8Uo0rftF+Y6ub2RZAMQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 268/588] tipc: initialize the whole connect retry delay
Date: Thu, 10 Dec 2026 14:35:40 +0100
Message-ID: <20261210134038.990398369@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 6badde507da03..45fd6fed8a585 100644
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



