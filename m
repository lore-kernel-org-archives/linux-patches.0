Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444459;
	b=nUDrue0UEhZmGCpqLzzAXo6IEN3IMaF3qAtz8Xly9XhpsLHenEFGEgQqm2iDJs++iICg
	 HRDOR6CXhr+zQZubtqbGmv/SZ06xBizXcNELOTMxIpxUazbETMpHWWMnE3f7FLLSFcCgp
	 Ah0NXRYLKTvdTXNR1F17GQgx91hwegFalxaS1Ym2yxihlJfnmB/YiLdi4iHx47/TQotjG
	 qJfmeshfFPHMdenpSCAYyJUYh+6WYnWUJ9MQXLUJFxoXeIBb8WMUy38GrINtoT/iWI2b6
	 oBF3GM3vk+9QUch3zf9cy0BZFR+BzjQ24cfQOEFg6cqpGlDK8MJrsWHN+XBsRWw3ZKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=REtpmBqDP9+7HNiSFTfs4+sh+X+9OdEbbEqonvYgTVI=;
	b=z7k34ovxLko2rhLqDFhlt/k48OT1lYQfvqEgmESxTZkcdJ/K9MQP1vOAvXpBK9ultkgv
	 UrpOd6HHHNWVS6xOCrNsLT4a/IVEsHmZxYzNa2F9S5kxirlvUh92PKSxs0K1TUgQq2ni1
	 0yryo3eVQxltPaksCG5rDoMQrq/TMOm7jY6mr3j7xPlv4/iryx5eIDpzGj2Si1H57fUfM
	 FAIMuUOIoZzWUZCQkF3zrAXXgHo/jgpnW1ibr6tjx6XfYfMysMlCmMMo3HAPQL7hEjGwB
	 UHqCXXFKgpWZnMHpTIvjGa5tmpLt+D9zWC7JA9LQe46jMH/kwmwstYqEsxmAe+N1+Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c8lTryHs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1CF606A329;
	Wed, 16 Dec 2026 18:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c8lTryHs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894051F01562;
	Wed, 16 Dec 2026 18:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444459;
	bh=REtpmBqDP9+7HNiSFTfs4+sh+X+9OdEbbEqonvYgTVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c8lTryHsDwH4jAB3mx7wF8e4Kw96moS1YWC6Get1R8jR4M17+aXO7LuQzbBYx8muT
	 SBQzZcor6aybe78ab+9Q9Wz6DRC/kTfKOI/e+CXiUK6W1geUK85PRULBTFEeNUZbag
	 ondHeMrcS/g4PfZnYdWmih1eKY1u3ptZe/vsGvhw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 115/540] net: gtp: Leverage core stats allocator
Date: Wed, 16 Dec 2026 15:46:12 +0100
Message-ID: <20261216145249.208758400@linuxfoundation.org>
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

[ Upstream commit 660e5aaea11d5ffb6ff2e95f662e38bf1a9c88b9 ]

With commit 34d21de99cea9 ("net: Move {l,t,d}stats allocation to core and
convert veth & vrf"), stats allocation could be done on net core
instead of in this driver.

With this new approach, the driver doesn't have to bother with error
handling (allocation failure checking, making sure free happens in the
right spot, etc). This is core responsibility now.

Remove the allocation in the gtp driver and leverage the network
core allocation instead.

Signed-off-by: Breno Leitao <leitao@debian.org>
Acked-by: Pablo Neira Ayuso <pablo@netfilter.org>
Link: https://lore.kernel.org/r/20240305121524.2254533-1-leitao@debian.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: a9b43e10b3b7 ("gtp: don't account echo responses to the ingress device")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/gtp.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
index 841cd3220c2bd..d9778d25a0d2b 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -728,10 +728,6 @@ static int gtp_dev_init(struct net_device *dev)
 
 	gtp->dev = dev;
 
-	dev->tstats = netdev_alloc_pcpu_stats(struct pcpu_sw_netstats);
-	if (!dev->tstats)
-		return -ENOMEM;
-
 	return 0;
 }
 
@@ -740,7 +736,6 @@ static void gtp_dev_uninit(struct net_device *dev)
 	struct gtp_dev *gtp = netdev_priv(dev);
 
 	gtp_encap_disable(gtp);
-	free_percpu(dev->tstats);
 }
 
 static inline void gtp0_push_header(struct sk_buff *skb, struct pdp_ctx *pctx)
@@ -984,6 +979,7 @@ static void gtp_link_setup(struct net_device *dev)
 	dev->type = ARPHRD_NONE;
 	dev->flags = IFF_POINTOPOINT | IFF_NOARP | IFF_MULTICAST;
 
+	dev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
 	dev->priv_flags	|= IFF_NO_QUEUE;
 	dev->features	|= NETIF_F_LLTX;
 	netif_keep_dst(dev);
-- 
2.53.0



