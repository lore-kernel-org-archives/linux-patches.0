Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433257;
	b=3+EG/wyfSOzVfRdgmgGTKza1oUb5CsiII62HGBnQ5h2ijM2CKebH9wdFRWB9lPtmMHOU
	 /1ZMGuZoPbwJRVmoZZmARBF1Qi1dLd1XclJi3LgRb08CJzj8rQ4A9YyuoSzcoNPO6A1Qy
	 ELcu2nwG3ql6NdlF9htn7mgfLc6MSaIGKp6iUM1qEr9d6mY6tSWi2tbtWaTuJ6I7EdK3k
	 ZrszReo8z1AFrJWf7oah08UL6FCxvfk49sTdH7QkVD2xJkkH/gUjk/X5r44pE5qB7GMp4
	 ZnEppMsu19KrwdOKp+qBltFhZZVV3aTR+i0zr+NjZqzD50eDS30xJYeklTc7OhaHu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZTPeAUv36SZgvbuU9r0g9MVZq8bXoVw/38oZDigIE8Q=;
	b=HDb8L3qREkH1D4fSLVTHwcfGiYiJgXzyvAspKUAR+RJ1LR9bPKC1PHejSVEXlqTub+0C
	 ldhXullN2Qg7G5E1i0KylEaukpFEyOfa/0FabnrSFnWjxigOi2nK8PVGDibk2nNR/MYiV
	 bYykAsSSpBz6gzWylaggB73n8tVMrZbpOO0YZfe2cqf2GIWbGfxz4cUtrDF2CKTf6qvM5
	 aBUmjFN7PcjyUKRVqCsMSu3bAGN95C7YaZrF6ldCu+J3/MsyIgMFvDehL4yruUkOdQF9c
	 8s9xh97YzpmeffrquCn+EaYnmNQXDPZEDpOeEnffxZOva1SiFnx9ifOSNFt5gBgp0bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zACtidOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C670606A31D;
	Wed, 16 Dec 2026 15:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zACtidOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A08731F01565;
	Wed, 16 Dec 2026 15:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433257;
	bh=ZTPeAUv36SZgvbuU9r0g9MVZq8bXoVw/38oZDigIE8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zACtidOb+R2ObsEtQzeDjJ/bIzY19VQd4t9Oj1hma2BYSI0xtL/vMZszfLCmwEzul
	 7TfbZHLkARGBEBtF4T3joXKORF+IP1wK8PYN6Y85EzjwIWm9g8DbWpdr9UsMQuvKPb
	 jTkuKpW9xTa7eyXu/KypR41xdOQ3ISt7aO2noJt8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0140/1124] net: update RX queue kobjects during device unregistration
Date: Wed, 16 Dec 2026 15:38:01 +0100
Message-ID: <20261216145346.098500419@linuxfoundation.org>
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

From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

[ Upstream commit 39938b43216c6b673630304413616042d6cced3f ]

When unregister_netdevice_many_notify() sets NETREG_UNREGISTERING and
calls dev_xdp_uninstall(), a driver that shrinks real_num_rx_queues
(such as virtio_net) hits netif_set_real_num_rx_queues(). Because it
only checks NETREG_REGISTERED, it skips net_rx_queue_update_kobjects()
while still lowering dev->real_num_rx_queues. remove_queue_kobjects()
then leaks the extra RX queue kobjects and their netdev references,
hanging unregister with "waiting for eth0 to become free. Usage count
= 2".

Update RX queue kobjects under NETREG_UNREGISTERING too, matching
netif_set_real_num_tx_queues() from
commit 5c56580b74e5 ("net: Adjust TX queue kobjects if number of queues
changes during unregister").

Like netdev_queue_update_kobjects(), warn in
net_rx_queue_update_kobjects() if new_num > old_num during
NETREG_UNREGISTERING. Also return -EINVAL there: once
remove_queue_kobjects() has released dev->queues_kset and set
real_num_rx_queues to 0, any later call would add kobjects to the
released kset and take netdev references that are never dropped.
No in-tree caller is known to grow RX queues during unregister.

Found and verified by unbinding virtio_net with XDP attached in an
x86_64 KVM guest (KASAN + NET_DEV_REFCNT_TRACKER).

Fixes: bd0b2e7fe611 ("net: xdp: make the stack take care of the tear down")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261202102744.31020-1-yanhaishuang@cmss.chinamobile.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/dev.c       | 3 ++-
 net/core/net-sysfs.c | 8 ++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 168b1f4478814..75fb2a6b28bae 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -3305,7 +3305,8 @@ int netif_set_real_num_rx_queues(struct net_device *dev, unsigned int rxq)
 	if (rxq < 1 || rxq > dev->num_rx_queues)
 		return -EINVAL;
 
-	if (dev->reg_state == NETREG_REGISTERED) {
+	if (dev->reg_state == NETREG_REGISTERED ||
+	    dev->reg_state == NETREG_UNREGISTERING) {
 		netdev_assert_locked_ops_compat(dev);
 
 		rc = net_rx_queue_update_kobjects(dev, dev->real_num_rx_queues,
diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
index 2b3dab9611c07..f457c8a8bcc19 100644
--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -1300,6 +1300,14 @@ net_rx_queue_update_kobjects(struct net_device *dev, int old_num, int new_num)
 	int i;
 	int error = 0;
 
+	/* Rx queue kobjects are allowed to be updated when a device is being
+	 * unregistered, but solely to remove queues. Any path adding queues
+	 * should be fixed.
+	 */
+	if (WARN(dev->reg_state == NETREG_UNREGISTERING && new_num > old_num,
+		 "New queues can't be registered after device unregistration."))
+		return -EINVAL;
+
 #ifndef CONFIG_RPS
 	if (!dev->sysfs_rx_queue_group)
 		return 0;
-- 
2.53.0



