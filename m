Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442469;
	b=5rvQ/wpde09hx+F7fdelRgXre5Bnol64HEF20GzHBpe+n19ggXCIWruhEkMlGPMa7b6R
	 f6Y/fFkGlIvJM2AoNK6EkTQDmzCsvR9RQEu8ojY9NT552yeLLtke5eHv8DbbSI/YJBEsO
	 NQteXVzDEbb5NyvkfUX6Wcewa/HSaRK5YmoQAZdxdofs0RMXV3Y7M9wEJOv8RoKejXy4l
	 Cjm2OIVDkc/6i4ZuxVL8LEsO0+0/HBUzIsh2mT8ZknxbsCeos0p3VFRcWu/mq6NpMgnTJ
	 v+cueXUZfCNdDiNoFMT0ykxvtotFRlLfLKG9mehkzXdKcdWJf3lAHFRTYWc/qXthJ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f6sedgiq7ttdEpIgdNhFuId5aJNpfHjnnnLllYVDwKU=;
	b=TA9EDn5kMZP0Q+UG3lFbQH+AWEYp+eDb6M3bqJO6PbZlEloTTiFMVWCMxSdhwLfWXtm9
	 0nNH3iV0OLuWhjLWLn4KbLND5b2asp6nFJjuxrJRsPE9crTbdv3tW7cCcDc1ssb6b2HSr
	 HwgkHK4yM+O5aSQQvc29ArAHWPk35sHBhlhuAlB1bQQlEREhkbNUWJNE+9AT+Mswzakad
	 xm/Yl3MCsC++qe0ADk7awOOuNoEDUckbsYfwxUzgEcOjUXLQGZI2FGLDa6NDcZLF3gA0X
	 xRM/Cs8zWzWkzEZePRou4kpod8mbWCA8Bq5PbzKWpwhpH//OWoyTUQ+L9jr0gfOZHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dlXG42z9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E1C606A321;
	Wed, 16 Dec 2026 17:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dlXG42z9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C961F01566;
	Wed, 16 Dec 2026 17:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442468;
	bh=f6sedgiq7ttdEpIgdNhFuId5aJNpfHjnnnLllYVDwKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dlXG42z98+qY/WZSiquJLmnCtegsLuLJoLDujbolue7VWOPhZHqoUnH4804pr0qu8
	 j1Hrg6nEozaMYz+5VIWD6hjUImYcAtyXno9kjSEIJHwE4zMWNxAP2EJJCCaEAcGWFm
	 zx5TXLFqW7blapxXm4mLSYfIbE0rx7f2TMeCiqdI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cai Xinchen <caixinchen1@huawei.com>,
	Eric Dumazet <edumazet@google.com>,
	Wei Wang <weiwan@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 048/631] net: restrict SO_RESERVE_MEM to TCP sockets and cap max value
Date: Wed, 16 Dec 2026 15:43:44 +0100
Message-ID: <20261216145255.273700129@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

commit 37e02c42a00be692c06343e11779aadc45f45971 upstream.

Commit 2bb2f5fb21b0 ("net: add new socket option SO_RESERVE_MEM") and
commit d00c8ee31729 ("net: fix possible NULL deref in sock_reserve_memory")
only checked sk_has_account(sk), which is true for both TCP and UDP
sockets.

However, SO_RESERVE_MEM and sk_unused_reserved_mem() are currently only
supported by TCP:
- On UDP sockets, sk->sk_forward_alloc is protected by
  sk->sk_receive_queue.lock, whereas sock_reserve_memory() and
  sock_release_reserved_memory() only acquire lock_sock(sk). Concurrent
  UDP packet reception/release and setsockopt(SO_RESERVE_MEM) corrupt
  sk_forward_alloc and memcg accounting.
- udp_rmem_release() reclaims excess sk_forward_alloc without
  accounting for sk_unused_reserved_mem(sk).

Restrict sock_reserve_memory() to TCP sockets (sk_is_tcp(sk)) for now.
Supporting SO_RESERVE_MEM for UDP (acquiring sk_receive_queue.lock and
honoring sk_unused_reserved_mem() in udp_rmem_release()) can be done in
a future net-next series if needed.

In addition, reject val > SZ_1G with -EINVAL in
sk_setsockopt(SO_RESERVE_MEM). Without an upper bound, values near
INT_MAX cause sk_mem_pages(delta) and (pages << PAGE_SHIFT) to overflow
32-bit signed int, corrupting sk->sk_forward_alloc and
sk->sk_reserved_mem. Using a page-aligned cap (SZ_1G) ensures that the
page-rounded sk->sk_reserved_mem reported by getsockopt(SO_RESERVE_MEM)
can always be passed back to setsockopt(SO_RESERVE_MEM).

Fixes: 2bb2f5fb21b0 ("net: add new socket option SO_RESERVE_MEM")
Reported-by: Cai Xinchen <caixinchen1@huawei.com>
Closes: https://lore.kernel.org/netdev/5a88421d-10ef-4fca-9acb-85a27a3c1173@huawei.com/
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Wei Wang <weiwan@google.com>
Link: https://patch.msgid.link/20260925135244.3715196-2-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: retain the branch socket memcg checks ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 01539769fa2ba..9524e860916e4 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1022,7 +1022,7 @@ static int sock_reserve_memory(struct sock *sk, int bytes)
 	bool charged;
 	int pages;
 
-	if (!mem_cgroup_sockets_enabled || !sk->sk_memcg || !sk_has_account(sk))
+	if (!mem_cgroup_sockets_enabled || !sk->sk_memcg || !sk_is_tcp(sk))
 		return -EOPNOTSUPP;
 
 	if (!bytes)
@@ -1529,7 +1529,7 @@ int sk_setsockopt(struct sock *sk, int level, int optname,
 	{
 		int delta;
 
-		if (val < 0) {
+		if (val < 0 || val > SZ_1G) {
 			ret = -EINVAL;
 			break;
 		}
-- 
2.53.0



