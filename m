Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910927;
	b=Rx1C1oLR9LLjGYOE5d1LESgRdnpUYYRsg/khC3v6+kxEakKCuBM7B+rMh9Zc8Nxx0XFw
	 rrfqcyaYEfw7THuR7WLQoDxFY47KZrAbjzja744kNM1tJlY+S2RLMwNWkgnNoxwi9+lCh
	 p4Yr0X6B7kyYAgOgtI2ArLeeexKfYHwmnukV3lV22hm9T5i6nos3OWdEdu6BCpfovn6vi
	 SLb7NA5cASBYSvHGyUwQ9+Y3Hi5uCSfxbsRvLt7D2gEGtcFuqDqhVRd8fM1hG14OU5vcz
	 Wt8Zxb3rfTDLdIMy+HzEwKayfp5ChHxr1oDlIHwNoGcti0ToaW2dBa70EZGP/g3fgJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wl4zGLwvnXcrbk2wKsLr49JM4wx401mZkdrwUvQomRM=;
	b=tSQE5+8WXZRLBG8eUdJ3Zn0vYzqgF+jEvrbl5WoETFXBkp7Ry3cP8CUTraMtR2uvegs+
	 X7vqPt0rPsWxPKnYOeWty+6ibFHQfRjsqz9aitrn74guWDErG2zry8xWT6yEy4hOYz3zU
	 oiujT09RPfSoEBWYLTnfHhgLhCLz+0q/Ufr2YUYLf2jkI/GtMl9YxO4dfx7ksjncwHbnf
	 nuOuzQo1i0gdX6qpeJO2OL0xPNRl4Np/3dTqoiJem0eO7ztm2gp4NoY7kRHCR+C7LpR3N
	 lS8sPBkIqaGPwywJ1V6C++rDm2Ixhn/Uo15aD40c1uv19UQdzYjePtX5DocCqr+lJIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cONy6TfM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79B4606A31A;
	Thu, 10 Dec 2026 13:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cONy6TfM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42CFF1F0092B;
	Thu, 10 Dec 2026 13:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910926;
	bh=wl4zGLwvnXcrbk2wKsLr49JM4wx401mZkdrwUvQomRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cONy6TfM1H7lI+ia3LLt949Y83tpUM1v0fxKIE3IVqJ5oOPG4dSVooRIoOw8Fr+e3
	 3YfXntXFo16B2PYn/qOkpuTE4SFRvlx7hbge8Y+zXyjjkEMm+VxdmW/a8aqEJzZ1UJ
	 mPYQ/C4SA4wHtzBPTrr+tfZEy3iiCtwFWU542gqI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 247/509] ipv6: anycast: delete the anycast route under idev->lock
Date: Thu, 10 Dec 2026 14:36:34 +0100
Message-ID: <20261210134029.919393300@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index be6dac8a8566a..d66d0154ac3a8 100644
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



