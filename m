Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433192;
	b=obIir8oUiQrSTdxlktTuMTjODpHkwC7JszwuY7bQCzgpegNOfFCaOiDn71+PHzzoscm7
	 CgVyzR0QLk1wa/zbohlc3KwyDGL/9+YMYcnUUEwMopyRxe3Gj44Ad6jJzaz4EGAqIz5Ue
	 HbFK/TahahfaW1Kjlfa5HmuZMJR+1EOr47H27XK7HuhDQ1GrxxMmeXVirmYqGm4Yy/zPk
	 DTQW3XG0/0kFh8YvgqpD8/NEvE4IGhOdnMDvNWCIB8oe42qzr5e62HDjPEjSDboIzCKiq
	 HcqFCJqMe4hj2piD+NQ2NN6RrNUyn2hNGLocNGviSCw81z74wUzDpwX8+mXpiDZrI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6WIkDn8npA81GiAqAOcGgyym7ljnSyPlVW4ItnlfTX0=;
	b=BCFzH3eVukQhBnWv8wtrnfyEfljpIEMXNvgLfRhstD/ze5GJ0ak0HfM8Briu9aDgsxOl
	 4vc3TvF0rtDkacSUge68AWNSvsPH1jOdKZL/pZFyO9oZ2Fbcnae1aHk8GHHqAsvVQvd/d
	 fHMeOuZek1rz8rcx+HR3zof92bfgoRTs39K5oDqvry4ZGTJCABdq1Qp6sI9x8RxuF2s5a
	 O2zwJus3BRLRFhg6EJRwod28opVw+XBJVoHjtkLU04R+dwdRDHxmYezGf2w9gd2usnXVr
	 bcdzbQO90SHiunb9fWBc6uYvhYKM6KrL/JTrIbKCcbAH/d0Z7DRcqN2tdwPfLQuDZ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SaV1hjel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC4C606A31D;
	Wed, 16 Dec 2026 14:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SaV1hjel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0D31F00936;
	Wed, 16 Dec 2026 14:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433192;
	bh=6WIkDn8npA81GiAqAOcGgyym7ljnSyPlVW4ItnlfTX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SaV1hjelgq8eZWVfaBSnd834BvBNJCCEHpw7sacfGdUDp9xrHNrvmo5x20f9qddJ+
	 beI4vH23UdBcWYkN6FwjoW8BwZ+Pk+TMc6qPrpWxPcYKlxzrz8SzClZocRUSa/qUdv
	 f9ET26VkP4LEe5n8WoHULesO7rAclQCHG8B4yxV8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0079/1124] ip_gre: clear the optional GRE fields in ipgre_header()
Date: Wed, 16 Dec 2026 15:37:00 +0100
Message-ID: <20261216145344.621176122@linuxfoundation.org>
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
index 149a4e83b6925..f01e0a7d58512 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -907,6 +907,7 @@ static int ipgre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	iph = skb_push(skb, needed);
+	memset(iph, 0, needed);
 	greh = (struct gre_base_hdr *)(iph+1);
 	greh->flags = gre_tnl_flags_to_gre_flags(t->parms.o_flags);
 	greh->protocol = htons(type);
-- 
2.53.0



