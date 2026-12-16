Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439348;
	b=VDjorsdkZfuW4DY33bivSB2X0Hzl64EZ4BiSASDhlisjhhFzyj0eLs2uOsxLTv5jycOn
	 Ze7Gu/6z6i2HhY/Etgysq/y9vu6bvvBaIU6uHdUgoWPU1bE5JUXR0ajGcTWfihajqAph7
	 jehduHfGvYhL/xPZKZczksUnQ53YZ6bG0Cf4uChd6dxqFRY//TL0abBjxv7w/kBS/OG0F
	 1TPVk/fFnkTWxdZG2CxwbgUB7CAr8DLF+522KsMJqjjFJbO3C2LyIUBa3/hHSdM3gHTvq
	 pNMxujMYraN9FE3hWsSIsYJTCB7pm8Vg5qGtpDI9uOAnVLjQHLmq3gkEWvQH4yqppVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZHBPH3Kv1B1BH3MPCmNZxcT6n8PIdISZRY0YAFAa/jg=;
	b=tTTYAcVQYJNJTuLds0S3LmOUE8QOhOgMul1sj6xJYEsL6LjmhbPwfTaTazBhbqhsHKBg
	 zVIp3oSAhHLMZ8PZlOJbxRxinFKooZ64oL3K13tBa8hMw/MvBTkVcYidTG7FnTGeCFdim
	 PuG9RfSihXXVNNK6ggl++BUre1JR5d6zPdIkZoVZ77igIx110McqVkc4WhBlz4WQkSvwq
	 9s0aB5MSJZ8l7edsdASIIsrC9gQvsO9604xC+ioOqihFe2bhi0vnlPPLNfSUqT1+aDxr3
	 J0sgAt5y91B3tWD7tFlhJVlqkrrFjrHAX6dq9B5xEJ5osTLSLDGXCtLlw6m9uXQQHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wTZPmcUv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EE4606A33A;
	Wed, 16 Dec 2026 16:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wTZPmcUv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18B41F01562;
	Wed, 16 Dec 2026 16:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439348;
	bh=ZHBPH3Kv1B1BH3MPCmNZxcT6n8PIdISZRY0YAFAa/jg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wTZPmcUvkGCjyzxuuaaqZGl1Y+DQT0DPGmMAIeVjwsEHeyy6pjYnvAarZv2u46dRG
	 Gx3/TNTeg+gkqp7ZUTz96klg4Y4P73/eW3TgprMBeCxRCTBuRit4j3VJPUYWRemw12
	 Ra9l5qDoMEJ9Zy/1wci/xqLE0aQJBDS1/+zh7HSk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH 6.18 664/986] 6lowpan: fix netdev_priv() type confusion in lowpan_event()
Date: Wed, 16 Dec 2026 15:48:43 +0100
Message-ID: <20261216145344.815995251@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


