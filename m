Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870075;
	b=l/viKrD/UVV4TPY75/XyYQD8PqchfLM6OjrB/1tKod9IcF5sZbRjJe5Aa1l9j2wI/ZVx
	 J66lmL8vYYq83DDzMTG51/3+3mBPLcR+QLyGRUnP9RV4OS9wnYA3gfJnRc5/a7iev3vrj
	 Acp+ZfEMnS6Xv7aBKkF8GTKtdjCByWqOrmrZu2V6Lz5q8Q7VioaSgVUPXljJVYzb0O1ul
	 ziMbg6jSB6w6qiotoMmh8C0pCfQw3Nw+SEC/9lNn6wh62UtSOaupmkHpE9gY9cTskClcB
	 WRkeL0H+uNZwDb57RntK816TnLS6p/XB5o9kjXoVCnT1k4Muy6DHw4rXwN1239MC4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1LThgHC6JNt43O6c5IOlEU6JSfgneuN//irtdzh5HE=;
	b=0vZ6JDTTYTiw5Ztu9wwBwR2BSyF4mMPd8L1sPxZURnVtQUfpuJJp172mU+fSLfbQTTiR
	 4EVENK9lY+JQBcZeHLR4KJgYLmi55APREp6BdbrMpXig4/EBmzeXvjcwnvXVFLBsV5VEb
	 acuC4b9mu7amX9hsfwtN5UnsT9p50/sj5LpJqFsec4GJkj3XwkgvfhR/b+cY1M+CNttfA
	 SK9khwgshVQQDrzgFQEs64KCK3idcBllar8Bko1+dEcueB21KEnhmUHoRq+bBAYZ7eb2z
	 8NMYF4tzP6/8fk8mKKyN31MhIBvhryalf93S3JfIvi9KzK0IVinocX3RkUHPFRMJjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XuJU6yXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055E0606A31A;
	Mon, 21 Dec 2026 16:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XuJU6yXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634D71F000D9;
	Mon, 21 Dec 2026 16:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870074;
	bh=V1LThgHC6JNt43O6c5IOlEU6JSfgneuN//irtdzh5HE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XuJU6yXXGiC7mvY/V7zkVJArX11nv2Kf4I8wEAN44rlkPnpk4KW+quDWd+bnfPu/F
	 Olt77P64sbD/CLEdV6afy8zHsw/ctPoyLhQhVz7wOYTuK5+FZCtylBB0HOyw6/XeQY
	 neW0DJ12Invygm5Ijs4dQZESyvcMlpqbUaBU6+6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 291/336] tipc: fix memory leak in tipc_node_xmit()
Date: Mon, 21 Dec 2026 16:53:52 +0100
Message-ID: <20261221155110.141283989@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

[ Upstream commit f1dc90163e7e78033f1b37a8a331f4c98a42c829 ]

The following memory leak can occur, as identified during code inspection:

tipc_node_xmit()
 tipc_link_xmit(le->link, list, &xmitq)
  ...
  _skb = skb_clone(skb, GFP_ATOMIC);
  if (!_skb) {
   ...
   __skb_queue_purge(list);
   return -ENOBUFS;
  }

tipc_link_xmit() purges list but does not purge xmitq. tipc_node_xmit() does not
purge xmitq either, resulting in a memory leak.

Fix this issue by purging xmitq in tipc_node_xmit() when tipc_link_xmit()
returns -ENOBUFS.

Fixes: af9b028e270f ("tipc: make media xmit call outside node spinlock context")
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261215072335.137323-1-tung.quang.nguyen@est.tech
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/node.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/tipc/node.c b/net/tipc/node.c
index 3e7f5a4512489..4377a02e81c01 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -1747,10 +1747,13 @@ int tipc_node_xmit(struct net *net, struct sk_buff_head *list,
 	spin_unlock_bh(&le->lock);
 	tipc_node_read_unlock(n);
 
-	if (unlikely(rc == -ENOBUFS))
+	if (unlikely(rc == -ENOBUFS)) {
+		if (!skb_queue_empty(&xmitq))
+			__skb_queue_purge(&xmitq);
 		tipc_node_link_down(n, bearer_id, false);
-	else
+	} else {
 		tipc_bearer_xmit(net, bearer_id, &xmitq, &le->maddr, n);
+	}
 
 	tipc_node_put(n);
 
-- 
2.53.0



