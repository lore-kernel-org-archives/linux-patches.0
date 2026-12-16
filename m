Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437917;
	b=QPDGalsvgB//c6sUF3oRCZj0UAi9eq42nrZ5FukzZaxDAPCAsXbah70wD2WhSWNatgXN
	 +xgQzgQq46W8G+VYMf7XlXXYdsykzXLaNNfxkfaoAK3209TOZVzeSVsuLJp0E5mkcsooi
	 uwsRFaqWZz1oLVD00bbPvx/2AafAnWkG1893VWevOlDwU14WR4k9FNE9glH9XYy196wUt
	 Yb0s+0+IP11ufE7txSUohH0fF3+EuYMhF1A4IwVuwN7vRcGacnktcYTMqo7as5PPZL4B/
	 VV/Y7OxU9IMuCAq36jd+WReY2CKsemxNa2VEBqXRsre0gnLUkZaf/fp/q82/qPIVZFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437917;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X11TIx7omKSOlKgFWQbWDljx3VCMer2jlIyHIZI9ix4=;
	b=v4QfL8B38v9KSR9fwaMa2LRYcOAQqGNfAW6iiFV488uPjEZyvjJPSFwLsaWyoaQV40ih
	 cy9ilr54CB+6XVnIUCXY4rAGCQKZT/CjSTuMWAN/sFDldfO+z4W6VKeeO87jDaUUvu9WI
	 mzn70YNt72FMYhj1TCTkEkr1e44DLRvwm0fWgbE9AE/kALOzRB4qPVPCkwGK82MXgW1Da
	 Ac0JBzQCBPF9OEFPzIzI9SRvqmZWjdFxbXAz/9uRbjfxhYTd5SyS50zj9DIdo7TWuIQ8W
	 EN1F+atnXy9dTApzDRQg6BB3zv3l9F1IPxH+sWjM3RPoIMVSM69Hics3Oz7qVA+x4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cuMR0YUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3B1606A32C;
	Wed, 16 Dec 2026 16:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cuMR0YUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4F81F00936;
	Wed, 16 Dec 2026 16:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437917;
	bh=X11TIx7omKSOlKgFWQbWDljx3VCMer2jlIyHIZI9ix4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cuMR0YUPBEiqkczGQIIcDr9w/QtRZ7TDeM2CCv2QjCxIRVmxxCxJemb94goPVAXal
	 i0Ridosm60lPwQZ20WlJhMNPhi3OfyhAAQPk4Ng0eEbmR7k9nMXu8cjgrcRbjV8p7V
	 /bfUTUKYRKESTfW8NfmIYPdltWFyvVll2sRkALVg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 158/986] tipc: fix memory leak on error path in tipc_mcast_xmit()
Date: Wed, 16 Dec 2026 15:40:17 +0100
Message-ID: <20261216145333.339104354@linuxfoundation.org>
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

[ Upstream commit 79356be1f0a4eec8912e22472257381332328db5 ]

If tipc_mcast_send_sync() fails to send a SYN message,
tipc_mcast_xmit() returns without freeing the SKBs in the
local queue.

This issue was found through code inspection.

Fix this by freeing the local queue before returning from
tipc_mcast_xmit().

Fixes: dca4a17d24ee ("tipc: fix potential hanging after b/rcast changing")
Co-developed-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261207031024.18775-1-tung.quang.nguyen@est.tech
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/bcast.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/tipc/bcast.c b/net/tipc/bcast.c
index 4ae097cfcd2dc..74d92a77efad9 100644
--- a/net/tipc/bcast.c
+++ b/net/tipc/bcast.c
@@ -424,8 +424,9 @@ int tipc_mcast_xmit(struct net *net, struct sk_buff_head *pkts,
 		tipc_sk_mcast_rcv(net, &localq, &inputq);
 	}
 exit:
-	/* This queue should normally be empty by now */
+	/* These queues should normally be empty by now */
 	__skb_queue_purge(pkts);
+	__skb_queue_purge(&localq);
 	return rc;
 }
 
-- 
2.53.0



