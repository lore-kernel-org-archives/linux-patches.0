Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441216;
	b=e9DMxWYGQQ96uh0O05Elqg1Sgaq1TtaScR0ZMz6HcMUpSdUnx+zjGM7P/70FAOmCW0Va
	 KYjPVRwdAIYEECsUPBxb/N3ZYBmefHQ1673i7C3UUI4SvAoI/U0jARZuYLlr9VZmcIw0J
	 mQihlqCpdNo6R4k9DPVVuYgO4BG3yaBTzji/VgNgt+5NTFAfJPpbbDuMJK9Gt9bpRzZNd
	 X7ioI5DFseNsbK+WCjvcOG1880feY+/I4vDy0aJ0gX1emwiOT1A613NuSVuWQdQ2SYrOD
	 L4OGNP7w9bODUtiJ3esrgr+bP41xqHrhV9q6+7WB/km/MGGG1vkh86W6iM+qCQJBgIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0D7jsNEMmnfAv04mABJUd1eLtEEulNI66eJOO9ueE5k=;
	b=lGP1aNHVClqWbOu0g1+KoCFJnPuGpKSKaRcf/PBXvH4T0ucv0PYasA3BauCs4E/AtZhA
	 qBpNFW21OYUeSe6YzCXf5dEExzc2VL7y+E8pgDuvBJ4Uf3gJjG0oUg/IHK6IM009O2abg
	 uVeI+YLnubOfEkKX5bOT8ZlVnRlB6cQq3rEon6ngcthaWEq31WPENg7StYje5ZjMl4mso
	 oIbbxqvaBWf1zrFkIVBSvMW0xXktaKmz3/0KoaXjIhK1Dz6humbFpPCoXKXhbOtv4pvSo
	 lGRqNULBeamKTvUT/rHF8QkQw9oxfBJ2I/mtB8qmOmwgLAVXv8PRnDJPcWeR6xPJoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CYfvvMha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B6F606A334;
	Wed, 16 Dec 2026 17:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CYfvvMha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F391F01562;
	Wed, 16 Dec 2026 17:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441216;
	bh=0D7jsNEMmnfAv04mABJUd1eLtEEulNI66eJOO9ueE5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CYfvvMha0awERMjGdMS3eD6eMAGPI5CqNM3BtxWonttQcR5j9r+Qa0/YgeY/VIYQP
	 XzFpMDwEj2uJEpsmJPCOrONxe1axXFa/h5g+SVdmvzA4G2AFcTJFwOlnXxNjet9Tan
	 EPgzRZabbJhvpDEGxmJmDu3s99i62qxkV2LfoXRU=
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
Subject: [PATCH 6.12 307/747] net: make room for the tunnel header in skb_segment_list()
Date: Wed, 16 Dec 2026 15:46:17 +0100
Message-ID: <20261216145314.224165483@linuxfoundation.org>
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
index 833a0d24cf7f7..ac70dd81a5d5d 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4697,6 +4697,10 @@ struct sk_buff *skb_segment_list(struct sk_buff *skb,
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



