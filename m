Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432999;
	b=0yYmsCyaNlaNtNcIaK67+vxlvkh1IaIymg2MeVn0/3vheAFNsT02VdKLTMVh6KbHImMZ
	 Yr/fO3G/nMXLQz9QEOuEZATEzm2T2T/3ZylMkwncCue/Oiv/ahA6OQB6TO0tEE7sWQkxU
	 GYKnkRbtkdFaAEufi2Yua9BRTpyfvb9IXpC2C4RUCLm+lgmYKcsSPrfOagODHapvlITwA
	 GoFnkFFKYACzk0m+qQhzoqipp0eQovZTkuUr1RoSfw6MmctBh3NHT35z1nTiNANVSFuVv
	 R2Bsz+fjKQA5rZuw1Lql3oPKjXTh89i6HSVAKcGEHzEvuyx80ncWYf5AcjlhdbNyR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WaIPA9MuM5RXF/kSRf6CsPZLpyDnMzss50bbtuoDDvI=;
	b=t0Z/+fTmy2+EpUdukb0q4Lr+zq80MI9eEIdPVyeFEKJDFbZkMnEFttZKeiV+OKfaWR5C
	 lVtVU0T1/gBHGxpVDW1u17mMa8FVp+0//ox6m6Gg+8ml1o4BjUpGhgArg0YW+pj6XjiB0
	 mvmrW9qV3YvssZmuzgNl0ELkMWrkCUToUuP1ePJMKc4KpSdbHD5Bg5Mw0x6m7PdfZwiN4
	 J7K+3BsJ1KNWfUmtoKDlOZqFUqjSo2q6NKugp1rLKlF9TTyxOc5w1a1QwfNyNKPlaKA7K
	 TvXTyhq5ytLlEEaPoCATtXdLFVPjh86ac71DmrFwUBQceDdHvKkGKU/nuq7lce9WLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vUQbphO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB1C606A320;
	Wed, 16 Dec 2026 14:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vUQbphO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314621F00936;
	Wed, 16 Dec 2026 14:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432999;
	bh=WaIPA9MuM5RXF/kSRf6CsPZLpyDnMzss50bbtuoDDvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vUQbphO6/btQV0D456ffnnJBHCNB/cr1Pbk1rQd2mAXQyaMAWsSmJ8L30doWdksc4
	 Xta8EFRrXp3TeicwLeGsZ2+F6biDrTtYdr/vjECCKTjNOmairz50emAtyZ2TzSkVVd
	 /AcicSDuq1aOa30QfEYYCr4SB2TYcr1JbwcPEG/I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifei Sun <yifei.sun@inria.fr>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0050/1124] ipv4: keep scanning the leaf when a nexthop object is unusable
Date: Wed, 16 Dec 2026 15:36:31 +0100
Message-ID: <20261216145343.933416163@linuxfoundation.org>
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
index e2d9b25950cfa..b9ddf07b16ab0 100644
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



