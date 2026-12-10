Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912321;
	b=I1k5RN+VWN8ZXPPJLLpw5gdLZvhNlh+up+mx6t6qw/+/525sr40djvftSV6+o4YWEF7C
	 0/foxDZwBec0aZikdCvtX3Su/T0y9FC25KGpdYxAk1UAQT/e9cRNa02Lw5i072w6ut9sB
	 SDI4mD3AY0ffNZXVCQnJ/yzzs0xvVLgwLj65Y+lglYkSDPQNjqdfV6a+Itb9RwGw22XAI
	 tBZqvOxo0n3kxnl5xRLBTSorlVd5BEakV3tD2COjecusGiSxcLGx+Y2s++Bc/vC9L3B6L
	 LlhkybICu36gxiI82G4ioVdr/rAzpirI6XKnwgoUGCKDzXi+S4kVrQOEdv/PclTm2kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bnXSTCLiJwoTCN/iykzLQ+4Ad84stv2V9P9Mqn0tT2o=;
	b=IcwK1AXxHhelnVShucAP9pUJvdvXNy5jUu362/J2O/8Mc8Z/iuf5MmAozBcYP0fXwWke
	 Ljb4C0hVRY28eJuv1tX8Xa+y+fCVG/5Sy/QivfU+pgs8k2Lp15aKo05+W7C9RXEMRj0ED
	 8ZPe8FnT58evR1D759RszNAdMdyIoRBbYJn04aBm1DOg8vRRPuYNh8TOOd5Tg0CU6AV9F
	 xOCBJJN2ZQZ0cZpYWy5x0E1bA/8Grjw/IH/Ic6h1bciqwU9XATOYocOZ2kWv1c5/9+tIP
	 24uObG1zhd1i+Gqi2TPYFZ4g87SIm3R6xQbNLD73r/BDBHDJAR7UNTvkEB3Ba94Q3OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cm7ZELy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0147A606A31A;
	Thu, 10 Dec 2026 14:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cm7ZELy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 507D31F00A07;
	Thu, 10 Dec 2026 14:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912320;
	bh=bnXSTCLiJwoTCN/iykzLQ+4Ad84stv2V9P9Mqn0tT2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cm7ZELy5+5ymYbiGf4x8pmiehgSbBnqhYTHhWGfgk+0pQ9GkXX/AQgqKinT184vuX
	 dTiaQbIqaoIKGuRnPTxx/5Tfy8oBgW+j9lFCVuNz5hnWU3ktMHxXyTtjzNR4MoXn6v
	 hdQyQOPZ42130MtUMKkH7UTytD/JW0MBaRldwqFQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 224/588] ipv6: anycast: delete the anycast route under idev->lock
Date: Thu, 10 Dec 2026 14:34:56 +0100
Message-ID: <20261210134037.854841247@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit b5275fd42e751f96bd6a233e97af9d3f037311d0 ]

IPV6_LEAVE_ANYCAST no longer holds RTNL, so a join of the same address
can run between the two halves of its last leave. __ipv6_dev_ac_dec()
unlinks the aca from idev->ac_list under idev->lock but deletes its
anycast route only after dropping the lock. A join in that window finds
no aca and creates a new one, and its ip6_ins_rt() fails with -EEXIST
because the old route is still in the table. __ipv6_dev_ac_inc()
ignores that error, the leave then deletes the old route, and the
address stays joined without an anycast route in the local table.

Delete the route before dropping idev->lock.

Fixes: f7fdf13bf103 ("ipv6: anycast: Don't hold RTNL for IPV6_LEAVE_ANYCAST and IPV6_ADDRFORM.")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/179552107133.1345245.9532670970901182620@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/anycast.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/ipv6/anycast.c b/net/ipv6/anycast.c
index 819c4ff10997e..6089827ab4559 100644
--- a/net/ipv6/anycast.c
+++ b/net/ipv6/anycast.c
@@ -415,12 +415,11 @@ int __ipv6_dev_ac_dec(struct inet6_dev *idev, const struct in6_addr *addr)
 		rcu_assign_pointer(prev_aca->aca_next, aca->aca_next);
 	else
 		rcu_assign_pointer(idev->ac_list, aca->aca_next);
+	ip6_del_rt(dev_net(idev->dev), aca->aca_rt, false);
 	write_unlock_bh(&idev->lock);
 	ipv6_del_acaddr_hash(aca);
 	addrconf_leave_solict(idev, &aca->aca_addr);
 
-	ip6_del_rt(dev_net(idev->dev), aca->aca_rt, false);
-
 	inet6_ifacaddr_notify(idev->dev, aca, RTM_DELANYCAST);
 
 	aca_put(aca);
-- 
2.53.0



