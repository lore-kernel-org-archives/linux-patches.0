Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442621;
	b=MAiEql+g0h9I5g5i6rKqmDVJUfBBuL8Y9ELlrxAFWKeYqlNn97NG3xuJfrYJbRgPBH5c
	 ShGt4Gra14lAcFhIHHAuJ5cMOSveKc+j0yF4gen532JdkXyIdfkXBgWczCE3WerLjf6tj
	 XubYAnh19mJuGTIyAVA3EWaw4fTvKYOq9Dm5mND0IppTK7i8iI62vH9sApKYC+ShodS3V
	 IzCNWHIbCk9tTuFKEE85WGvtm+Eg5VSktk1i2h1KEh9co5d23qlrVeY1ZjwvZlGln7ylZ
	 4MtEMSN7sxpE5rPGnJAkohXjK47YIgNvEZLk91eBIIE6km77luW6xiRv+e6w18vLxqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VXW/LLo1sy8E1fMGopO0VEYHV6QfXxxQK4DR97g5aIg=;
	b=jOQSQ8ym1PkXknEMmchQl8cAMYCRGrIdyB7EJqhkjgp3/CmncZF796V3uraL7tMpR8/2
	 FRjy7WIsQe4c3iSAQxNhZrdf0HVxh0JJVLX9Z/4BdwlxZ2MkqtGmnYLk/FnbScLBZqSHZ
	 J8gIKcROKEUwMyXBYhOP7h1HcdnCmPhztm4Sr4LYAqpaEzGtKt88Q1HZLEWDB0vyDVW9o
	 CacYTYpEp3OhfKlk7DDoWVTC6Ho3vTaQRRoOGtZtdRTsqUoh4PzCt8y0MXHTXaSCdYQQ0
	 s4boOQ94MZcn/eVIqyEAlgbRWSDP+5ZFxxanzSBBMu+XBdALzaW3CfiiuEl+8mk5nhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wW7ac/c0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8679C606A31D;
	Wed, 16 Dec 2026 17:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wW7ac/c0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0C91F00936;
	Wed, 16 Dec 2026 17:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442621;
	bh=VXW/LLo1sy8E1fMGopO0VEYHV6QfXxxQK4DR97g5aIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wW7ac/c0JLhpls/Pagu3xkLae5e6a4SvLlDVkeovzmspgVYx9JlbqyKMetl6QAHI/
	 zDBTImlHiewyrtnixru/1sY7ckaY4/C+wPo0S8RFCBlDQIVuxvRaZ8MbxbptY8DMRa
	 qPCPtDH4WSFnR+Oab/sXQQEqFJ9rQ+lbIbQ9Xnps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 101/631] ip_gre: clear the optional GRE fields in ipgre_header()
Date: Wed, 16 Dec 2026 15:44:37 +0100
Message-ID: <20261216145256.770430400@linuxfoundation.org>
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
index 4e72b2a37a635..c305c0b091128 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -871,6 +871,7 @@ static int ipgre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	iph = skb_push(skb, needed);
+	memset(iph, 0, needed);
 	greh = (struct gre_base_hdr *)(iph+1);
 	greh->flags = gre_tnl_flags_to_gre_flags(t->parms.o_flags);
 	greh->protocol = htons(type);
-- 
2.53.0



