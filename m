Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437892;
	b=nN5JRGkjit4UVcVsHY3u6vqcuMx+D5EeUbN8CIllDgrkhUT+BaIeoSnq1fLeIxFDGpAX
	 w51Gw4XAAwcSWtJbY/cTQrLskpVZpDXChuPnZosfXkcMwHNeap4PEVnOdnPv38x4tjxuL
	 vSjEngn6AoxmmMDSU88fz0bzuKWqCJpvByyjupKftAF8HBCFtaBaLfaj4FkV8isKTNTl7
	 TBShHromXzgxALFsktjcuRagDQM26ir0KE7vyqp1HKcUIi5YR4xnwyXfYYvydE8cZ+ZLk
	 1sz6NT5FLSSG8A3/aMtlAnHsgEF6u0SMT+19UjTVIPPCM1I7iCw7EdmEgYNfaxyMnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RdpbS6jyaptALMHskGlHZlAGO0tbwqzHHvViRiQNliY=;
	b=0O1OD/AUzVg8Gn2GqhvUSsfOk4Nj8CSzzG+NikDTx07ESVB8nwtcJtG+y5REdtb64BuV
	 ouqr2BeksYPaZUgOsC+nt8Q1JML2AwhzDR7qLxcO9cODjhi531OHBXooFTx9HPzUfCnGD
	 zDeilmjvY3yz9Aj1uLicadDtlvBblX0C9mXXZSnOu4ZIxkF4VjqGnSD8ejkCL19OVOqYx
	 Y8/twKRTBQiHHr3Jhs5c9lM6hgS6Vec1zegX7qtTYdwBmTrnRLs3BX596evVm8yN8AMR4
	 MsQBXIllLS5YigSZ29a7dIacbB2z7Dn0gBLbKcHOvFgrspPDLYa4uh+Q+uqbKKHP8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a8s+CJgP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6ED606A32E;
	Wed, 16 Dec 2026 16:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a8s+CJgP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157501F01562;
	Wed, 16 Dec 2026 16:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437892;
	bh=RdpbS6jyaptALMHskGlHZlAGO0tbwqzHHvViRiQNliY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a8s+CJgPBgQ2WJR+MP7vm3DAH+UJRvkj+hZ2YA3yAiFCqNg3R2UL3xUhdLF7BkNnM
	 EMzeDl4u/y4N5/uDyORvLEnsDUJ7W/JsxapwI7kFny50fd3AFXMwh8QH8F00nwZ09v
	 /Z6O9/ec1frTu8XqETtBAao4uch0AxwXX5+NDzkY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 099/986] ip_gre: clear the optional GRE fields in ipgre_header()
Date: Wed, 16 Dec 2026 15:39:18 +0100
Message-ID: <20261216145332.010721061@linuxfoundation.org>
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
index 7df1ada13c2a1..d600d7c44ff51 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -906,6 +906,7 @@ static int ipgre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	iph = skb_push(skb, needed);
+	memset(iph, 0, needed);
 	greh = (struct gre_base_hdr *)(iph+1);
 	greh->flags = gre_tnl_flags_to_gre_flags(t->parms.o_flags);
 	greh->protocol = htons(type);
-- 
2.53.0



