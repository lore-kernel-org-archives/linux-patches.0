Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441891;
	b=htC4mOzjsrdttsUDijZZnc25J6VVXfxuyG9t3GsVc7ibzH/+2okv4Iu5VdIJxBun6w8P
	 7c9LRNjifMwBBIoMsvFVzH6HrJozrswzCsYTB/7g+LW+fi6YMfDZLx7rEe3MjVlaDPlip
	 guDPtSx/m500jCb/7d3ttILNhGTlYBy9iO/xx03x/NkwEY8JIUEUB30d+2loPkCZXTj+c
	 P3hpu94m/ZcaGRD3022MHB7A+Uqrtg9vsMYENWWLFV7nb1xP/XWEf3doQiMKZCJWdMzGQ
	 vsC6FarLOBvELqvt0fHOwZP/SnDDfSignul3cA31L1e/wDmNV7sT8PEQ1CtELzA1htw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tZrHrcgc5YDFDFLQOCq8xNHNtNugg/curDTegZT9aWg=;
	b=I7NSDRYw/4V14Vpo8hUiLDjrtd6RnxMv3cztKJzUZ3qm22dkE4cEuRfACg+mwpE2JruA
	 Fq1sVYpH9mjhRUcCQDq8P0dZ/HvRuEEFTcONEtq9YVcwHPgu8GAM+aEMtMzhMaty9kz2J
	 ZYwOlvEVoFIuh/d2MOjxL2NCE6KCcg+ObaOfCRt4P9RPaIpD1+qW+3t8Ul0QaLOzSBeb/
	 H43Twv3QpalXrz5peoU8V7deSKeTVRS9tkUKEwJKA4pfy5OYgxNfkO6XevrzlbNS3jsC9
	 5L0/ZiBusuACj7Z37GLkuWH3O5G5tLpku2EZ84S3tt5VhHm/HitFFP7SJvQUPavZLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdcrjoDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA75606A31D;
	Wed, 16 Dec 2026 17:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdcrjoDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEED31F01562;
	Wed, 16 Dec 2026 17:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441891;
	bh=tZrHrcgc5YDFDFLQOCq8xNHNtNugg/curDTegZT9aWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YdcrjoDEoxpxL37ZYp34DZeY/6wvvMJ4SLpcE2UdmtxDEW0Gzcwn3W1vICeEpsf/8
	 2u9IK5OLZ30I/K4T7ELpGYrtKhbJ6Es5/0huLlvvYrnVDTgh6EUQ/EzNJ084diM0wS
	 EUoiPik4nQ81cVrwMQaWpF484XdaO53rLJMxuiPs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH 6.12 585/747] 6lowpan: fix netdev_priv() type confusion in lowpan_event()
Date: Wed, 16 Dec 2026 15:50:55 +0100
Message-ID: <20261216145321.434116996@linuxfoundation.org>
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


