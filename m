Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915104;
	b=SA0cPe5JtQNDNHOBF268IiGtE5Zy4xNjzQyVtURH7+Cen7S9HoxJ0iq5+bpVpsoWTeVP
	 2bdDS5C4KCto1RwRb7mvlKYJ+GOcvDAW3WTG9bUeMez5B8nu2SOd1D//w52JcHopQvybj
	 No2ojeXJUDAuBuNUCm4su71ozxRPZxVbetfTiRoPpsS3XkCbEScgS3taDnzRYKG9DooSB
	 QwCryZ0AsLy1uNpt5KPlc6pZZQm72I33EqhUXc5n7le6/CDXYtY3x9FLKSvuXThvNg2pT
	 0eXqy4RX+IeSuBNYKo6aRp3H9M6qi/pvJepYyxAp8DHwPChfrmM9jfvE4NkSFRc+C+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/88slGoSMGAXyYygZysEnJ0g5q2/ASiHnzpimAsILzk=;
	b=xi9I/4sCboxYllAkzoGaWsoxJccp3ZkCoGZnrIPrCtco3qiGX75Dh+quYzHF6RV5Ubzx
	 6AlJ8DNKcI9HR+o3wBeFZHqBWgyu+UAhe5ctOvEvTKapCoJEVxUEIbPPLUNjr8MgY1GQo
	 vfzMg4KTWd0+gqJ7H+hc2wVHiNwNfl6FSTR+8cqe87Bhjl2XLtTIZrcY3Ubtmkq83ZKcG
	 uJTtXHW2/mBhCuVXLNLggBNiFPw4OpBSdotko44Y6jCl8Dt3TReg+SyXHUfxpgRE/nJsA
	 /K7PqwQ+BxSRBJt5exVmEE1gwOwrk5VJ6oOHVuwWVqUa+a2hrx0AcaZeCMOUSnl4yRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tq+vCFrH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75A8606A31A;
	Thu, 10 Dec 2026 15:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tq+vCFrH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283141F00936;
	Thu, 10 Dec 2026 15:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915103;
	bh=/88slGoSMGAXyYygZysEnJ0g5q2/ASiHnzpimAsILzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tq+vCFrHDoGch3eQ4TT2yfKH7MGObiKgBkCVLRFlpTMPK5B2e2yIACVqTkdO0nSwB
	 wT9qIcom1VRoo8wgrDe71oseTFNqCb/vuleKBQgsEqgg4ibqnM7wU0+Ku+oYY2rIjg
	 5iZ+Fudq/nIqjL40hnrb7xiUstCIhX+KUdki7ljA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 503/592] net/ipv6: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:39:34 +0100
Message-ID: <20261210134044.996877181@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index edf8efd83b4b0..408ff2d37bd8d 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -3667,8 +3667,7 @@ static netdev_features_t gso_features_check(const struct sk_buff *skb,
 	 * so neither does TSO that depends on it.
 	 */
 	if (features & NETIF_F_IPV6_CSUM &&
-	    skb_has_ipv6_extension_hdr(skb) &&
-	    !ipv6_has_hopopt_jumbo(skb))
+	    skb_has_ipv6_extension_hdr(skb))
 		features &= ~(NETIF_F_IPV6_CSUM | NETIF_F_TSO6 | NETIF_F_GSO_UDP_L4);
 
 	return features;
@@ -3770,8 +3769,7 @@ int skb_csum_hwoffload_help(struct sk_buff *skb,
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



