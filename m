Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442937;
	b=eiIu4BDEMTSUYB5WG7wm8sYuuHfUsYTGrNNZX+OLAHqrRcFokzaCbDJICQwF2HFHFDS5
	 w5s2QHz03aiBdz2k1zh1XJaczwesMgEhH5hoEcFx5vgpm/Rc5f60Q2isPeJ/AYiF9RYi1
	 EhvaofyjdVgah0wz5SFqfpfVr3e5wyv887Ss7DaWA/V3cn51pUwb1mMU5fIcG93Zx3d7w
	 wraj6AdRk6bG3K2OWcPrCoYOX3ATe8zQVR213r7dVAWqMJAW+RaNqqGUtxBgLg6A01QlP
	 nOZBGwLwxus/EFGm0OyCVFNLg7dStPjT73DTKjhVluFyI4Gf4KLOIQdw24qJCwwW8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ispq2MOn4Ge7j1wX82ZBTrXmdg02BM+sq2fds3M/t/Y=;
	b=wSsxpxfwEeW0nTrxxgGXbcI16kbkIpqdWZqAXQw3ojaYuYTWZU/tjvS0VgeUqjNaKIpa
	 gMweC2596mUMEOOG9hk2heGcQvzFSFHCWOZSo4Ry7AoUVzvwCqCuRenu6uLKjmue7KUd9
	 B1Zo21VbLxCpqKVA0X5h9YMuHHnBS8AvFomwTv/X04WTvgF3pooTO0cRPv1U4PJ88BZHP
	 RP0YV6/AfYZm0jbb7OO9GLkHFNuQwrfQQTJyHfzBlJPJ+omD8JSfYWBTWQeSPA5cag/m+
	 3XcqhzJKAjN8jr+M4Keq7BKHI81EpVb7PmNv9L7J0snCU4u5c9CLVbRKJoYHpliLvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZFf28ZPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9969606A31D;
	Wed, 16 Dec 2026 17:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZFf28ZPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25DD61F00936;
	Wed, 16 Dec 2026 17:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442937;
	bh=Ispq2MOn4Ge7j1wX82ZBTrXmdg02BM+sq2fds3M/t/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZFf28ZPgJsqVA1m95sdWLd81CtxvAF0JdYVIASCwdYUIu2zL2KKxkxKaGOn57esdW
	 6z7nK+Fj+o9xnfJeljB+EXt6XXyvT4vufVd9wNjxZy7ci/iYqa+8MGgY3vfCjI1b8B
	 kkkL62LCSgK+bcqUDOpbUSr6n0D0fZiIb3jfx5Kw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Petr Machata <petrm@nvidia.com>,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 215/631] net: dcb: flush rewrite table on device unregister
Date: Wed, 16 Dec 2026 15:46:31 +0100
Message-ID: <20261216145259.841489690@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Wenbo Sun <sunwenbo@cmss.chinamobile.com>

[ Upstream commit 6836fa400109ac8495224a35f9b2c16dc9d0d129 ]

In dcbnl_flush_dev(), which is called upon NETDEV_UNREGISTER for net
devices with dcbnl_ops, only entries in dcb_app_list matching
dev->ifindex are freed. The entries in dcb_rewr_list added via
dcb_setrewr() are not flushed.

This causes a memory leak of struct dcb_app_type nodes in dcb_rewr_list
when a DCB-capable net device is unregistered, and leaves stale entries
in the global rewrite table that could inappropriately match if another
net device later reuses the same ifindex.

Iterate over dcb_rewr_list in dcbnl_flush_dev() and remove and free all
entries matching dev->ifindex, mirroring the cleanup performed for
dcb_app_list.

This issue was found via LLM-assisted code review, confirmed by
reproducing the leaked rewrite table entry upon netdevice unregistration
in a User-Mode Linux (ARCH=um) environment, and verified in UML by
confirming that all rewrite table entries for the unregistered netdevice
are flushed.

Fixes: 622f1b2fae2e ("net: dcb: add new rewrite table")
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Tested-by: Daniel Machon <daniel.machon@microchip.com>
Reviewed-by: Petr Machata <petrm@nvidia.com>
Signed-off-by: Wenbo Sun <sunwenbo@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261112033622.40333-1-sunwenbo@cmss.chinamobile.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/dcb/dcbnl.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/dcb/dcbnl.c b/net/dcb/dcbnl.c
index 1d82a9cbc2c4c..6b6cd1f4d2c2d 100644
--- a/net/dcb/dcbnl.c
+++ b/net/dcb/dcbnl.c
@@ -2385,6 +2385,13 @@ static void dcbnl_flush_dev(struct net_device *dev)
 		}
 	}
 
+	list_for_each_entry_safe(itr, tmp, &dcb_rewr_list, list) {
+		if (itr->ifindex == dev->ifindex) {
+			list_del(&itr->list);
+			kfree(itr);
+		}
+	}
+
 	spin_unlock_bh(&dcb_lock);
 }
 
-- 
2.53.0



