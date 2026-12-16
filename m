Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444771;
	b=EO/Is3w6egJqD70sd7/LQOKtg5FcG0M+AgTU0MUKhzUOJSgyeaTwL3Bfg7hjyyQfYRjG
	 r2ZYPH5x475wazo0vby+lfnS8hfistINWRpccSAkITSlY1P1hlx1OtBGzP+hRIDRyWXdy
	 v5V4LpP7e8cHvUSh1r1/lWxGJ25TCwskuFkyXiIi7Y0TeFMPCKTxni9IbiHc69n0XqQq6
	 fPWZLTmsq91WjvoZ2QR4DmXiYKOhCQxjpS3sgXbqyRlmFpz0CgrhYRUHKRvExx0P6kIuI
	 4CtQ+aAyBxRxSFyEBazpuI1Symr0C5gulnOmwRxb0tuAsrHvQwImhj12Tv+foZ0a0YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tTubGOBzSvlhMXkQwv7NCWeITVGe7phdY9tJsVMxe7w=;
	b=c6/V94ve+vMLlvqLUKgyLU6eeC5jVIgQzmETUhijhlBKqEyWGiG1ylO9PotiLFPKL1GZ
	 meE6YzOFIhHOTFgL+K/H7IVJC5U6BquONvCjyead1qdhR+hkRHxvPBwd5JkaqVEBJiqRX
	 KhtOeY7oOTwX7CMaFOPOBA1CuHoQqRuZK3uvx24LQKJSfOuKYm7feUiHh+wnClJWFvCTA
	 ZzQN6XMaZjBaBW6ybEyrVZWYK/ywOMEfzV2iLTnW6zBT5kbvX80ScBeZTObVTiAgP5qRA
	 pGdSq9+Jzt93B4POzdTn+2vaL5pe7A9FoGFvKboIsjd1cgwr883IEfxRS48Lq/BJgzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lbKWURTT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C110606A32C;
	Wed, 16 Dec 2026 18:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lbKWURTT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F721F00936;
	Wed, 16 Dec 2026 18:12:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444771;
	bh=tTubGOBzSvlhMXkQwv7NCWeITVGe7phdY9tJsVMxe7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lbKWURTTbDzW5tdqyeNInUWQVt7gGRb+1fnPuNstn4ZSpwynaK+SAdn9Ra/YmdHjd
	 oNMQQINj0elZw3wy+Bw1cL3L6nGk8OXUCfvW8HVH+vOcaEdqS5gIq5FDLrWtPtwPNs
	 myqbPW3BMlqPVBgYGb2q8i7Yt7v5xayYgqI6QOGA=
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
Subject: [PATCH 6.1 225/540] net: make room for the tunnel header in skb_segment_list()
Date: Wed, 16 Dec 2026 15:48:02 +0100
Message-ID: <20261216145252.478388883@linuxfoundation.org>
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
index 9b8dcf61ff3dc..f7b2611f0dbf2 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4109,6 +4109,10 @@ struct sk_buff *skb_segment_list(struct sk_buff *skb,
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



