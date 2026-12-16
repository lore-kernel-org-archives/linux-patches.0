Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443125;
	b=z/ilrUACOLcyjx3bxC0g9fpXGKP9iXhc3lQXLt7snbnrElx7BupknU9UBBDPFn3jnk79
	 BejABlUI4I4zJZd9YuH0o8trkEjS4mEGAt1WF4Es5foDGkWDPHDaXHsX2+kF5r7AhhxJ8
	 Dzg4lhOPtRrBcfQPqncTFZi2ta4CVW304mHQoyKKabC5HEKqeFgRIpR1OENsZWQhkVw2g
	 +FanPUOeLDqgTinaceIgzaA/h4n7ueCKNhlOQdBlUnfvzehk13/HcDkgU9ZrVjOp8dn12
	 18vZ8pCfg4BV4KUNFaX6A/hHcDxTZtN+a65tMLHiq9NRyh3sq4VRg8cAzcHhhxoHGVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gJVw0b8DqB77polq2qRZdopTvbbJtRF9NhJ+FEBXyJs=;
	b=qf4wp9/yvoyLqR8UH3Iu6SxACnvu5UlJaeN2SMbg1HtIxwQd+lX1+r8gQOD0tlewqO4g
	 gIc7ys5hUQ8OEjK5cVOU7aJUJKqaPMEJujWck2xg7tHd6Gk1GdUNe7WgubBPVheEdM6dc
	 Y+eXeJqQWff+ipIEraBK9bEaBEsHjzvemyfIYCxfcgyLPQH49/O1rddLNXv+Ta6COzcLl
	 J1+lz9w8FFL42vTBom7pAJbV9rhX4mGr6bp0Lrm1+acLu7QZf7AMd3/zOG+Cdh2hUIC13
	 hZgrL9YlO+QYLNdsSncJEO6gR202K1Jeis61xe98vhauZe4YNK0oku5OeXe6toiufiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="RHoa3zl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5080C606A320;
	Wed, 16 Dec 2026 17:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHoa3zl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249341F00936;
	Wed, 16 Dec 2026 17:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443125;
	bh=gJVw0b8DqB77polq2qRZdopTvbbJtRF9NhJ+FEBXyJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RHoa3zl/74v78oqGTSEnvgEfSfvEEZOp4GCMOqEttQudx46Pn+aNfNTXu30vXapuH
	 9OAjdcfCnYy8U9zGuebgeQDCsQ+y5Uo+rI3TUQd01NDLaK+IqNMIHVeWg06JA+uu7S
	 gmezSjDnAh+lxq4Qixpw8o/6ZMT+pllSSTP1Dc5E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 242/631] net: make room for the tunnel header in skb_segment_list()
Date: Wed, 16 Dec 2026 15:46:58 +0100
Message-ID: <20261216145300.560735043@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Julius Bairaktaris <julius@bairaktaris.de>

[ Upstream commit abccf171fa8e97954e74934bde811d76a5410cbd ]

skb_segment_list() pushes each frag_list member back to the outer MAC
header and copies the tunnel headers in front of it, but never checks
that the member has the headroom. A fraglist GRO packet forwarded into
a tunnel and segmented in software then hits skb_under_panic() on IPIP,
and on VXLAN the copy writes before the member's head (KASAN:
slab-out-of-bounds write in skb_segment_list()).

Call skb_cow_head() on each member before pushing it.

Fixes: 3a1296a38d0c ("net: Support GRO/GSO fraglist chaining.")
Tested-by: Henry Martin <bsdhenrymartin@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Link: https://patch.msgid.link/c976a72586cda383b3e42486ee3d0176033b973c.1794151759.git.julius@bairaktaris.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 7ec61b674d617..60492c155d4bb 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4410,6 +4410,10 @@ struct sk_buff *skb_segment_list(struct sk_buff *skb,
 			}
 		}
 
+		if (!err)
+			err = skb_cow_head(nskb, offset + tnl_hlen -
+					   skb_network_offset(nskb));
+
 		if (!tail)
 			skb->next = nskb;
 		else
-- 
2.53.0



