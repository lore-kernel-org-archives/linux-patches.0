Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444375;
	b=0/2bci6eKI9379DTmbIzBwNyHLebC1/onLmVG0kzJU0uSk5Lz9Fl3b6XJzP8ahSY+kek
	 seGwlh823ioEVW3/E+WkHOtYdEwB9A4uT8kydK7sgM40SFOPbcCub9PoUVqaCxedL96iN
	 fb51O8K0ATB4vuipp2GiVUpOplJzY72b95T6pcqXPBXLbqtEi9wR1sC9PN288ftrd96fL
	 UABYVDfQvzPSRnbYJP0lbw+ZjpHXEVtI2VBsZqzes+kQXTcsvfsqUx+K2HUkQ17gX8t8j
	 cZpnkEcI606h+bEiuzGnM9EriS8qyeMA0nmMttDMHp/DEq32E0H6iXjbZo2bi3NvIpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PybAKxAEJvgJ/yMdnpDMD2a5S0dz6bQmd1DqB9Nt5SI=;
	b=fT94pRWUSLXp7lapVcyYTq0EjezSlvaIV4TWX7m91eptyTZpF3Xsu+FHHhltQ1nt7knf
	 CGk544V/vNknkCOcG4CAi9Ng1szEWSpw5X47KlPCCBImtgJ1xFIgGy3xJ8/IZoz9wutvS
	 vyMqCBEFSK/Jiaj2pSeS8HzGh25DeXI6j3XI+ohMFcFo8OTDAviqnvU7s/6S1wJKBGSBd
	 //ujgQzzn5UQNZiJ6LK5wIQt818jQGtoK/7q53/nbZENp/wGocdTW6JeaWKMchrlN/+e7
	 w3VDBKX8zKpTuIJpSf6el5MVoJLVg/78ONdOsF4hg4QktiX36v6rQWxaUr0jEA2sppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nQI+6Shh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D1D606A687;
	Wed, 16 Dec 2026 18:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nQI+6Shh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F292A1F00936;
	Wed, 16 Dec 2026 18:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444375;
	bh=PybAKxAEJvgJ/yMdnpDMD2a5S0dz6bQmd1DqB9Nt5SI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nQI+6ShhMwSKOqVxzLG+s4wBgKmDAqNrP6Elm8HR5ju1PkUX32F+9TQwIhcmNd4ej
	 Xrp954NwHVu1P99/vPkB6FDH1jpMN/JZMDKUwWFQavNfO7hap9go6L4SnVe0dL1iyO
	 n7iBaidu5dkN86AtYFxgijaKPt2TReLMxitl+FX4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifei Sun <yifei.sun@inria.fr>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 089/540] ipv4: keep scanning the leaf when a nexthop object is unusable
Date: Wed, 16 Dec 2026 15:45:46 +0100
Message-ID: <20261216145248.537134243@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Yifei Sun <yifei.sun@inria.fr>

[ Upstream commit 6f2096d28b9c14cadeafe4c30c6c841369a888ba ]

With veth1 on 172.16.1.0/24 and veth3 on 172.16.2.0/24:

  # ip nexthop add id 12 via 172.16.1.2 dev veth1
  # ip route add 10.0.0.0/24 nhid 12
  # ip route add 10.0.0.0/16 via 172.16.2.2 dev veth3
  # ip route get fibmatch 10.0.0.1 oif veth3
  RTNETLINK answers: No route to host

When the /24's nexthop object has no path on veth3, fib_table_lookup()
backtracks past the /16 in the same leaf. A socket bound to veth3 then
ARPs for the destination instead of the gateway. Fix this by trying the
next alias in the same leaf. The lookup already does this when no
inline nexthop is usable.

Fixes: af7888ad9edb ("ipv4: Refactor nhc evaluation in fib_table_lookup")
Signed-off-by: Yifei Sun <yifei.sun@inria.fr>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261126162538.2509994-1-yifei.sun@inria.fr
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/fib_trie.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/ipv4/fib_trie.c b/net/ipv4/fib_trie.c
index 9982ef0da5f7e..0e3952003b850 100644
--- a/net/ipv4/fib_trie.c
+++ b/net/ipv4/fib_trie.c
@@ -1594,7 +1594,7 @@ int fib_table_lookup(struct fib_table *tb, const struct flowi4 *flp,
 						     &nhsel);
 			if (nhc)
 				goto set_result;
-			goto miss;
+			continue;
 		}
 
 		for (nhsel = 0; nhsel < fib_info_num_path(fi); nhsel++) {
@@ -1624,7 +1624,6 @@ int fib_table_lookup(struct fib_table *tb, const struct flowi4 *flp,
 			return err;
 		}
 	}
-miss:
 #ifdef CONFIG_IP_FIB_TRIE_STATS
 	this_cpu_inc(stats->semantic_match_miss);
 #endif
-- 
2.53.0



