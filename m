Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913322;
	b=uKrxg14M5hlBzbeNsaLCqQWn5B/+rXQ6qicfO5l9zDdUEMWtQWoRIsr2Wj8/LMItMTZ4
	 bIrIBbCfmq8d0ySfpIllFi+O+IGoPt9r+Fwjmw6MFyfUhyocGI3L67Rbe19Mw3nKCs80l
	 xEabxf1hm29T1FsJd1UAgT9Leu9KIYGHZwBHUKcBJftB4/+nc1oGwCasw0XX6+sVnZor+
	 RW+nXUGk3jWq3H/U6RBJ1jeG+cdFokxF2u4YXdiVgnnjQquDpBRzw+MdiAn+ExB+jduI+
	 s8ELAtBIxNJVtOBNp2y6aqAjP9JnZlX7tl62BeuO1pZZvaZW+VsaZUeEurs2madVvfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lI96yf64i+oPEnWcSBGHzxDDgOjPy20R1kYBTfGkGv4=;
	b=Fi0GOF3GhVsZY5Hbk4T9yy5yo1a7UyqoHgyGVJUPz0bAKaF1NcbSO2x8MCSC/kq5GP0u
	 nPQ3vc8lGDbYCndHOAMW6g47v8VXQ7z3cpiwsIbgR0usQ4HapJO+H8gPScE3wuKWgsLdh
	 prMS+7mJJQAlwQOG8zesbDPTZ3OPKEcV6roW+xFFbObk2MYkhlC7ZrnD/IZ9QDYTYZctz
	 +tBRnG5vQQYI18xwxGwDiHJZRq6pGplYwnBm1jg6fJGXnPKKmpSplm0VZjOGDHf77H1ea
	 HM/F91jZUstySN71YIV7wvO2AqkMq4h2tCVBvo2KPbBg1nDHOMgdMRwNgrIVCX3KF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vHlWP7+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CC9606A31D;
	Thu, 10 Dec 2026 14:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vHlWP7+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24AEE1F00936;
	Thu, 10 Dec 2026 14:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913321;
	bh=lI96yf64i+oPEnWcSBGHzxDDgOjPy20R1kYBTfGkGv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vHlWP7+FU3LAHGeXW5nPuEVdXspeyZY2X8ik9Bwf5KqFlrBf805L4qp3Bfgw/e7I3
	 BJ0mBuwWTT+kxZ16BZugbmm/NmTGA3G5HYER+4x4Fsr3diFQQKUQEhv6VMdy2ZjXWB
	 z/LdkDHV50SxuoXg37DS4NOsvzrew6PVwx2W3i2Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 455/588] net/ipv6: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:38:47 +0100
Message-ID: <20261210134043.491215382@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Alice Mikityanska <alice@isovalent.com>

[ Upstream commit 1676ebba391dee944988ce3de1c23e038a3121d3 ]

Now that the kernel doesn't insert HBH for BIG TCP IPv6 packets, remove
unnecessary steps from the GSO TX path, that used to check and remove
HBH.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260205133925.526371-5-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/dev.c         | 6 ++----
 net/ipv6/ip6_offload.c | 5 +----
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 3aa9333579313..bee6cadf5e227 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -3856,8 +3856,7 @@ static netdev_features_t gso_features_check(const struct sk_buff *skb,
 	 * so neither does TSO that depends on it.
 	 */
 	if (features & NETIF_F_IPV6_CSUM &&
-	    skb_has_ipv6_extension_hdr(skb) &&
-	    !ipv6_has_hopopt_jumbo(skb))
+	    skb_has_ipv6_extension_hdr(skb))
 		features &= ~(NETIF_F_IPV6_CSUM | NETIF_F_TSO6 | NETIF_F_GSO_UDP_L4);
 
 	return features;
@@ -3959,8 +3958,7 @@ int skb_csum_hwoffload_help(struct sk_buff *skb,
 		return 0;
 
 	if (features & (NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM)) {
-		if (skb_has_ipv6_extension_hdr(skb) &&
-		    !ipv6_has_hopopt_jumbo(skb))
+		if (skb_has_ipv6_extension_hdr(skb))
 			goto sw_checksum;
 
 		switch (skb->csum_offset) {
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index 0ef409e4295e6..9138516e93e40 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -119,7 +119,7 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
 	struct ipv6hdr *ipv6h;
 	const struct net_offload *ops;
-	int proto, err;
+	int proto;
 	struct frag_hdr *fptr;
 	unsigned int payload_len;
 	u8 *prevhdr;
@@ -132,9 +132,6 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 	if (unlikely(gso_recursion_inc_test(skb,
 					   IP_TUNNEL_RECURSION_LIMIT)))
 		goto out;
-	err = ipv6_hopopt_jumbo_remove(skb);
-	if (err)
-		return ERR_PTR(err);
 	nhoff = skb_network_header(skb) - skb_mac_header(skb);
 	if (unlikely(!pskb_may_pull(skb, sizeof(*ipv6h))))
 		goto out;
-- 
2.53.0



