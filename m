Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443532;
	b=wi7xlkZWjeGtqO/D+sdQVezNu8R5eWhbSS24BxrbdaP3BSwjgaxoF0MeGXFn6CPv8r/m
	 lgEUTpDUDUZ3WRFlz3kLNjJGWXU5EI2ptFpqWRDm+i6ZE/wV30mb/7CdLNQxtqT5Pa4Cx
	 LYaxGDD508mzIhDGOqOR3tXEUHLwYFpMxE15ccNHH5aSr1SJoN3E4nLJ4kO+LRv4jQRmI
	 Bs98UfuP1aW1g3j/fZho7VJYzKRxonO2Onf7amiwckgXGjdDr8ebSzzAUjxnUdMAZhMbV
	 ojH390BUBR4GYo+ihUXGaccuPUE2c/7EWOTS9yyhlilCohBF498+PiEWQoD7FsZXU+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dij3+D2Wq6jACXnCmeEXgT9MYHOutKTIwWb5ia9YE5I=;
	b=lfHxiiPWIKBrb+OCgmw0+bwXMQ0sSIxo9X/Fc6HoWyaCV9N15HeRh3WyboosrzqLXm2Y
	 DA37aV/UIflOPJ3T+99pahJJl8zKcnDAHnYVkmZVxilLRKx9iPxJ1ZPoPwiIZUVOfpL9E
	 tN9j1YdXNBjHnBPw73pjtQFoivBHQJ7z8foj1vu8nghwUz7dKtZdaX3HEHGaPcwh+wmQf
	 cLdthcehgo0mUQao/otxPXs+lEM1LI8o8tDL63isu1hdyzgvN+rZuBTMG1tW9y2t6tA58
	 2nOoQ70lzv9abg0P6MzwEY99h61xAuU9tEXq1yYCZuoXmCtD41VvgWsbb9rQc8f/FWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wTgRjafA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEF3606A324;
	Wed, 16 Dec 2026 17:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wTgRjafA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B951F01562;
	Wed, 16 Dec 2026 17:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443532;
	bh=dij3+D2Wq6jACXnCmeEXgT9MYHOutKTIwWb5ia9YE5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wTgRjafAmRXSU1yHcaLQc1oCi8w/hQXBCIqF1qPBrDpq2eISxLiK9dmC7oWo/NsdU
	 0UWUUJheh+9mwRhte/CWXgbalbNcKIWbt6OHQFuX7FzOtyxXZE/yvPVwnXVru3bj43
	 wnL831s5sMdkGGWuWaQbKY3oBJW+Sdwn0/9bpFKY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Westphal <fw@strlen.de>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>,
	Antony Antony <antony@phenome.org>
Subject: [PATCH 6.6 420/631] xfrm: policy: fix layer 4 flowi decoding
Date: Wed, 16 Dec 2026 15:49:56 +0100
Message-ID: <20261216145305.170251396@linuxfoundation.org>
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

From: Florian Westphal <fw@strlen.de>

[ Upstream commit eefed7662ff223f70ba8b1af07f1a096a5ece588 ]

The commit shipped with two bugs:
 fl4->fl4_icmp_type = flkeys->icmp.type;
 fl4->fl4_icmp_type = flkeys->icmp.code;
               ~~~~ should have been "code".

But the more severe bug is that I got fooled by flowi member defines:
fl4_icmp_type, fl4_gre_key and fl4_dport share the same union/address.

Fix typo and make gre/icmp key setting depend on the l4 protocol.

Fixes: 7a0207094f1b ("xfrm: policy: replace session decode with flow dissector")
Reported-and-tested-by: Antony Antony <antony@phenome.org>
Signed-off-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Stable-dep-of: a1fcc50e87dc ("xfrm: fix IPv6 first-fragment protocol decode")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_policy.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index beeca578ff436..f1a3bddb8a3a1 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -3448,11 +3448,18 @@ decode_session4(const struct xfrm_flow_keys *flkeys, struct flowi *fl, bool reve
 		fl4->fl4_dport = flkeys->ports.dst;
 	}
 
+	switch (flkeys->basic.ip_proto) {
+	case IPPROTO_GRE:
+		fl4->fl4_gre_key = flkeys->gre.keyid;
+		break;
+	case IPPROTO_ICMP:
+		fl4->fl4_icmp_type = flkeys->icmp.type;
+		fl4->fl4_icmp_code = flkeys->icmp.code;
+		break;
+	}
+
 	fl4->flowi4_proto = flkeys->basic.ip_proto;
 	fl4->flowi4_tos = flkeys->ip.tos;
-	fl4->fl4_icmp_type = flkeys->icmp.type;
-	fl4->fl4_icmp_type = flkeys->icmp.code;
-	fl4->fl4_gre_key = flkeys->gre.keyid;
 }
 
 #if IS_ENABLED(CONFIG_IPV6)
@@ -3475,10 +3482,17 @@ decode_session6(const struct xfrm_flow_keys *flkeys, struct flowi *fl, bool reve
 		fl6->fl6_dport = flkeys->ports.dst;
 	}
 
+	switch (flkeys->basic.ip_proto) {
+	case IPPROTO_GRE:
+		fl6->fl6_gre_key = flkeys->gre.keyid;
+		break;
+	case IPPROTO_ICMPV6:
+		fl6->fl6_icmp_type = flkeys->icmp.type;
+		fl6->fl6_icmp_code = flkeys->icmp.code;
+		break;
+	}
+
 	fl6->flowi6_proto = flkeys->basic.ip_proto;
-	fl6->fl6_icmp_type = flkeys->icmp.type;
-	fl6->fl6_icmp_type = flkeys->icmp.code;
-	fl6->fl6_gre_key = flkeys->gre.keyid;
 }
 #endif
 
-- 
2.53.0



