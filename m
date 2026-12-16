Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444462;
	b=S8l07DkBaL1BPu0lhXyINcH6sfHpVG0XCmco6DE9vPAoaIpSq4n1+7X2l5RhixTqRu7M
	 sJzfNTMAKphAjzkdxv6mzDONFruvg0QoWQi3CgGSHA2oC4Cud407bBsZnR2pm4SFTcl9D
	 l9CLYcwkHJ1GgecksQ9n9mnVJwz3ytjHTPUm1hddXLzbYNkiFybbrG9b07XPpApWzpRm1
	 Ex9JMNeUPBFvr0K8v1u42KlN7KaCoQaIMBn8FrjtW3H0bwgE3V65Lbf5y3NRm0jZ9k4GG
	 Wke2pJHMeeuibboiY/sobn0EQDtOmiG7i5N2c4IzK1rBjZLg08m+17ORQZvgC4DnV2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DAJ45OxIk5n5TNfvdxxKSvGe3bx6q+Xx3479EXYZgX4=;
	b=Oc0QTwYfEpYwy0j5WsOLKRhEFU9i7A1qbk1aDhuvgC0gJjF/ij5N3SOAdvuuAEyIQ7pl
	 qXCFoyRN2vsd9QdbIApmn/RhkMKkidV2NeTCKwn8rxp17oal0X6mLcvT3urU7OQZdwo/B
	 pgLe6AzhayAMefp0WzEnpI6z7E4Mxs+zCOj2Z75iRMpSEmOKp8WeBs4WtntNcxi+TRcU9
	 6HEwmrIuqRoFR44GJ+XSzZrLnYMOz7+BQc0v0rFRoikFjS2BD+W35I7HRPofeU4jCPrJ3
	 53U0IRZMdwzgE0yQa8LdGq8gr5/BZ80pds02gDspN5m75ASRNhE+VIX8v2HiCU8OKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RVeSLdJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00E5606A322;
	Wed, 16 Dec 2026 18:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RVeSLdJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532B41F00936;
	Wed, 16 Dec 2026 18:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444461;
	bh=DAJ45OxIk5n5TNfvdxxKSvGe3bx6q+Xx3479EXYZgX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RVeSLdJXlNfrj/56dXY3w4Zc9Wga8PEAcYaV0V5S3ugb0ZISQFheovLtkrX6Aznqa
	 VGJzUNG6kGU5dOtitXOGs1Tw7fe7trK4typtZlF7bMCq+LO+bqkfFeExPRce9KbNSB
	 f7FUDyreqFvQq+rPxachg54uRcu+CapmP4xxoHZ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 116/540] net: gtp: Move net_device assigned in setup
Date: Wed, 16 Dec 2026 15:46:13 +0100
Message-ID: <20261216145249.233032888@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Breno Leitao <leitao@debian.org>

[ Upstream commit 81154bb83c4436073b294acddfbcd0c7b821cb59 ]

Assign netdev to gtp->dev at setup time, so, we can get rid of
gtp_dev_init() completely.

Signed-off-by: Breno Leitao <leitao@debian.org>
Acked-by: Pablo Neira Ayuso <pablo@netfilter.org>
Link: https://lore.kernel.org/r/20240305121524.2254533-3-leitao@debian.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: a9b43e10b3b7 ("gtp: don't account echo responses to the ingress device")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/gtp.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
index d9778d25a0d2b..4143d254f6a56 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -722,15 +722,6 @@ static int gtp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	return ret;
 }
 
-static int gtp_dev_init(struct net_device *dev)
-{
-	struct gtp_dev *gtp = netdev_priv(dev);
-
-	gtp->dev = dev;
-
-	return 0;
-}
-
 static void gtp_dev_uninit(struct net_device *dev)
 {
 	struct gtp_dev *gtp = netdev_priv(dev);
@@ -951,7 +942,6 @@ static netdev_tx_t gtp_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 }
 
 static const struct net_device_ops gtp_netdev_ops = {
-	.ndo_init		= gtp_dev_init,
 	.ndo_uninit		= gtp_dev_uninit,
 	.ndo_start_xmit		= gtp_dev_xmit,
 	.ndo_get_stats64	= dev_get_tstats64,
@@ -966,6 +956,7 @@ static void gtp_link_setup(struct net_device *dev)
 	unsigned int max_gtp_header_len = sizeof(struct iphdr) +
 					  sizeof(struct udphdr) +
 					  sizeof(struct gtp0_header);
+	struct gtp_dev *gtp = netdev_priv(dev);
 
 	dev->netdev_ops		= &gtp_netdev_ops;
 	dev->needs_free_netdev	= true;
@@ -985,6 +976,7 @@ static void gtp_link_setup(struct net_device *dev)
 	netif_keep_dst(dev);
 
 	dev->needed_headroom	= LL_MAX_HEADER + max_gtp_header_len;
+	gtp->dev = dev;
 }
 
 static int gtp_hashtable_new(struct gtp_dev *gtp, int hsize);
-- 
2.53.0



