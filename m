Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440471;
	b=sO3aDrdUiObyyr6vy2UknDGTATgdaBOaGBs6uGIWYIKepDAK8mjugv9P9MKQ+Vkb1Q3C
	 sUFMAr5CMFDINX8rQksjtEWljKwR0iD32CexphWG28NAHMf5iZPTuQAYXPq4OpgMV5q2b
	 BIKoBNLTzeu3VC8GRo7o+zvDJ3jb5RrQC2r/HRQJaY3CV3Ft2KdJbkwhdHoW0xTWA5Mdu
	 XsBd5Tuuzxyf4wqV3NQq6J33xzrKFehgmtcnu8HDzCfdXTeHvg5ILM5vlhdRf/94veu5j
	 eSfo6/v0TZky7BlU76WJhgjml8tXbcECx44EPZKC9/X2JVM+jqPyeqSkYRVZUJHEjig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xxOZazNMZD99w6QN0msO4z8FJx1rd6RZkc4eenyT5ac=;
	b=EqkLpl7xrs/ItO4Rq/BJF37lO8oRNYOFeeOcA929AWLd2L5toVZQwE9++udcxIE7zbyd
	 YNIQP7vAY2abLZfmuGiy8qRMZ/PaGHuEhH5duQOGiOjqkKkxWd3WnI28a1qjvNqliST7U
	 XQv3nUJEhVfanF0t2RBsP+TADwtEN80TcWbRwUsHqUeJ0gdC3/Q7NNjoxr7GgZw1UFJ8a
	 VaOC33Vmx4LPz7Ygzw77UGb6FVabO549bG7MpZFARdArYbgtD4KXSM6XV6XajF0k97jEn
	 uIHhe+0zIKX+8zk7i1FYIUE09K8bPSc0YuZvTfNI8eOA5sl2TpLwuCc9DN1j5X9m3gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AelcSVHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2532C606A31D;
	Wed, 16 Dec 2026 17:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AelcSVHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BCB41F00936;
	Wed, 16 Dec 2026 17:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440471;
	bh=xxOZazNMZD99w6QN0msO4z8FJx1rd6RZkc4eenyT5ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AelcSVHF4DA0EocP0sZUEttjdSrBlWFwyVG+kQv1Keacdh67OWxtBb0ElxlfOAfON
	 TiM8+f0O/mu63zrKGX0JmZUn5oIJjI/9/fCxjewbA3YpZf5S3VAv154ZZq/AUmTEQK
	 QUNpvi5wRfW0r6uIlf7tNH4vyxZmY0DbiXT+ABno=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damiano Melotti <melotti@google.com>,
	Eric Dumazet <edumazet@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 080/747] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Wed, 16 Dec 2026 15:42:30 +0100
Message-ID: <20261216145307.832244829@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

ip6_forward_proxy_check() calls pskb_may_pull() which might re-allocate
skb->head.

Reload ipv6_hdr() after the pskb_may_pull() call to avoid using
the freed memory.

Fixes: e21e0b5f19ac ("[IPV6] NDISC: Handle NDP messages to proxied addresses.")
Reported-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260505130056.2927197-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 46c898c1f899c..798425aa962c0 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -449,6 +449,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -562,6 +563,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (READ_ONCE(net->ipv6.devconf_all->proxy_ndp) &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev, 0)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0



