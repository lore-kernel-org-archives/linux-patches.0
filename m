Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443521;
	b=ST53SJAnV8Dj0kV3aOIWOv7SueyZ9G5l024QbYV2e19eThq6t982mCJI0srAbbGBV8rB
	 8b9nIDcoPLW7XzznEBmA6Rx3kahQ34wpquq2LWK1ZREwcBr6olStdUac8BEDtfvNZUJd7
	 Mzqs28WdI0i5BCKw68Ah8urUzvMrCMXzQbe9PmcPkTdVj6EXYtqlyk8qpiyevwyiywg0K
	 ObgKfj/QAFf2xk3Em1OK5hRk0STkKSm8uS2VojoT53nUsDDVcCA8GJZavTyHbyOJ9x8Hh
	 l2hLjGTYjO9V8m6wN1ut7GWs2a3WQEJ0u3YETydb/HCyx875pj7jbKdm+OAXgWpJ3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ar98KOnKCvsOWN18yBxDsrj11E1VIz9e2HKfDkmR+DA=;
	b=ISCSTCj+kRkKOPa2wQjSYJ6mKs2mLJ6Mj67Q/eyxAG/YPEVR4EPDiyXbcn51FRrCQsua
	 tJrWrnItsB3qhs7zkUMYs5luCY9gYeeLzhJYdl3Uxsm8e4sSR1rDU9S29Yez7OYkgooGP
	 ljUTBfZMjHkrw1U1PjNAz/CeYmTbMf8UoyQ38TUsxsCnbYKVNQpbXwcs/6n71YYUWqC/j
	 paTKzd1a14jEJviwmmu44EVYea66iofBQer2as7MzlgVfgpq15WAsza3OOIr8NRrN7tdt
	 FVO0nHxP0GkH+4J4LIf4csUGgEFb4pwuyqnmB0rzdFyIF5T0pqPXMnIYv5jcWJFXjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GwC+1oHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FB5606A681;
	Wed, 16 Dec 2026 17:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GwC+1oHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4EA1F01562;
	Wed, 16 Dec 2026 17:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443521;
	bh=ar98KOnKCvsOWN18yBxDsrj11E1VIz9e2HKfDkmR+DA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GwC+1oHvPie8JJHIMcZ4uld/EBPIBw7lr9QYnkULSOZBZgG4mDGWilx4lbDKY7F1z
	 GR+wJgRpESjc8ybDmbvlwYH61vowZrnxOypj32d/XzYOXNY5GDevT2ruaER04TA80O
	 MYZQ2szqUYFHtx7nMCwc3VoB3LKjTAayz0AG/UL4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 416/631] skbuff: kill skb_flow_get_ports()
Date: Wed, 16 Dec 2026 15:49:52 +0100
Message-ID: <20261216145305.072954709@linuxfoundation.org>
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
index f3d621d9654bb..b998d392a2c2c 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -1509,12 +1509,6 @@ u32 __skb_get_poff(const struct sk_buff *skb, const void *data,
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



