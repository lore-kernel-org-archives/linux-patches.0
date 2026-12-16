Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433302;
	b=OL5m9nGL8KOXFcHtS+Wcwh+NFXyClAJ+hAdn80bNL8I7ZF5zQ5wNqXgJ0bnV7zjthTMO
	 sXn0fFPWlF8nzF7j4D+w2bFWbbNhptbqZfvnKUFmPQFhpwZP3KWF2xjATFzgDAR4pzlQY
	 INLpPOdu1VzTPnr/4R2fbCNPkSZop3eXKtLTyR0NvceMNWGDts6/BleNQ/6OmBmlbDX1g
	 huVzqxuEbSmD5tq2lnm2b1XmdWAj9wSVzDpfCI0LcS7xXNGbawQxunBdNJ9KWshWeOfni
	 yt/1ZLDsEvapLJcYXumRPQmtZwllqg91RNTkhuucAqQp6XUkIQUrvTEbJ41eHcNleJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3xMGzf+ZxN8IGNWrhfwYylu9dM7oa6nRTWLQDLEaJZA=;
	b=gGieoyj9pghY956DzutgxNj9rX9JSwH3YQ8rEBH9TbUzWw7X8Qajq0bpIk/IDgmsbgKe
	 2WlZepCRjUP2+CqQqS44jImRqNzD9oJwnTXd51y1buOzkN+vl/NWikaA/Iy952PA39+Zv
	 I+nedupDaUrYhIX34Yari495oPTIQnq3SCdtZ5a4CExfTRqWfaNdDSaCXE9xYsBph+J2h
	 zrVc93LIbzbFD7lmHgLuop7MX3oK9pbN1yDdBAFHz7l6MrjNK+DFouKlkWbHmQXH0r5lR
	 b+317pv0CYG0qdiexK7LVKeEx98ubO3YIJDKd7d2kNX/g+dy+C3OluRwhbkKYpBsyWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2GVnDp4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A55B606A31D;
	Wed, 16 Dec 2026 15:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2GVnDp4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B831F00936;
	Wed, 16 Dec 2026 15:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433301;
	bh=3xMGzf+ZxN8IGNWrhfwYylu9dM7oa6nRTWLQDLEaJZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2GVnDp4N6tViBeIxDnvPECYA/iWrIvsBlDL2J5/R84X7tbvcdu4AYL0F/krqWgHfG
	 EuDtzWi5MUjLAvSycb3agi9YEA0KLcdU+HwiIegdXkZC6e+iiij1RYxCm5CxxJgbgY
	 a/4kVOm+Dj+0rpbp1cC6e1QQQAd963ZvqbjktXlA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0154/1124] tipc: fix memory leak on error path in tipc_mcast_xmit()
Date: Wed, 16 Dec 2026 15:38:15 +0100
Message-ID: <20261216145346.437101934@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 10d1ec5930846..d95b3c62a2c94 100644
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



