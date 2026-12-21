Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869290;
	b=Gd+td6og6iw34xV8Qo1//FBRj4V5ZsEp0Bmmvm5hkbTKyoXBWiI4kPoK7HukWGhTv6+8
	 15L+rnoCQn8j46mIqwjkaEv6E0w1uMk3xvymVuggbXaVhSLSCHq2WY/0jwTihE/9VZv8H
	 Ko948ynAh2Tg4Jrak21j3ta7EDHpCV8DNIXPrMUnXOJxtBCOGu8lYCl9QU8e+G5He9dXP
	 b3Y5b3UZKSKd34cnm2z7StbVDAc2CEG6BTitHeXImIQBN0MxZ2txq2MbW3hiBWRNvTbm8
	 7ImH9T0kPjjzWBKOydNb6/NQ+DeQj90rO7jtcVFkc9HTrCTXkYhryprnSr2ij0qCBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQhRnb8rA6un/KfceeVOE5xvbSi1JwUleJjujK8xbAU=;
	b=GBTchSbWBnjnEdUu3EvxBn96JKvtaI+miOsSdgnoougQw+vwiAYnkR3KZywlu1kH6DyQ
	 em42ZHGZYcQMpQLCDfGkmsQleGOuqBWZUKsoDfl4dQYzfm1xR3FpDu5NpUwuUf1y+fJip
	 qxb+sgCCmc7NIwMBya34qVD4qNb2eJP1KwATy9PdV82qO29zR3dws2cGK/rQZ1JW/5Dde
	 QdkzZ3AZOneJYjNtHPuW0bv62UQgJNyqYLHp6MXPzSyvQ8GfEVfTwllZ3LlCfjezjec0t
	 KlOMwn2TFo9c9QhqZiaJBO5YZj/5nRfPeX/eNtO7iwgjF2ZW8bBvNSjzZwEj4gjPatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xt9ssoAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63C2606A682;
	Mon, 21 Dec 2026 16:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xt9ssoAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E761F000DA;
	Mon, 21 Dec 2026 16:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869289;
	bh=mQhRnb8rA6un/KfceeVOE5xvbSi1JwUleJjujK8xbAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xt9ssoAtwllzF3sRVPZnsYgRCDbIRPVNi8VqBh1BtuA2ewaDQVZuEo/9BDHKdfJKX
	 IdLlOggkt3aif/iBxzQXxavaOBPdgd+hlrakj7gbcUyaY9ANb2hdid5GRdGG8ULt8q
	 kp0pvzzzenMFveoVM1oQmh07xfIMR500RfkTOUJg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 337/359] tipc: fix memory leak in tipc_node_xmit()
Date: Mon, 21 Dec 2026 16:53:57 +0100
Message-ID: <20261221155113.850798422@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 53b0993c2c233..d84b0274fefc4 100644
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



