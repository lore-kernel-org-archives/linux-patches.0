Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917317;
	b=aQk8xLrvNMpE1wnTDTbIam5yUrKolGMjyShWcax7S1hd/Scfd2uP4ypYdIaST7coO6Fb
	 Zy4YilMiPoJK3O2DkMyKJnUwGj6Ak5Ys9S0vXOCF6M6/4LMoQjb/pmPUhLw2sd5InoMlo
	 jA97FIVn3Vz7bG/HPfLpQlyau5JgB5jCzpsTNrBszxWrk+vlV2PyQIhN5YHNelxZrwiWu
	 1dAvcP2TZtBWMpQL6M8ktOAzTmPk9oWv710msvNXtQ44No+0mnthROT3mlEh++mylaX27
	 IauVOTQKALaIF2EPkgTWZnjSyIG1laeCd7MNYzxGoHs3eaxaaJAg0paIGvTSbmt9wZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9bG9PRpQLReZ9NSf1moskFmuyeRZLYKrzDPh6xdApkY=;
	b=1/fG4e7Fs7tOULjFhWWuNUuFpr24NAdxE3rEpCLwj2/c7HEZwnRhKJp7Y7vDMbmRcNIQ
	 TCdaAVNT8eO4LgZkylaz6Dz8zZhc60F6oo+9lpwz3TDm0y4co+SkPbmDwCsPPETsiosll
	 I+fbsg88kT1nP2SxkHhmBbB7bqDxLhyrqTZ9Uc7LTzcAv5p9WRlgdd60BfgYn9bYaSIpC
	 J5jfPnS4SvgGqQuBND62zsMJz+mm4ksUWeisx1QdPc4X2vn/VRPf1Xn7JYyzvu4Oe7DZl
	 /coxxYfOTtRseXEwoiDqalcR0KqUcx2EYL67a1K6Tzx9MHW2inJUgs3M1udCsz4SV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CbU41VZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC302606A31A;
	Thu, 10 Dec 2026 15:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CbU41VZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2521F0092B;
	Thu, 10 Dec 2026 15:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917317;
	bh=9bG9PRpQLReZ9NSf1moskFmuyeRZLYKrzDPh6xdApkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CbU41VZsn0X9zfMAkYBihh+f2UfpiFYvOQvDRGyj8GMld2M6+9/XLRyrOQIDuU/yc
	 20aFBpdx0WuhNTnvGd9TyAItLTlho7OXqeK8x26oz/9RJEn1AEGKjhWcjx1FOOyoZ3
	 GJIBcS66Y5mVokQpbdh5nVhlAvdh/q2VqV45N5xw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiliang Yuan <qiliang.yuan@linux.dev>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 148/443] ipv6: reject released nexthop object routes in ip6_dst_check()
Date: Thu, 10 Dec 2026 14:35:51 +0100
Message-ID: <20261210134023.989992589@linuxfoundation.org>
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
index 66d0cb3a9e483..91b97f1f257ec 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1437,7 +1437,8 @@ static struct rt6_info *ip6_rt_pcpu_alloc(const struct fib6_result *res)
 
 static bool rt6_is_valid(const struct rt6_info *rt6)
 {
-	return rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
+	return READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
+	       rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
 }
 
 /* It should be called with rcu_read_lock() acquired */
-- 
2.53.0



