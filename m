Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436626;
	b=1y8S7EnKfZpQT3w4AykfPGGnSdhv2+z2l0jguYflQEKIEQGwmjJaWc03VIi23h13NFoO
	 5yNLgiAhaAJ3VvBB3UaPXfV4d/2y2jCXkfRfBnsHRnko6d2+OsZxZQ4XpzGymfIEqBuny
	 863heI+b0WtnX/mlklZOsmiF+RY+jOBPyUqPUuubZjsKPRySIoyTKldVq6KDR+hnmprBE
	 lGmZf67dzr2tkLLIsV/+7b4YurxESOg/usd55ip9GcD64jooKnWhBIKEjTBkBXL6ENQJc
	 Egm3eJIPq5Lllpsox130zqxB+McUcgLAc/MpFtKMce4bsMamco5bwIx9R7cfeSAdtxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sStcr0z4Mu5qgoZOXfb5OFu5JpBgyVz9qYH/o4r3SUw=;
	b=KXifkfcNQZzAIAHiLGKBZm2NU3H01vx7eh0FoTmAc+8v8ovA1PESMl8F8RPRs9Ux9L1p
	 DzZSqn3gGheI6cxPwDI/5v4NfXXTUV7T9zl/k49Vcy/SdMOxsMWZAy6igImz5h/y9/zim
	 1V26z1P8G0o95C+eeN/3/J43YE6zuvaYAPgFKXVxZHJxFWNNL2lM0QnR2s+LE2WxjhZi0
	 YG1tJjTnlVMjktkHXi4KrPX677nV01ONxY2/25LkvKOFHbJ2rKOZ/XZJ0sHUUBiZTbxjj
	 tay6POZVNDz9ELCMlSLUjbxTF8VnVjuOfZVlJc6d0JiMG806xX9AE2LBIXO3THK2YZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NavF6Lt4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD22B606A31D;
	Wed, 16 Dec 2026 15:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NavF6Lt4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF961F00936;
	Wed, 16 Dec 2026 15:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436626;
	bh=sStcr0z4Mu5qgoZOXfb5OFu5JpBgyVz9qYH/o4r3SUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NavF6Lt4i9CssY83kIMrlHNUFoNKd8clH2UP70LvFY3Uq/F+50KZqv1yg5Eso16cp
	 z4XCK+OFv+QipQFfihgD6N4LQgAcy3hR3ua//0sB9AbgWNEZiOK8i+V66GGYdoQQD9
	 UvDkgm63KcNoXOfbzd74kK2PMigCJNZy6AM/Nkgc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Chris J Arges <carges@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1123/1124] net: Rename dev_isalive() to netif_is_alive().
Date: Wed, 16 Dec 2026 15:54:24 +0100
Message-ID: <20261216145411.012603598@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 2e65372a2b64a1d6d1e27dff0579b3a609b2e405 ]

The next patch needs to use dev_isalive() in xfrm.

We should try to avoid using the dev_ prefix on APIs
we export via include/linux/.

Let's move it to include/linux/netdevice.h and rename
to netif_is_alive().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Tested-by: Chris J Arges <carges@cloudflare.com>
Link: https://patch.msgid.link/20261001204752.2572265-4-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 6bdcf4b4e99d ("rtnetlink: look the device up under RTNL in full rtnl_getlink() requests")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/netdevice.h |    6 ++++++
 net/core/dev.h            |    6 ------
 net/core/net-sysfs.c      |   16 ++++++++--------
 net/core/netdev_work.c    |    4 ++--
 net/core/rtnetlink.c      |    2 +-
 5 files changed, 17 insertions(+), 17 deletions(-)

--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5742,6 +5742,12 @@ static inline const char *netdev_name(co
 	return dev->name;
 }
 
+/* Caller holds RTNL, netdev->lock or RCU */
+static inline bool netif_is_alive(const struct net_device *dev)
+{
+	return READ_ONCE(dev->reg_state) <= NETREG_REGISTERED;
+}
+
 static inline const char *netdev_reg_state(const struct net_device *dev)
 {
 	u8 reg_state = READ_ONCE(dev->reg_state);
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -411,10 +411,4 @@ int dev_get_hwtstamp_phylib(struct net_d
 			    struct kernel_hwtstamp_config *cfg);
 int net_hwtstamp_validate(const struct kernel_hwtstamp_config *cfg);
 
-/* Caller holds RTNL, netdev->lock or RCU */
-static inline bool dev_isalive(const struct net_device *dev)
-{
-	return READ_ONCE(dev->reg_state) <= NETREG_REGISTERED;
-}
-
 #endif
--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -100,7 +100,7 @@ static int sysfs_rtnl_lock(struct kobjec
 	/* Check dismantle on the device hasn't started, otherwise deny the
 	 * operation.
 	 */
-	if (!dev_isalive(ndev)) {
+	if (!netif_is_alive(ndev)) {
 		rtnl_unlock();
 		ret = -ENODEV;
 		goto unbreak;
@@ -143,7 +143,7 @@ static int sysfs_get_link_ksettings(stru
 	}
 	netdev_lock_ops(netdev);
 
-	if (!dev_isalive(netdev)) {
+	if (!netif_is_alive(netdev)) {
 		ret = -ENODEV;
 		goto unlock;
 	}
@@ -170,7 +170,7 @@ static ssize_t netdev_show(const struct
 	ssize_t ret = -EINVAL;
 
 	rcu_read_lock();
-	if (dev_isalive(ndev))
+	if (netif_is_alive(ndev))
 		ret = (*format)(ndev, buf);
 	rcu_read_unlock();
 
@@ -247,7 +247,7 @@ netdev_lock_store(struct device *dev, st
 
 	netdev_lock(netdev);
 
-	if (dev_isalive(netdev)) {
+	if (netif_is_alive(netdev)) {
 		ret = (*set)(netdev, new);
 		if (ret == 0)
 			ret = len;
@@ -303,7 +303,7 @@ static ssize_t address_show(struct devic
 	down_read(&dev_addr_sem);
 
 	rcu_read_lock();
-	if (dev_isalive(ndev))
+	if (netif_is_alive(ndev))
 		ret = sysfs_format_mac(buf, ndev->dev_addr, ndev->addr_len);
 	rcu_read_unlock();
 
@@ -319,7 +319,7 @@ static ssize_t broadcast_show(struct dev
 	int ret = -EINVAL;
 
 	rcu_read_lock();
-	if (dev_isalive(ndev))
+	if (netif_is_alive(ndev))
 		ret = sysfs_format_mac(buf, ndev->broadcast, ndev->addr_len);
 	rcu_read_unlock();
 	return ret;
@@ -747,7 +747,7 @@ static ssize_t threaded_show(struct devi
 
 	rcu_read_lock();
 
-	if (dev_isalive(netdev))
+	if (netif_is_alive(netdev))
 		ret = sysfs_emit(buf, fmt_dec, READ_ONCE(netdev->threaded));
 
 	rcu_read_unlock();
@@ -824,7 +824,7 @@ static ssize_t netstat_show(const struct
 		offset % sizeof(u64) != 0);
 
 	rcu_read_lock();
-	if (dev_isalive(dev)) {
+	if (netif_is_alive(dev)) {
 		struct rtnl_link_stats64 temp;
 		const struct rtnl_link_stats64 *stats = dev_get_stats(dev, &temp);
 
--- a/net/core/netdev_work.c
+++ b/net/core/netdev_work.c
@@ -31,7 +31,7 @@ static void netdev_work_enqueue(struct n
 		return;
 
 	spin_lock_bh(&netdev_work_lock);
-	if (!dev_isalive(dev)) {
+	if (!netif_is_alive(dev)) {
 		spin_unlock_bh(&netdev_work_lock);
 		return;
 	}
@@ -163,7 +163,7 @@ static void netdev_work_proc(struct work
 			/* We took another ref above */
 			netdev_put(dev, &dev->work_tracker);
 
-			if (!dev_isalive(dev))
+			if (!netif_is_alive(dev))
 				core = events = 0;
 		}
 		spin_unlock_bh(&netdev_work_lock);
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4338,7 +4338,7 @@ static int rtnl_getlink(struct sk_buff *
 retry:
 	if (need_rtnl) {
 		rtnl_lock();
-		if (!dev_isalive(dev)) {
+		if (!netif_is_alive(dev)) {
 			err = -ENODEV;
 			nskb = NULL;
 			goto unlock;


