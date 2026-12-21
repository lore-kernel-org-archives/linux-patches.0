Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870050;
	b=wQypv/uN7hKbMIwahRi9kLpRfu0PI4Q5jMay2ZERkT1Qdssp4LZHqf79wKfG0AAfCbzq
	 RMGmpRmwf/iG+aYHxDY4GWEatzQ7nFs/cBphWTxHA2626TPCV5SPLtRbplZ+Ml1SMbcGn
	 OUdrV0HJCNd4CT7CxoBiymMQt7igtvasSw9gfYxzrV9ac30bWugdgZB29kupSGfjf/jhc
	 5U92lx+I9Ymbvhc9CPP5X+8xBNYZM1TkP43VXD2Iwh7gSdPZL8VrDeMpmbwqc4X30v4Fj
	 9UNccSzY2GtbBV1uIXCIii2h0TS3pHefRjoz/PFoiLwKFGP20zXdkkVNEg2/+Ek6BvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/tHK6d+wx1098BYhBPV7lmxbGwc2mT3DZlYRPmPGHqQ=;
	b=csQmuoilCSpo6OmIIlsYWI6NyXSDj+XbZmXbfLRDhnQoaetw9we5L2FhToddzbuNyN1q
	 RjPxdPJFf5GGULgBOadZn4PMgyJsdPKXAR93sA5M8lhUUPfB9ui8HfZ/CH9lK2wmjrhcP
	 cuPfoTaq3RSjKwrh6EyxwaMrtPOfLdzvEgIKxrBGRJp+cnkxsLYY0Q64HkBJgeey0hEc3
	 /QNzxy8FEyo7BM0B6ewQAOhwOMxEVS9HoKRS+WDZuQRVMq6tPvUvtEeA51MXeV61d9P/f
	 YQxP4fgMvs10lDB6tVIbQ5OdiZEmPyPIDd5iBVfSGk6ZzRbuKk41zGuUPi/cNO5i/6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qNvDUr5M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1566606A31A;
	Mon, 21 Dec 2026 16:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qNvDUr5M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2B61F000D9;
	Mon, 21 Dec 2026 16:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870049;
	bh=/tHK6d+wx1098BYhBPV7lmxbGwc2mT3DZlYRPmPGHqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qNvDUr5Mu6DhC87rercxry9Q87B/X+dpZoX8STgsK1Yr6gsf5hd+4BNbPU4ykt4Qf
	 mFBtji7cMhxyLkgQO4YfZoW0Od9GKvlfMUHoic3urMKELq6TG4/YIzrsGxh6XsZ9/1
	 LGMnapReeJlXPtWEChG5+MYRl5WMCTWQYPwQJIFA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dickson Wu <dickson.wu@certik.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 282/336] net/sched: protect indev name lookup with RCU
Date: Mon, 21 Dec 2026 16:53:43 +0100
Message-ID: <20261221155109.934856645@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Dickson Wu <dickson.wu@certik.com>

[ Upstream commit 8781069abd894082f13ec5e17aafd776347b52f2 ]

Flower filter changes can run without RTNL. tcf_change_indev() calls
__dev_get_by_name(), which walks the netdevice name hash without RCU.
Concurrent alternate-name removal can free a hash node while the lookup
still follows it. An unprivileged user can trigger this from a user and
network namespace and crash the kernel with a general protection fault.

Flower chain template notifications can also run without RTNL. Their
dump path calls fl_dump_key(), which uses __dev_get_by_index() and then
copies the device name without RCU protection. Concurrent device
unregistration can free a device while that path walks the index hash
or copies its name. A concurrent rename can also change dev->name in
place while the dump copies it, even when RCU keeps the device alive.

Look up the input device under RCU and copy its ifindex before leaving
the read-side critical section. The fw and u32 callers can also use
the RCU-protected lookup while they hold RTNL. In fl_dump_key(), look
up the device by index under RCU, snapshot its name with
netdev_copy_name() under the rename seqlock, and put that copy into the
netlink message before leaving the read-side critical section. Export
netdev_copy_name() so cls_flower also links when built as a module.

A reproducer is available on request.

Fixes: 92149190067d ("net: sched: flower: set unlocked flag for flower proto ops")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Link: https://patch.msgid.link/20261210-sched-flower-indev-v2c-v2-1-8ca0f8d95d1d@certik.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/pkt_cls.h  | 10 +++++++---
 net/core/dev.c         |  1 +
 net/sched/cls_flower.c | 12 ++++++++++--
 3 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 7f0c422307f45..eec0c0e3b375b 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -570,19 +570,23 @@ tcf_change_indev(struct net *net, struct nlattr *indev_tlv,
 {
 	char indev[IFNAMSIZ];
 	struct net_device *dev;
+	int ifindex;
 
 	if (nla_strscpy(indev, indev_tlv, IFNAMSIZ) < 0) {
 		NL_SET_ERR_MSG_ATTR(extack, indev_tlv,
 				    "Interface name too long");
 		return -EINVAL;
 	}
-	dev = __dev_get_by_name(net, indev);
-	if (!dev) {
+	rcu_read_lock();
+	dev = dev_get_by_name_rcu(net, indev);
+	ifindex = dev ? dev->ifindex : -ENODEV;
+	rcu_read_unlock();
+	if (ifindex < 0) {
 		NL_SET_ERR_MSG_ATTR(extack, indev_tlv,
 				    "Network device not found");
 		return -ENODEV;
 	}
-	return dev->ifindex;
+	return ifindex;
 }
 
 static inline bool
diff --git a/net/core/dev.c b/net/core/dev.c
index cab8f872b86ad..8a279d0a86e71 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1182,6 +1182,7 @@ void netdev_copy_name(struct net_device *dev, char *name)
 		strscpy(name, dev->name, IFNAMSIZ);
 	} while (read_seqretry(&netdev_rename_lock, seq));
 }
+EXPORT_SYMBOL_GPL(netdev_copy_name);
 
 /**
  *	netdev_get_name - get a netdevice name, knowing its ifindex.
diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
index 3ebda12ecf2e1..a17e403b1e191 100644
--- a/net/sched/cls_flower.c
+++ b/net/sched/cls_flower.c
@@ -3452,9 +3452,17 @@ static int fl_dump_key(struct sk_buff *skb, struct net *net,
 {
 	if (mask->meta.ingress_ifindex) {
 		struct net_device *dev;
+		char name[IFNAMSIZ];
+		int err = 0;
 
-		dev = __dev_get_by_index(net, key->meta.ingress_ifindex);
-		if (dev && nla_put_string(skb, TCA_FLOWER_INDEV, dev->name))
+		rcu_read_lock();
+		dev = dev_get_by_index_rcu(net, key->meta.ingress_ifindex);
+		if (dev) {
+			netdev_copy_name(dev, name);
+			err = nla_put_string(skb, TCA_FLOWER_INDEV, name);
+		}
+		rcu_read_unlock();
+		if (err)
 			goto nla_put_failure;
 	}
 
-- 
2.53.0



