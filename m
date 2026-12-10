Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917287;
	b=T1f3lbcm4hW3OI+dNcnAnzSGPtp/qRTGU1l5B8d3OR2gZYuzNxfITDAsNYcfaBI1Gb4m
	 Uu9ZxiQDRXwFuvG1+erWQOfLEThsSkktI+sjdSuwoMyHzjO06gBpy85hhD4+86+7x1lhX
	 5qkRS2u2NLAsDQ6OSiYQMJak5guAPR8yoDjqGJdef5SUyF4twJKWmscTyEhSkK3tqrvDf
	 hgJadefz+6WBM+NVECRceLSQ3vwWPFrWQSEfNo1gdAJSewjajvMv6fxD1Z6fBTMYk5hB5
	 SF2Cg9x1TcGcAefHDfFZrcWn5cUGixLSrFDYGKOkHxiedoB3LeyCL4yytSq6SJjko2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1XV9qziEJo1ty8NN0vrUQlG8365Fqh11VTHW1Xv19oc=;
	b=DdVRmBlXQd7gVWJepWsTPdk3iR8GUuoCYJ4AVuvm5ZxmyfTbMCchE11Q/BkhTlJHC1A2
	 2fBVlYMH0C0lEbRLi27Md2SqUhRXvDK32J23EzHQr6cMWcyMCQhW8rnxj1j1Olrvs0KGs
	 oxeRNUoTLg4cN8+IjeribUm2goHA0kyhDZitsgSVUmSzvzC9/UAfLofrnxK3BKT3/gWf3
	 8PZqAuTxMlJiM57u22pEcS8RETv836Z+LobobgSz4L0/JN5VOkSuyjD7kDxNSrIoLNCIO
	 tNWPdfhgVfJhNgX2RGfYJpq6MVniOY8pkDCptxcpAv1MUK1/lpuwsAS2MLU+dFF8JBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m1bwAwyF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3B8606A325;
	Thu, 10 Dec 2026 15:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m1bwAwyF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AEDF1F00936;
	Thu, 10 Dec 2026 15:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917287;
	bh=1XV9qziEJo1ty8NN0vrUQlG8365Fqh11VTHW1Xv19oc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m1bwAwyF51Yelze4nhoYVgj+MutHySiT/B/8477feh3dDHrqduHsPJwQtVGuvCyxU
	 dN5oRyHJPX7EqLjeZ/6wRyWaKUdC6Rwz65lmxbOlQBtvqcccwoJcsbGXp197JoMshY
	 MlPmum0f2fT0/LpOxoDusnTx2kZj632fyLPUdgSI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 175/443] vlan: drop the promisc/allmulti references on the real device on delete
Date: Thu, 10 Dec 2026 14:36:18 +0100
Message-ID: <20261210134024.730741592@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 04ca6fe63d63bafec1e97c187c108f2ddf2328ce ]

Since commit 27b918007d96 ("net: vlan: don't propagate flags on open"),
vlan_dev_change_rx_flags() passes IFF_PROMISC and IFF_ALLMULTI changes
on to the real device whether or not the VLAN device is up, and
vlan_dev_open()/vlan_dev_stop() no longer take or drop those references.
Nothing drops them when the VLAN device is deleted, so the real device
stays promiscuous or allmulti for good:

  ip link add link veth0 name vlan10 type vlan id 10
  ip link set vlan10 promisc on
  ip link del vlan10
  ip -d link show veth0    # promiscuity 1

Drop them in vlan_dev_uninit(). The device flags are still set there,
and no instance lock is held, so this does not bring back the recursive
locking that the commit above removed.

After that, stop passing flag changes on to the real device. When a
VLAN and a VLAN stacked on it are deleted in one batch
("ip link del group N"), the upper VLAN's vlan_dev_uninit() can run
after the lower one's and clear its IFF_PROMISC or IFF_ALLMULTI, which
would drop the real device's reference a second time.

Fixes: 27b918007d96 ("net: vlan: don't propagate flags on open")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/179562437889.3453587.11037378125876087336@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/if_vlan.h |  2 ++
 net/8021q/vlan_dev.c    | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/include/linux/if_vlan.h b/include/linux/if_vlan.h
index 38a74f67ff5c0..367d08d2dfbad 100644
--- a/include/linux/if_vlan.h
+++ b/include/linux/if_vlan.h
@@ -171,6 +171,7 @@ struct netpoll;
  *	@vlan_proto: VLAN encapsulation protocol
  *	@vlan_id: VLAN identifier
  *	@flags: device flags
+ *	@uninit: the promisc/allmulti references on @real_dev were dropped
  *	@real_dev: underlying netdevice
  *	@dev_tracker: refcount tracker for @real_dev reference
  *	@real_dev_addr: address of underlying netdevice
@@ -186,6 +187,7 @@ struct vlan_dev_priv {
 	__be16					vlan_proto;
 	u16					vlan_id;
 	u16					flags;
+	bool					uninit;
 
 	struct net_device			*real_dev;
 	netdevice_tracker			dev_tracker;
diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index 37ccd570419c3..f2fe3752afb1e 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -489,6 +489,8 @@ static void vlan_dev_change_rx_flags(struct net_device *dev, int change)
 {
 	struct net_device *real_dev = vlan_dev_priv(dev)->real_dev;
 
+	if (vlan_dev_priv(dev)->uninit)
+		return;
 	if (change & IFF_ALLMULTI)
 		dev_set_allmulti(real_dev, dev->flags & IFF_ALLMULTI ? 1 : -1);
 	if (change & IFF_PROMISC)
@@ -626,6 +628,14 @@ void vlan_dev_free_egress_priority(const struct net_device *dev)
 
 static void vlan_dev_uninit(struct net_device *dev)
 {
+	struct net_device *real_dev = vlan_dev_priv(dev)->real_dev;
+
+	if (dev->flags & IFF_ALLMULTI)
+		dev_set_allmulti(real_dev, -1);
+	if (dev->flags & IFF_PROMISC)
+		dev_set_promiscuity(real_dev, -1);
+	vlan_dev_priv(dev)->uninit = true;
+
 	vlan_dev_free_egress_priority(dev);
 }
 
-- 
2.53.0



