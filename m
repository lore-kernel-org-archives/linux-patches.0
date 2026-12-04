Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387046;
	b=0K2JZJTCf0/1QPfCyy1IHn1CyEA2uhevyoUzjeFwo+6sQxRcfvmIr9DRjo5gtF9aVTy5
	 foLZhroENTm4GbKOo1LiC9HcVH0Sikyxmo1jPNtdSzmncn05CyWBAO9cxad7dh242hOFb
	 FFhUBFSQERkGIVlU4MAKhVHwmuiROo/D9bay3g+wgqDfMdW/eRat7RADz29htZ/pUUYQv
	 mkdDXNUoQFB8AHX7eN9uiKppCusyGzUUl/VoXnjZQMmGnBWQEC3ZYMnsoK/t2y2vgl5Sz
	 kyJBJI1oNWAa4BDfE9V64zR4fwNk26gLOM1sb1gPo1yhUZayY214gWmQeqKb7An/JLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FIb3T6KCX4l0ngxYiXKwGogqmzndSBeWcqd9NjjdeQw=;
	b=IiA/26bSMZRfzRuAbwnJEuTc09OtU3OZtVYV9eIShswORq1eP3lBFCNfkY1MwSCjz+Gd
	 gpFZsyUxC5A1k6d92HZFB80yphHbtWmJEX2OgC3l2eJ4RwCOZMe23YAjgNThcS+ukBKDP
	 iPwMg7GUJbKhuRaIPXkN8ysJbA+Ybj6rs9yvXxY7bLi27k6Royn6RqIIiK4O+0UssS93+
	 ambLrjwN+2Kn/Z5kYKeT/5tssbo2UBknQvIPrdyNsy29t+Meo3nvU/M7bC59MXa9uQhPz
	 LPNbYmUJw/rs9jeIxkJC6pdRdNkmM+FrkSMOC10OlGA9aIqr+OL4s8b79z1QNKC8C5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UC4eOAMo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CCA606A32C;
	Fri,  4 Dec 2026 12:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UC4eOAMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D42521F000C2;
	Fri,  4 Dec 2026 12:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387046;
	bh=FIb3T6KCX4l0ngxYiXKwGogqmzndSBeWcqd9NjjdeQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UC4eOAMolw43tkbwHhfzXhJzq4kTMWZKnZdrKC5sRKHa5nORyrT666upW4Cof7WLw
	 DNiIvaAZo7cWulF8OUd0Wjbjwto0/fvfXcJDhvLuX1bGjS7XWOGqZ98rBYIj3wF+/o
	 NNLpho+jK+kJ7gK3ahUoNFQTCvV70/Vw7IWmMkhM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Xia Yan <yanxia@cmss.chinamobile.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0112/1059] net: skbuff: reject zero MPLS TTL before decrementing
Date: Fri,  4 Dec 2026 18:54:03 +0900
Message-ID: <20261204100647.116036160@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 24614e72df484ad50ecba98aaa88c7df2448c122 ]

skb_mpls_dec_ttl() decrements the u8 TTL before checking whether it
expired. An incoming TTL of zero wraps to 255, causing the TC MPLS
dec_ttl action to pass an expired packet instead of dropping it.

Reject a zero TTL before the decrement while preserving the existing
behavior for TTL one and valid TTL values.

Fixes: 2a2ea50870ba ("net: sched: add mpls manipulation actions to TC")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Reviewed-by: Xia Yan <yanxia@cmss.chinamobile.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261031114135.3784868-2-thnkslprpt@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 96286a16199b0..7a1dd29e80b8e 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6170,7 +6170,7 @@ int skb_mpls_dec_ttl(struct sk_buff *skb)
 
 	lse = be32_to_cpu(mpls_hdr(skb)->label_stack_entry);
 	ttl = (lse & MPLS_LS_TTL_MASK) >> MPLS_LS_TTL_SHIFT;
-	if (!--ttl)
+	if (!ttl || !--ttl)
 		return -EINVAL;
 
 	lse &= ~MPLS_LS_TTL_MASK;
-- 
2.53.0



