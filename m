Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436737;
	b=jHmBwduBWZOnNMq+eNzFd2bS0n1tawGv10cK9gFPS2LhG0suwnejA9OyoK+HZnNRvJ9c
	 Byqhhh8I9XIZiYIVb+5BQ0HAYT3r2X+pq8hIwehesbjjxpYF+WU2LRrJ5cIE4QhzOz1kK
	 0gcIrqtC2oSFxxcdATwpUePOh5yYgfx/XAMQFMGuTJ/mUGngWxQayi7HJScfWkNBclZwA
	 d0oTltfnqdkrwfEHq6M2DgaLDzCvL/LqMPcM6TBv20pgC/NPSWWjLvZPrGThWsRhkAXGk
	 N8K5/sIUCYt/c1oOgxehFCp5ch7L0bijBjcSN+AzGO7QhjIlr2FkobpI0IptnfDqecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4sLl3m8O3U6CLGuyAmEriPAWy+bfk4FQBRBA2IyaiPE=;
	b=ATqd7BM4RdvyEV2YBT/Xop2d6UF8Eg4HerzhOJOImuFJkMzISpmdlEd1epRX8YLYCDuN
	 RSShp+1prcEyRq6DzBz8TBEsFYYSsB3EZy5MKXZ8fk0x7LmhHLPlWUl6wSVrZYtPz6SAO
	 Pq0vW/xkNPCMCuvY3ttKlFYva0tb2DhOe09gMFxdR1Eikgsw82pr233YkcQff2WdwHnlk
	 r5rkDZqu71tvHYXjCzLjPl6RswaqfIgBa/g6qVcKo20OwDWLiZRLtbGijFHX4bOkXY4tD
	 19amHl2R9+8XmHeYR9Ee3zDuKF0txJ2QR1AFkfl1hmGIfaWm42AokhmgaM/KkUPPg2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DcpCkAh6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6D3606A326;
	Wed, 16 Dec 2026 15:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DcpCkAh6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9404F1F01562;
	Wed, 16 Dec 2026 15:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436737;
	bh=4sLl3m8O3U6CLGuyAmEriPAWy+bfk4FQBRBA2IyaiPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DcpCkAh6O/nYvvhYOAhnJyUq/tAKPMw+/hfDjxk9hRAMVFG312Y5pD8+WfZtPvzjI
	 Qcs9Odaod5SIbZ7cgD/nlgDiaisfdPz9lC28SKRTwvVh24dSuj16/yr8Kec772z1CN
	 GC0bZdmzokPXWOjW1UyZtzBDnEikCAveFrLofh34=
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
Subject: [PATCH 6.18 040/986] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Wed, 16 Dec 2026 15:38:19 +0100
Message-ID: <20261216145330.509336012@linuxfoundation.org>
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
index d2a70cca87906..f683492f82ca0 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -449,6 +449,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -563,6 +564,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (READ_ONCE(net->ipv6.devconf_all->proxy_ndp) &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0



