Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440607;
	b=Q6ZCDQ/mL8VBn18uY1FHaCNWWVCl0W6t0TxfU19U9BAu6IvV3fIykEYLU46RpYifgMnD
	 bN3kLNNlisKMKrNTdDmaawvP41W7C4ICzoG8EeJ2zeVrGLfUKJAPMA8XLX1KCeMXCbeYP
	 hr8Ji88c6sR7qf8ygQiHkiOBWeFQiUh4t1LHWsDGm3HChT+/9/hgE7uqrbEhhiP+julPx
	 Sgzv6P614BHA+VuOp+uT2oxCkTTXxsszAGVnzSHQiO24Mc7gr9cQa98EBfikEFCIqjciX
	 CPF35NoXPNw8Pd7vXauwU4miC/ffixl21J0v50l4Yfh9BkY2A6X/7lmL6Psf2qdz7NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mBsqv4otyrShK/9HssQuAzr5Pi18HlBhQugZgs+d3Vg=;
	b=urQC1jRTd8h7mLsSx2B8qrzY47FTsrrT4qlelt4wK/TPulkIYeDw4oOmb9WsV/Er5Ynt
	 3KTXRiJ/sI+KXA37NwCWBbjXvzvcFFIUcHoaF3+0KSF9H9yZNyc5v4wwmHiPag9aLYqT+
	 j2i5AGAFnjItSXxfEzdoXM46fyD8exkk9nZgcNCYVcrMUn8afKkv+dtXjfVh8yxb4BVGh
	 afCqaxKeTIf7Lm+CSgHHUmfi2IB7xd5KQbMpQF/sESdQ8V2o9oEzauwDB8zpk6ZnFKV4P
	 OIiAUSVp4E7t5nCbGJ/eW8FAMqQKhLQc7wS9pDHgyu14N4kdh8S2JEvM//wNPAxT81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p4qiyVlJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF00606A31D;
	Wed, 16 Dec 2026 17:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p4qiyVlJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F392B1F00936;
	Wed, 16 Dec 2026 17:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440607;
	bh=mBsqv4otyrShK/9HssQuAzr5Pi18HlBhQugZgs+d3Vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p4qiyVlJIHYFyON1/Tt9z+/uyml4VuP2O16WBCzEmnXSrjqPea0qM6CCuEyb9wfso
	 0MU0llTxQRlmb48fNF7ph8Erz0Y4rZ0X6ee3+eni9fKrqLd8K2++HUrodCMlFGp2hQ
	 zxHfh4T07vmJj0kadrZkZHSveRtzSUDpflD4kpNQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 128/747] ip_gre: clear the optional GRE fields in ipgre_header()
Date: Wed, 16 Dec 2026 15:43:18 +0100
Message-ID: <20261216145309.126501221@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 480e4c7108fbb9f6487ccaf7d3ca1b7cbfbb3224 ]

ipgre_header() pushes the outer IPv4 header and t->hlen bytes of GRE
header, but fills in only the IPv4 header and the base GRE header. When
the tunnel sends a checksum, a key or a sequence number, those fields
keep whatever was in the skb's headroom, and a packet socket bound to
the device copies them to user space.

Clear the whole header before filling it in.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/f47cbe20b0581760174e281f0b457d2cd8f57337.1795755931.git.kyuwoncho18@gmail.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_gre.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index f4a269938340a..640e30c9292e1 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -904,6 +904,7 @@ static int ipgre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	iph = skb_push(skb, needed);
+	memset(iph, 0, needed);
 	greh = (struct gre_base_hdr *)(iph+1);
 	greh->flags = gre_tnl_flags_to_gre_flags(t->parms.o_flags);
 	greh->protocol = htons(type);
-- 
2.53.0



