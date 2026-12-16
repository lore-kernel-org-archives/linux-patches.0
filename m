Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441017;
	b=Mgflq6NnOkYylB5XQSlQGfJCuGeAUS7Lee5DVamjWgBtntwYKtq7BOZHLuJiKu4+fOkV
	 5VMxB9YlserHI71J//1NRav5W7Trowd8tEK21CwYRjDqIoTo4WRyUNzyU5NO7Wpi38NmU
	 kfBjAN+IOVT+vUL7Q78fRpTqElEXDjoOv5yNa46UOvCzpeCkNxG8nXeLEEpH8Uz9zRUR9
	 q4PB4Z1vYm2aEKJHytj5m0g8JxwsJXpaC58uihlqYOqWbuS2frZZlK6Hytf9qpS1JprPp
	 75FUrpZKj1KO/DvhDqhf3jUHowGXVb5o+Wa6vR/osCitFez1QC6tBdCw2yO1GQo4qfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vnn9JDpqeDWsBORj5RKMfhQtn6gHFpd6ehyFmQGwDVI=;
	b=gK6XbCMTYiKQXet2r8uVBRgp6FImnHllvzBtZ1wC8G/lvAtIjEFMIV74q6yd5XLPddE4
	 p18jBv9ykciF2vxUTrLpH5fmN6tZ3SBsVLMDFWVNPikjiPXwYvePg7iBiIO4LrEErY3my
	 fQDyj6PC0IX9BN+Wn6vwet9ZCZvMbhn6DJc73WaIiWKM4508CzjmyCFdQJ68YLHFk4/E4
	 zXDFJUhppGzyETviqV3XRvLYo+UO+mWkF6Cz/btnxkWpU/33rxmDpHWFKpFsxv4mCqXWj
	 44pqehuasWlq+NgxRbWam4Gzu1PWEBb3cIoBbNJ8f4hOTLnytXUgp6YPk5TYMlKHkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GQ7uYGmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A12606A31D;
	Wed, 16 Dec 2026 17:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GQ7uYGmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F981F00936;
	Wed, 16 Dec 2026 17:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441017;
	bh=Vnn9JDpqeDWsBORj5RKMfhQtn6gHFpd6ehyFmQGwDVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GQ7uYGmRJMrhnR0bXcDLEm1w89sybWsopSDIzk1VKRShQaKxKVof7a1XC3GXsh91k
	 UHAE/0D0fM1OdjxzJl3zQ5P0mX34MPNQz0J0y0IUD2kt1COv99MpUa3tKosCxRRPlc
	 uzVYH8NeVyASuEsqpulqTPbQOo/UbwErgUerwXv0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Petr Machata <petrm@nvidia.com>,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 275/747] net: dcb: flush rewrite table on device unregister
Date: Wed, 16 Dec 2026 15:45:45 +0100
Message-ID: <20261216145313.331398746@linuxfoundation.org>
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



