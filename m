Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444413;
	b=V724dTN+HQiKjkGFoR0aoCm36HWNvTTBi2ov/OWGBUZjguKBltovQi72XrsaqT//U5M7
	 4YD/USd8O6mqwIMeK7MuMSW0X1szdZwN0rjAV45gzuKtLmgBjNMGb3+CqUs68p/GKkQnv
	 KVygD3Zd6H4W3e2Bdu9jpgHtFsfREjxDJNUfpmy/rIPmNdoet82BwKBHS3tjU649AD4Ed
	 tA+c7Y/5U5s+YcG2oX5OUMBLgr/psG1fUoFkGnGerygtsP2I2j+60Rc67Bjc7I+60Gq+v
	 zgN4960SSS7SuEQZPdW8XL3ULzNNe9AAib1oh3dQa3NCc/if9vYlnJm8gKlfitdoK+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sxebmFfuFlbR35Y3hG8MmJD7o/laJTcYXn3r0ja02c=;
	b=akjABobvASmrkDas+Y8IWi/aBVWZx8170iBgpDgwn1EomX5TkSIi7V1uemJynGmwlMS0
	 nGqSlYaauvAaQPZryEc9NCpI7Sszr3nZ7Q7BztGLVXmjf3qt9pj37EbIDPQQknDNslqU/
	 oqflnJtRYqJ9PTnmzejzTPJgFxLO39ThgHiIY8u9jAydk8qCWe86g7jRWxyFNX9BE6syh
	 NTCMAgcMZudM5kCNi8NJd2g2ywyUvwgX/L31l8kBlSGsM4N6aGeS5mf/X00KIogQ0Qg46
	 IMDF1r2+3OdQ7HmhnnqdGeMnDETLrXljzUK5002QoBfAFU6wzkvoaEfn3gSOax6qqeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VXdWAD+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94828606A32F;
	Wed, 16 Dec 2026 18:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VXdWAD+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EA21F00936;
	Wed, 16 Dec 2026 18:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444413;
	bh=5sxebmFfuFlbR35Y3hG8MmJD7o/laJTcYXn3r0ja02c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VXdWAD+SbSDMdREi7HgoBJQ2V3jH5BUPHcBR1k4/RVNSNHzB7jfTk3UfLAEK8K7db
	 r3c4xZ6sHafm+pocD7ipmHjT920B339b1HxilzvvTwyaooRjWvmAmHqP2Dk2xoUunt
	 BGhehT3+WVrMZ8ISIx/pnlUm3j/CTZl1U9VYng1w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 100/540] ip6_gre: clear the optional GRE fields in ip6gre_header()
Date: Wed, 16 Dec 2026 15:45:57 +0100
Message-ID: <20261216145248.835988478@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit aac2d3a2eb42e55f0e13e42c1d093600a1ef81d4 ]

ip6gre_header() pushes the outer IPv6 header and t->hlen bytes of GRE
header, but fills in only the IPv6 header and the base GRE header. When
the tunnel sends a checksum, a key or a sequence number, those fields
keep whatever was in the skb's headroom, and a packet socket bound to
the device copies them to user space.

Clear the whole header before filling it in.

Fixes: c12b395a4664 ("gre: Support GRE over IPv6")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/17e06d085fe6b995d91ebea6e46965820acfcb52.1795755931.git.kyuwoncho18@gmail.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_gre.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 73ec4641f2201..96e36f9e70014 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1409,6 +1409,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	ipv6h = skb_push(skb, needed);
+	memset(ipv6h, 0, needed);
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
-- 
2.53.0



