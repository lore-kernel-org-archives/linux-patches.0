Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435779;
	b=nstEGnf6Oa3VW5D0s8NnEa3T9uq+z3+OIH9cu4dVD9gCZj62DmKdHSZwFErsvnpfT+Lu
	 +AGm+CnPOKIT267JlRBT61HaR/eUZtYC6pHdZ6LzYHwg7fvxT+xh1X+Hr61ZhghWAyZgm
	 lStphnvEi+/ySNOTI0OJzxeq2ViYLb5msPe8UlfuUAXbpPRUIm9iKSjOuXhd2KnFyimOA
	 fG92PoHhGVIDDtCQLl+/HL9BVADI0JhTWSBmCyqkETMqtuqZCaD8aJzLZOdbHP/laCRDE
	 Q0rziT9xcj+ceQZMPszZUTxWZt1b4kUVYziSmQVdzBkN29tdw0LFKDuFiodC9uMQgBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cV+ZUaCp7946g4STjf6cti8Z1eHFiWsgYlil4dZwpuM=;
	b=wYN4sQRjwY+7RWGLVh1rJ6damNFoZq5EF27zLYB1sx4sK++eH9ckPGNIG8sxAWNaDipr
	 R/jg4nEO7Us50VD3wjTLu8iY5a0pAQyGifAfs2urIfvQ5sOvGojVqQMGnbh4LKKSNrXsK
	 Dgj5dQ3AMMB13vdNUAUBFT45cGZunIs8d3TK7HfHJcxWIyuCZrH52dADfsV7MPIbvQkFx
	 dylYs8y2tx9COlSdm5khS+jfmYh3dua8pKC+UeFf1naj2sqxXvyfnbN4bqI3T3hQw84vB
	 Rvp8P2PlfvSv7+toBajvLUGTmoko50bkKMoRCg1+mUigUE10il43exWXOnUk77RMZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X7Jj2SAL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D907606A320;
	Wed, 16 Dec 2026 15:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X7Jj2SAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15FA1F00936;
	Wed, 16 Dec 2026 15:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435779;
	bh=cV+ZUaCp7946g4STjf6cti8Z1eHFiWsgYlil4dZwpuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X7Jj2SALSfFWEaxMzWTJ84V83eh2onSSPXvPJI8SKX7GD2RUPniKeSPBsNygY8Zxo
	 PLv1oLYH7m39EasE1ql1x+XN74na0OQkm7d86Zmi4FLCUFME4vOe+t/P9bTD7pws/J
	 Iwe2ZB8bS3Dk1eisfd/gSaz23YQ+Tjc6U/6NssG8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH 7.3 0784/1124] 6lowpan: fix netdev_priv() type confusion in lowpan_event()
Date: Wed, 16 Dec 2026 15:48:45 +0100
Message-ID: <20261216145402.454937293@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Roman Gushchin <roman.gushchin@linux.dev>

commit 092207b6f1b6da952d9fd71aa92a5215e20bc6c9 upstream.

lowpan_event() assumes any netdevice with dev->type == ARPHRD_6LOWPAN
has a struct lowpan_dev in netdev_priv(dev). However, non-6LoWPAN
devices can also have ARPHRD_6LOWPAN, e.g. a TUN device via TUNSETLINK
or a bonding device inheriting dev->type from its lower device.

Bringing such a device up or down causes lowpan_event() to read and
overwrite unrelated netdev_priv() memory. Since unprivileged users can
create TUN and bonding devices in a user and network namespace, they
can corrupt struct bonding and trigger a slab use-after-free.

Also check dev->ndisc_ops == &lowpan_ndisc_ops, which is set only by
lowpan_register_netdevice() on genuine 6LoWPAN devices.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Fixes: 5609c185f24d ("6lowpan: iphc: add support for stateful compression")
Fixes: 2ad3ed59198c ("6lowpan: add 802.15.4 short addr slaac")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-97b284e0-576e-4373-b62f-eb132f482b91
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://lore.kernel.org/20261106225930.1379968-1-roman.gushchin@linux.dev
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/6lowpan/6lowpan_i.h |   13 ++++++++++---
 net/6lowpan/core.c      |    2 +-
 2 files changed, 11 insertions(+), 4 deletions(-)

--- a/net/6lowpan/6lowpan_i.h
+++ b/net/6lowpan/6lowpan_i.h
@@ -2,19 +2,26 @@
 #ifndef __6LOWPAN_I_H
 #define __6LOWPAN_I_H
 
+#include <linux/if_arp.h>
 #include <linux/netdevice.h>
 
 #include <net/6lowpan.h>
 
-/* caller need to be sure it's dev->type is ARPHRD_6LOWPAN */
+extern const struct ndisc_ops lowpan_ndisc_ops;
+
+static inline bool lowpan_is_dev(const struct net_device *dev)
+{
+	return dev->type == ARPHRD_6LOWPAN &&
+	       dev->ndisc_ops == &lowpan_ndisc_ops;
+}
+
+/* caller must ensure lowpan_is_dev(dev) is true */
 static inline bool lowpan_is_ll(const struct net_device *dev,
 				enum lowpan_lltypes lltype)
 {
 	return lowpan_dev(dev)->lltype == lltype;
 }
 
-extern const struct ndisc_ops lowpan_ndisc_ops;
-
 int addrconf_ifid_802154_6lowpan(u8 *eui, struct net_device *dev);
 
 #ifdef CONFIG_6LOWPAN_DEBUGFS
--- a/net/6lowpan/core.c
+++ b/net/6lowpan/core.c
@@ -113,7 +113,7 @@ static int lowpan_event(struct notifier_
 	struct in6_addr addr;
 	int i;
 
-	if (dev->type != ARPHRD_6LOWPAN)
+	if (!lowpan_is_dev(dev))
 		return NOTIFY_DONE;
 
 	idev = __in6_dev_get(dev);


