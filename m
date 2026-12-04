Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386943;
	b=wTU4InJQr8dr5jdQv+qYqHEcGL3twfl+nqvpXyLl/xDLqK6GbHsvX4Derw4we+m/MhLM
	 Saak6ZRoSCkpXt34yXUZWcoW3v24+cU4C9gqsP5yQ/J73S6Cg8ZhpbKGKwxe90Zshp66o
	 DwIAx86kXEwze1nBKUFtnY3MtOos2kC2JCFEfv95RLBcol/2gu3CMVHsSHRV1mnhGZNbo
	 Spi6otcOzZd+Z7+ScfNmyH+EPxY3DoI6y8CQspOFjXSuZ4QnGwBqo+fFTB+wr8qV3tA2j
	 3pOjbg7WdOw5YuMjc68+TfWa6zXenL6AXnQDgoqW/aEPjwhcppziOcUcHT2dTbUu9KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fqNE0RVShCFWCm++LtHcC17cgqRcwVC1WBsT7XcnyyU=;
	b=giO5LJtIQyy5hBrnYzjnHiaKBUpBd0h8Jb+4BG/+MoeMu4eI7LdOG2BG3AcdOmyG2EXx
	 5BVwUDp00NtQqBLWqp3kujKo4CGN7FdwAuvibu+FGHIhw2+tm7U+qFbxde0yEzx/wc6JL
	 Nu7w4ZwP/ozHJPLmHGKQtdBBy6mZz5Cz4YjGV+8pou9j/8xX78Un8+gkmLkKRLb5Zzgv5
	 R+SixwB78Vhy6UteSDjg4ayO+/r9NVH2VxqUHXGeHtTJuuHZ1wHPYpi7+sHzlC3FcDYBh
	 XbBEo85R1Bu7mOysLzNBBtCqUEW3PQ98MVTP45goYfhKFyoeXRffrTFiJusMkMWp5Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xt4ZyVNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E936A606A322;
	Fri,  4 Dec 2026 12:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xt4ZyVNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C3A1F00933;
	Fri,  4 Dec 2026 12:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386942;
	bh=fqNE0RVShCFWCm++LtHcC17cgqRcwVC1WBsT7XcnyyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xt4ZyVNnVRciaDJl1EgrbZdfAs9vmdx7IsH9mmofuiRImIa9AZDcMfgUF94aikQCN
	 APDReJFUMiMmaW9Ne4OE2H+Jw/hSac20w1HAK6ySV3kbKJy9jmt7xWcHW+CRN788J6
	 eNCHwl7RGLpxbmdf0TcoSbc2VAkqVygtApTJwoZE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Octavian Purdila <tavip@google.com>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0061/1059] tcp: do not let tcp_collapse() drive sk_forward_alloc negative
Date: Fri,  4 Dec 2026 18:53:12 +0900
Message-ID: <20261204100645.667439441@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 031c403d13e5046750e2abebd4e770631e7c4627 ]

tcp_collapse() charges each newly allocated skb with skb_set_owner_r()
before the skbs it replaces are freed, without scheduling memory first.

Since sk_mem_uncharge() reclaims eagerly, sk->sk_forward_alloc has no
cushion and can become negative. This can be durable when the collapsed
skbs had a high payload/truesize ratio or were partially read, because
the new skbs can have a bigger total truesize than the old ones.

A negative sk_forward_alloc then confuses tcp_wmem_schedule(), which
can return a negative length to tcp_sendmsg_locked(), triggering
a WARN_ON_ONCE(bytes > INT_MAX) in check_copy_size().

Call sk_forced_mem_schedule() before charging nskb.

Fixes: 4890b686f408 ("net: keep sk->sk_forward_alloc as small as possible")
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_input.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 125deb05e76ef..cdd918198d0e6 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -5377,6 +5377,10 @@ tcp_collapse(struct sock *sk, struct sk_buff_head *list, struct rb_root *root,
 			__skb_queue_before(list, skb, nskb);
 		else
 			__skb_queue_tail(&tmp, nskb); /* defer rbtree insertion */
+		/* nskb is charged before the skbs it replaces are freed.
+		 * Make sure sk->sk_forward_alloc can not become negative.
+		 */
+		sk_forced_mem_schedule(sk, nskb->truesize);
 		skb_set_owner_r(nskb, sk);
 		mptcp_skb_ext_move(nskb, skb);
 
-- 
2.53.0



