Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910837;
	b=Hzg5r0m5cdQDVqFMxfNKdQZwYczvumejdwTX1BA3+6i+thEN+DPtK4DM+XAOBaZpwXkx
	 n+zX4jiiyMVhoE9/axj9OBoWuH5Aw5Zeg9k9pvT8G3sI7l0CeTqGvyrmlotWzpc9m8/ti
	 fLtYmR8Z1xKgq53Kbpj7KwdzAlsyopemr27L4KKCYMjnNA+NNoayGE2bpy59nOgGSZeGo
	 +W7CDTCyvAIrqbUXp8mlpkTbpqpLsf3JD69oRm0BdYvK1QbGO6FC+QhiEOJdeXr0v44xb
	 Ob34GjvtSkG/TQPLvg2vP4PlNkYXgu0UAZh9EkUhNYdSP0sjnhCrdGwM0IoPWMvtf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fSSc49/iS5G+Jf33WF8pXl6NAVqjUtMjEvFmcGn+7Q0=;
	b=XdnaMCYfCvKiXqb4xq+/lAyllGP3VAVI35U6aJtyXPFkizPhw4Sh1ulGVX1VppOKR67O
	 fMCf5Rt++wxQkartMyONjoLH/5ktTHptQUCp5XRivYZq+7wpM7+BSqXWAm/Iflx+dcABF
	 pxv+o58eykP2wk2gJlPDxLv2sG2H0i64dv0BcQA5cBVHNe/7fVAUWRueoi4XQiUgU+TNl
	 2bfhohqSMnKnqGuB39B4691WLiGJu+Is7lOlgDeAV1WiNVVXQ5ac46HRKHPcrA5HR9wmW
	 8XjRanBw/TS0rSLmbCmrsJVQFLpCZwRzy5B19Ru0jXNxvf4OKjZQ2S3NjGvJOKg2+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=er0cWAdb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EED606A327;
	Thu, 10 Dec 2026 13:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=er0cWAdb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65B11F0092B;
	Thu, 10 Dec 2026 13:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910837;
	bh=fSSc49/iS5G+Jf33WF8pXl6NAVqjUtMjEvFmcGn+7Q0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=er0cWAdb278me8vZHsIk3trjae0wVWKddTLYSxnNaT49qWJlkUk+allEE/n+NVETG
	 iC3vVYs4229F+fVFP7/hk26MP6seKmcngvvVxk5IhOrCxSg8lJn5g0EkBnCS79GTdf
	 pEKcrFieaVWPt9fY+kedqnj7B/9hOQ/SpEBCs0uQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiliang Yuan <qiliang.yuan@linux.dev>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 255/509] ipv6: reject released nexthop object routes in ip6_dst_check()
Date: Thu, 10 Dec 2026 14:36:42 +0100
Message-ID: <20261210134030.130273073@linuxfoundation.org>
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

From: Qiliang Yuan <qiliang.yuan@linux.dev>

[ Upstream commit 86b669b1d3f045cd803687f2576b888fec91702b ]

A per-cpu IPv6 route through a nexthop object records the fib6_sernum of
its netns, and ip6_dst_check() accepts it as long as that value matches
the fib6_sernum of the netns of its device, without looking at
dst->obsolete as it does for per-cpu routes without a nexthop object.

When such a route is released with dst_dev_put(), for example when its
nexthop is deleted from a group or replaced in place and the old
nexthop is freed, it is pointed to blackhole_netdev, which belongs to
init_net. For a socket in init_net the recorded fib6_sernum stays
current until something else changes the IPv6 routes there, so the
socket keeps sending into blackhole_netdev: send() succeeds and every
datagram is dropped.

Reject routes that dst_dev_put() marked DST_OBSOLETE_DEAD in
rt6_is_valid(), as ipv4_dst_check() does, so that the socket looks up
its route again.

A connected UDP socket in init_net sends 3000 datagrams, one per ms, to
a route through group {nh 1, nh 2} taking nh 1, and nh 1 is deleted, or
replaced in place by one through the gateway of nh 2, after 1 s, with no
other IPv6 route change in init_net. Datagrams that arrived through
neither nexthop, 5 trials, median and range:

               before (datagrams)   after (datagrams)   change
  delete         2060 (2049-2064)                   0    -100%
  replace        2061 (2059-2065)                   0    -100%

Fixes: 8f34e53b60b33 ("ipv6: Use global sernum for dst validation with nexthop objects")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261123-bug-net-ipv6-dst-check-released-v1-1-769d320a2470@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/route.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 308e1a48cd362..57892b98df70d 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1466,7 +1466,8 @@ static struct rt6_info *ip6_rt_pcpu_alloc(const struct fib6_result *res)
 
 static bool rt6_is_valid(const struct rt6_info *rt6)
 {
-	return rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
+	return READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
+	       rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
 }
 
 /* It should be called with rcu_read_lock() acquired */
-- 
2.53.0



