Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436621;
	b=P9egaR8eWYlrkdrQqzqP75me5ZmrQ23+pqXT58fHS881inZKJUK1yR+C4PRM9ys/7fHD
	 tj7Z64kmgcDcvTY4aX6VuO5TNpuzwUy8v0hkKjiKFOAHKg6cRfjOa9x64K4cX2vRbuW5g
	 9oXVyQXYmpoFuNzzARf0sRdFprdsCNqKj/XsNuN9tMRB6EHTKnDEqMGqbVA6ryJvo10wW
	 alv62VFQqNrhCXG7yMSYDN3GhWrb1ZlbL7LP/EVi3PL0R3bFoRFSe6WUbsf5q4D7pvl5F
	 aANN0eGKhvLc4duvGcQHGJ7GXj9QQWjVa/uG5pZxLlPG/JCBbB+iyf4P1IALzCjO4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fRn7Zn27c3WQ/hg80wnVb76JC+O4ROSh5NRF9OJxYQ=;
	b=IrQo9IWirwYg1CiTxQ3qJWTLYKdv4LO9Zf70E5AavWRUBfh6J/41XKrMwEQtk5ucX5qz
	 rLIhK13d0XEnvrOh2Plcw51KXkanGQ+FCJquml1ZP7EJHyGg5tcVVQHIeYc93BSDmiglI
	 RsiCLtn4xMkQz05nm3SVjEM1FFhqHKRixS2RCPyB83bIOwgFzkpi3bTXFZmIr3hXf+bb1
	 naRGo5FR08jCT7w9Oo97csCMpxCj0PkjV5OD8isWgHbWhGSkhFNrMD1QqWNU2jAseDBHK
	 u343PVA3WBnOxUZrrQSOGoR2zleL72C8tjLL7/WhYfFA5c2jesDCOfDvXhILOFRvu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CqcNgskd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EEC606A31D;
	Wed, 16 Dec 2026 15:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CqcNgskd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20911F00936;
	Wed, 16 Dec 2026 15:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436621;
	bh=5fRn7Zn27c3WQ/hg80wnVb76JC+O4ROSh5NRF9OJxYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CqcNgskdlVi5RiTQi0UIm3UFFvATgMGL7IaiKVL9sfyKxcC39UwIfweO7/pei3pDu
	 U5+aB7qLZ27cARHjecYf2noRbkXxGCL3TjcCpCfyI+XJH8Nk79XoFnPf+kWsamGd8Z
	 P/peBQSWrnQRyc3f1CxdR2l1fqwsl3p2R6Er+NjQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Zhan <wang.zhan@smartx.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1122/1124] net: sysfs: use ops lock for speed and duplex
Date: Wed, 16 Dec 2026 15:54:23 +0100
Message-ID: <20261216145410.986042191@linuxfoundation.org>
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

From: Wang Zhan <wang.zhan@smartx.com>

[ Upstream commit 5d074ded6714fe44edd10b5f20cc43d74612579f ]

Reading /sys/class/net/<dev>/{speed,duplex} takes rtnl_lock() even for
ops-locked devices whose get_link_ksettings callback does not require it.
This unnecessarily serializes monitoring reads with unrelated rtnetlink
operations.

On CPU-throttled hosts, a periodic reader such as node-exporter can hold
RTNL for hundreds of milliseconds while an mlx5 callback runs, delaying
unrelated rtnetlink operations.

Use the netdev instance lock for these devices. Retain sysfs_rtnl_lock()
for legacy devices and callbacks that request
ETHTOOL_OP_NEEDS_RTNL_LINKSETTINGS.

Preserve the existing speed and duplex sysfs ABI, including -EINVAL for
devices that are down or callbacks that fail.

Assisted-by: LLM
Signed-off-by: Wang Zhan <wang.zhan@smartx.com>
Link: https://patch.msgid.link/20260903133314.3703381-3-wang.zhan@smartx.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: 6bdcf4b4e99d ("rtnetlink: look the device up under RTNL in full rtnl_getlink() requests")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/net-sysfs.c |   27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -123,26 +123,41 @@ static int sysfs_get_link_ksettings(stru
 				    struct ethtool_link_ksettings *cmd)
 {
 	struct net_device *netdev = to_net_dev(dev);
+	bool need_rtnl;
 	int ret;
 
 	/*
-	 * The check is also done in __ethtool_get_link_ksettings; this helps
+	 * The check is also done in netif_get_link_ksettings; this helps
 	 * returning early without hitting the locking section below.
 	 */
 	if (!netdev->ethtool_ops->get_link_ksettings)
 		return -EINVAL;
 
-	ret = sysfs_rtnl_lock(&dev->kobj, &attr->attr, netdev);
-	if (ret)
-		return ret;
+	need_rtnl = !netdev_need_ops_lock(netdev) ||
+		    (netdev->ethtool_ops->op_needs_rtnl &
+		     ETHTOOL_OP_NEEDS_RTNL_LINKSETTINGS);
+	if (need_rtnl) {
+		ret = sysfs_rtnl_lock(&dev->kobj, &attr->attr, netdev);
+		if (ret)
+			return ret;
+	}
+	netdev_lock_ops(netdev);
+
+	if (!dev_isalive(netdev)) {
+		ret = -ENODEV;
+		goto unlock;
+	}
 
 	ret = -EINVAL;
 	if (netif_running(netdev)) {
-		if (!__ethtool_get_link_ksettings(netdev, cmd))
+		if (!netif_get_link_ksettings(netdev, cmd))
 			ret = 0;
 	}
 
-	rtnl_unlock();
+unlock:
+	netdev_unlock_ops(netdev);
+	if (need_rtnl)
+		rtnl_unlock();
 	return ret;
 }
 


