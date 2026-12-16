Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436823;
	b=j+xS1onCW+AdwOGORHlDMnu9VcAU2IAsTTnLeVhadJR1j+bFf68V0raN73+zGhtdIrnM
	 VZXCDftQ0ur9GPocd4pin66TD0nTwb6lLiT/aorekfUYYhYyS/byz3AS+z2+5jbhwtTDn
	 YVz66VQvNT70tSOpm+6xQIjHoX0Xthm/PbNVaI683AW41/zSFG8I8jHhxMhcSpuUoe+WM
	 xzxGsWFY+R/bu4LnipCPlBb7uXTzUzawMmfwi+homN5yA2qlHQXLpFyrd/h3m2qf0RF/S
	 1mt23KRLTXMksSKI2GRwMxMpzmxTxwesiXRxFONM4ONazI0WObFuIpQ0RR1KDER3rRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LKAKltGNSyJG02FToPVW1Tqqa7CAsq3lH5Y7AfY98f8=;
	b=lXie84b2wfb0/xeiPlyMp2vtnmIfeSJVwJSM27ZB5X/s+GjCHjnbKlQFmtIZ/3H8Fyw/
	 SDgFmg8f/sz0h1a5mPypH3HPaZGV9ivvZhNYbWU9qgTnE+lzFVixoxiABQtUGRQX4XxmV
	 OgO4d3H1y4UDjeGRdFKTBpKMSRHywxdz0ZRw7BnuM/V7lFT2OsMCSQFlTZZXAAKWE89VZ
	 fnrWoi3haer+BzfwVHilarSDVEhqcpY+S/E/kXPo3qjV1az4YpkRvF4ZpSl2TsjFrt1eu
	 uREWukWQQAAwuoYXJcTDi3X+xVbKGxUNpDLKL6qfeL/GURvIlC8HEb7Wgea39K/fw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="qXIikXk/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA2D606A32E;
	Wed, 16 Dec 2026 16:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qXIikXk/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253E91F01562;
	Wed, 16 Dec 2026 16:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436822;
	bh=LKAKltGNSyJG02FToPVW1Tqqa7CAsq3lH5Y7AfY98f8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qXIikXk/S8ubWrl8//pu4cgFSPNOsU3MIkGGOv5e3dlSNZ4kyWJQHHrBpe6dd3YxJ
	 Xyc3ubGghC9pFQfqMM09yXRQ/ccBuEkzwm3w2biKq5eZwd+I4wm7d/u2zfR10bdxtx
	 gX8OzeofIXS1/XbZBDZ4LVZaMomMuC+kBMY2AUYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifei Sun <yifei.sun@inria.fr>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 071/986] ipv4: keep scanning the leaf when a nexthop object is unusable
Date: Wed, 16 Dec 2026 15:38:50 +0100
Message-ID: <20261216145331.344939708@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index ebf26aae32d50..d7fae33182bcc 100644
--- a/net/ipv4/fib_trie.c
+++ b/net/ipv4/fib_trie.c
@@ -1588,7 +1588,7 @@ int fib_table_lookup(struct fib_table *tb, const struct flowi4 *flp,
 						     &nhsel);
 			if (nhc)
 				goto set_result;
-			goto miss;
+			continue;
 		}
 
 		for (nhsel = 0; nhsel < fib_info_num_path(fi); nhsel++) {
@@ -1618,7 +1618,6 @@ int fib_table_lookup(struct fib_table *tb, const struct flowi4 *flp,
 			return err;
 		}
 	}
-miss:
 #ifdef CONFIG_IP_FIB_TRIE_STATS
 	this_cpu_inc(stats->semantic_match_miss);
 #endif
-- 
2.53.0



