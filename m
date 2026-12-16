Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441600;
	b=uPL945D0HudL/LYyxS+61eV+P2VHR7f/KzjKT0Mt8WMX4wUVgLAgVdlmZmRBqGgmvH1T
	 /TCw3E9se1ZbinvfDX3+L67k8+osvc2szrFoMuu3JmNjf1xdC6/mxzkKE0fYqA9ed5c7X
	 y7OM2W+N+AF+527CMVkNMyhB4IvfBjBve2gN5Mvs/u8Kz/PWwT9R94BbAG0vku7xBTCiU
	 6ElJypCwgGyYg5N1QkSynMmHCUyQ/x9Sm0QdfUO93vc9JYxAg23Mz3k6i1vA4aP657AMD
	 30xVMZ3nLnD0TkI9wkT6gktLZPvX+lp8eDgdjBXZ9fHpyRqBPGDUX/D8vYTSmHBCVRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n7oQ52dURVvwVqkvUb85I+Sf1atKUAzB2a3XaSLtUCw=;
	b=dDzUpBM9ZWvMPrXJoSKhApB3fJzfCa/likxonQC7OOQDaDfxxjLJTyr0oTBN0HeRx8Ze
	 OJrGqenjrK4F5NAPGBo8fsyBhRI2rhn4+50QhOQxhQlZKl87z8Zc96in+LyBVZzwNtQWs
	 JLTS7rEMzHoJqd4qJXIrspr0UB7zD8TtHfMztpqbuXkJHM+D/G1bBKFHLDQ9B1zANdube
	 dRAdBoLvsKBFqlILYBbb8nvywmM8ccs43E21IQMKa9QGHu6wO7J/Rvc+pYL9l+Z72ZvG/
	 PtEnI9kmzQo7TxFcY/e+909RekJBzvt8Nuvw2mKY/79pQk/jwKbPagWOR7s5v11p5YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jv+PRofv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B78606A31D;
	Wed, 16 Dec 2026 17:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jv+PRofv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F161F00936;
	Wed, 16 Dec 2026 17:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441599;
	bh=n7oQ52dURVvwVqkvUb85I+Sf1atKUAzB2a3XaSLtUCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jv+PRofvvA8qOmUlV6rML814vYzjMInqFPjC9te1vsYKIjMFwpTksiGKjw5lh7EZL
	 yN/+Kejfy4HfVSpLayn3+Clt2uTxSEQfTWqLj+uo1IhF6ImbwnpCguWuMFhW2JDXPi
	 253n4/l0uVDdBjf5tFdBYRvFgBeWEQ04jA/57XRQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 483/747] skbuff: kill skb_flow_get_ports()
Date: Wed, 16 Dec 2026 15:49:13 +0100
Message-ID: <20261216145319.046208043@linuxfoundation.org>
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

From: Nicolas Dichtel <nicolas.dichtel@6wind.com>

[ Upstream commit 89ac4a59ca6d98091e8317bc5a342f38669e19e2 ]

Since commit a815bde56b15 ("net, bonding: Refactor bond_xmit_hash for use
with xdp_buff"), this function is not used anymore.

Signed-off-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20250221110941.2041629-2-nicolas.dichtel@6wind.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: f0c21f107b22 ("xfrm: fix selector matching for IPv6 atomic fragments")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/skbuff.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index d1831da744815..b1351b3a6cef4 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -1553,12 +1553,6 @@ u32 __skb_get_poff(const struct sk_buff *skb, const void *data,
 __be32 __skb_flow_get_ports(const struct sk_buff *skb, int thoff, u8 ip_proto,
 			    const void *data, int hlen_proto);
 
-static inline __be32 skb_flow_get_ports(const struct sk_buff *skb,
-					int thoff, u8 ip_proto)
-{
-	return __skb_flow_get_ports(skb, thoff, ip_proto, NULL, 0);
-}
-
 void skb_flow_dissector_init(struct flow_dissector *flow_dissector,
 			     const struct flow_dissector_key *key,
 			     unsigned int key_count);
-- 
2.53.0



