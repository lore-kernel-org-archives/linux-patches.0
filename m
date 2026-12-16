Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433695;
	b=Ce+SktA4Z1nXRaOZHJwyrkCt5i8BYdp1do5HyvETKNFnuABTCFsrJsTdyjKTNL07am8R
	 dWWFyDohP1XAiesyvF0S9Eq7EVx4TG2C2bXzT2FS7yvfmzCzWjPDI2xEW2edNsAtlJKB+
	 AgdZ38iQuDSzfGr2trC6vZpF6C+JNetuxivrMZY9Ce7IhibTyUfChGiAD1u9Wt+oXjDBM
	 wMaJrNbx4qAN/AhUJlxhoAX+JpAUTkxorjxt+zN55AIj45G9et9kucJVwYtOs3+2Bv0j1
	 XIwkthWLJx9DJl+zFpO38ZXgRFN0Qma5jX5i7NGIfYAvJDCTm89BYpkPiY+J10J1jYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QUD5syxM0F9D/0EbSS1qao3vQwOrYX7mJHdsdngbcd4=;
	b=Qn5I6rvw4L+wetMpxu9x/YrRTkh6yJEg7X+fxlaWHE5Iy7+QQfWEsjghzhOd4sj49VEV
	 SypufzaajwU/yGxj0+278vim+vCwjblf3O/mKBqnBWEchiievH3nX0hLMjhJKCT+lnFuM
	 BdgnVmSz9tYnYtrENXUAVskFcGtbEEj4SFOj6GsUx9X8ZeQaP5XTUS2RX7N96OriM4dZ9
	 gZ510mBdnl9Xgqi51iwVsBqJUfoq9FHY3sA8OitVAMkNF0KfpdSFd7Ltky+s7xsGdBNAf
	 9SEGMCDGc8EMEauR6nrXo/ldQpyjzBsa7NBNg3TdqsIMU4/FMeg2yOGGwOpHoG/oLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UEvC1G5y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCB5606A321;
	Wed, 16 Dec 2026 15:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UEvC1G5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56901F00936;
	Wed, 16 Dec 2026 15:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433695;
	bh=QUD5syxM0F9D/0EbSS1qao3vQwOrYX7mJHdsdngbcd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UEvC1G5yhFNg7GIjmfG6l3GgetWGd1JTzfF9qHaAjedK8jsILctHFfY5OuEtuN1I4
	 ArCrMUuEsuZA1YVpXCLYOR+z1mA0oakB+hSRiUlN07x9c9KEhZUJ8OVLaIMZOEVOKX
	 83wsjhDFTDemFWgo7Z6C8sKF8zPEjHBh/GVTYTdA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Petr Machata <petrm@nvidia.com>,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0297/1124] net: dcb: flush rewrite table on device unregister
Date: Wed, 16 Dec 2026 15:40:38 +0100
Message-ID: <20261216145349.884360509@linuxfoundation.org>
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
index 593c9d89d36a0..5407c2b68fcff 100644
--- a/net/dcb/dcbnl.c
+++ b/net/dcb/dcbnl.c
@@ -2384,6 +2384,13 @@ static void dcbnl_flush_dev(struct net_device *dev)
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



