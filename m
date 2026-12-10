Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916574;
	b=HQ8nxpHriM8Uv6UDixb5cnle16CyUp/ZndFFd+tDVPKZ4aiuWGUMUfjvysqZjbQQ+lus
	 X4eWjKSBVe8Ck89yKtplCnCwMMfe7QvbfItShIP1hJDXbLTa81iTyIOOTCr+AhM9BZ8ps
	 pzVWSGpQcPjdZ7dWaOtJ8nljkkFn1V6k5SykAutt2evVHppere5EqRZYsNNghFzv2HF2a
	 5WB9oltifc2r++aghod9uq09pLkGy30b3WhGx8Hj/vQkenOF3Rk4BprXjfaQw3dJprmdz
	 U0435UlTggFrbmnTw3qjiQRnt4/LGspLFN6p7SAKh2eTkK5B8G2sy5n91tu+thir4zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DHab+14XgjPXtReSKy6832jLBrkLWqIFMXHs2hsQ+lA=;
	b=Ds3FzVtfMxDo5AJwqmnWEelC+H7/V7VxI86KZlnKAOEb/nAqTxB6L0RSKhM2yH7KKzJ3
	 AXPIKv4WMDsM8drf1ODiVzm+IZpPFxPiF8Mk/FUNVFzpq5uPp6sn+ox/6jAhGByKiFt2p
	 OEXUzSxvb1zWLLTqNhPYT8s1ILTHR4RxSyKb71vU4iAypLXH3EKtbzPwD1GMXdSClYNRo
	 KmM++W786BnrT0+VROwMJcFR121FHcPmQewyOjf4fTPa/q5GpN6vcODBTad9iBztqHN7D
	 ewvFB8t87ipvc4QcPOQ2DFIsWCx0ASEZUNGE1QHwdYzNc+tT3z5heqtDPmgbkJxDNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhhF8F+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1263606A32E;
	Thu, 10 Dec 2026 15:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhhF8F+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3F81F00936;
	Thu, 10 Dec 2026 15:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916574;
	bh=DHab+14XgjPXtReSKy6832jLBrkLWqIFMXHs2hsQ+lA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vhhF8F+yT/keQwSX6hht+HxzTOaX4KWS7mD93fYjgl7mGoPmqaS7UP0aLuTpJx4X3
	 NN92k0ckyQdW1iA2DB9du4FPpa0+ZN6iXFiX5njoyRsuFxLYWig9QpZEDVJ8ckpcki
	 4Zk91BvQ5LUl3hGJSGtOztVu+I0IUH8P9TdAAUx0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 423/502] net/ipv6: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:39:31 +0100
Message-ID: <20261210134034.385711202@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 3d85a5de57054..5fce3c474fd41 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -3629,8 +3629,7 @@ static netdev_features_t gso_features_check(const struct sk_buff *skb,
 	 * so neither does TSO that depends on it.
 	 */
 	if (features & NETIF_F_IPV6_CSUM &&
-	    skb_has_ipv6_extension_hdr(skb) &&
-	    !ipv6_has_hopopt_jumbo(skb))
+	    skb_has_ipv6_extension_hdr(skb))
 		features &= ~(NETIF_F_IPV6_CSUM | NETIF_F_TSO6 | NETIF_F_GSO_UDP_L4);
 
 	return features;
@@ -3732,8 +3731,7 @@ int skb_csum_hwoffload_help(struct sk_buff *skb,
 		return 0;
 
 	if (features & (NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM)) {
-		if (skb_has_ipv6_extension_hdr(skb) &&
-		    !ipv6_has_hopopt_jumbo(skb))
+		if (skb_has_ipv6_extension_hdr(skb))
 			goto sw_checksum;
 
 		switch (skb->csum_offset) {
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index 3cf0ef38bcd03..b093de28c6078 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -113,7 +113,7 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
 	struct ipv6hdr *ipv6h;
 	const struct net_offload *ops;
-	int proto, err;
+	int proto;
 	struct frag_hdr *fptr;
 	unsigned int payload_len;
 	u8 *prevhdr;
@@ -126,9 +126,6 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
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



