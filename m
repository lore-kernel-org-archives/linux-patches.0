Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915998;
	b=ifA/Psyo4iMgD6CVENHvMHaHU529Nu8KCaKDDBHBAVLmBT9P5trX5/xcbvCnuYLglkrQ
	 VbVv3NooBy97TJqqyz9hyHg2KEyBuDoInYh1m7634jAFUmw6xqllGO6XzmZhEY/QJ/1zu
	 C/dZleipWCELAzux/FbcHTO5K6ldi4U6swbZwDZWqaOmVEGRnz4SHCZIMamDwhWlNiwkc
	 567gLjwDT3LyK+bBoXCRAdiB3qLOgu4kvccphm54Fj9r4FOU1DECcZdNdKMd7n3iE4pg6
	 HXU+Q26GzjsPLdv6A1Dvyv+DvYsJteGbi+zfYvfXWfShlIBt90tbF1wZNC9ixmeiNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lUSbJH7wpvYa/gQqifliOa8GDX+Kl1orzOgpxkaT93U=;
	b=ZvVUIJeX1Kw0v7qAg5o726nnEgsFHOYg/wnc6DSMGP5t6TKKV57bgMiBiynhl5j/GQYx
	 nfxX5SfnofddTx2s2t7DOyHAb9ILX5gmkiapg2ro/gxbetmW54idz0ZaRE1tyWha38ReD
	 j+QfwPwRH0q/8SHB8GDS4fvMlj/wpz0t4ES3lRT6cNOzQgEP4LMQD7BQ5zZGxH9tX8+Fu
	 nx27Pf9odjvm6C27tKfkhYI3zC9DEnD6zJfs9Kv68HV7YHU/LAwJEHCjupgzyKTcVrc6Q
	 TUYC/4rYqBxe+E4sYeOufmXPcGuj7z3seMYBwid5fOzljq5IL1BOhR2mL26wRmRo1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OyAdCjRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEE5606A338;
	Thu, 10 Dec 2026 15:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OyAdCjRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4341F00A14;
	Thu, 10 Dec 2026 15:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915998;
	bh=lUSbJH7wpvYa/gQqifliOa8GDX+Kl1orzOgpxkaT93U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OyAdCjRbkchVGY/U7m8eKWWhwyullREmt/k3iE8uh/XHkKZTHD+eITbX8/uBLcPYi
	 MlyYqv8/gG773l5ylRtu7QAUm/k9vjyCvlNhLV2M78IbiFdoi8rBE9H5NTniFh6D4h
	 X6a4nfafkqm8Jc82ZsoyLn3ZL6EEHvbySyqiVWik=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiliang Yuan <qiliang.yuan@linux.dev>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 188/502] ipv6: reject released nexthop object routes in ip6_dst_check()
Date: Thu, 10 Dec 2026 14:35:36 +0100
Message-ID: <20261210134028.187949953@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 03d323d693e4a..40e25c3a9c8a1 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1444,7 +1444,8 @@ static struct rt6_info *ip6_rt_pcpu_alloc(const struct fib6_result *res)
 
 static bool rt6_is_valid(const struct rt6_info *rt6)
 {
-	return rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
+	return READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
+	       rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
 }
 
 /* It should be called with rcu_read_lock() acquired */
-- 
2.53.0



