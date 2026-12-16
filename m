Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438258;
	b=r1F2J3+fQoaaMNM7yseRo4xwD0kh/Kld9xlPBmRpulK+/qqzavS8QxOFYaT95iVmYyms
	 S6lACiPFVKGQPWB6VX3MCA6WMvVhY2nplE3GN/wyZiM+qQUeHaFpqHZJ2Qx4TS2fbgiu0
	 X+EtTzX1AR5dF83b02csSrhAzwx5Vc0GBz3lHhyoRV1NoUa8FDvT0/BF2A3cCArpRMIVQ
	 hrIU1l6QGJRSsc23JWFED/x5wG75H1U1Mln4Z9WHXzoXPgP0yy6IIxMUhYjdRzVvSdunn
	 q+bSVFMlzKbRNO1OGsOtBXHj+cNhhVvrQZAkXjltvRdHvnowrJLciLSj1hjx0QXhPMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DcgZGwAvX1Tee/KQ+9krsxRkvqo0qWFwzHFabec7nU=;
	b=mK6z6ByM3nXCyZBSMhib/GtQD5HJB//8p76ZNYEIhTM5eRXoZ2Yor6McUVWSE+nHX1Bj
	 0mOcoaLKOKAdRSdNsLDvUxDbDR52s8Rmt2b50g2TXnbRu9hNiGJCxomTDoU6atvlNpZ4C
	 NmeEyTfdWwVGY25qx4sSqnedinhxP6HpH1fHAJtUjL1NKrMqAFQLHFNkeNWwNrpSOi+ZX
	 c9ROJNp6tqyT6oT92+uzyzNE5f4ll1G7OV5aGNPslLVyQ+moq7p5RFo/5TvD5g7R+22Zo
	 X2f4U5uGz5l/fgPeHlrtxKX4Rj4osMkX315gXbRENUHBzSxWRkfKJ9bM5RvgPlcaVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0FwCeYVG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2568B606A31D;
	Wed, 16 Dec 2026 16:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0FwCeYVG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C751F00936;
	Wed, 16 Dec 2026 16:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438257;
	bh=3DcgZGwAvX1Tee/KQ+9krsxRkvqo0qWFwzHFabec7nU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0FwCeYVGErIjsgtLV3ZwIBFZ+Pz7OradhAHsVXi/1fIvsSxoJD911PyQIl+8AmhNe
	 wpUZ+7632mpkzj9GKeub3knhEfPPGp0Oj9QPBTnzWyuGK32IplWSbiYZD3WVAHXhM6
	 fsS6CGxc+VmaSilauUyQ+4ymOKO48Syq+QhSyNJg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <netdev-bot+sashiko@kernel.org>,
	Justin Iurman <justin.iurman@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 279/986] ipv6: ioam6: do not modify shared tuninfo eh.nexthdr
Date: Wed, 16 Dec 2026 15:42:18 +0100
Message-ID: <20261216145336.039205298@linuxfoundation.org>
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

From: Hangbin Liu <liuhangbin@kylinos.cn>

[ Upstream commit 5aac571d919087d766d85729e0b53f41d275eb7b ]

ioam6_do_inline() and ioam6_do_encap() stored the next header into
the shared ilwt->tuninfo template and then memcpy()ed it into the
skb. The lwtstate is used from multiple CPUs without locking, so
another packet can overwrite eh.nexthdr between the store and the
memcpy.

The packet can then leave with an HBH nexthdr that does not match its
payload (e.g. TCP labelled as UDP, or a local packet labelled
IPPROTO_IPV6). Set nexthdr on the per-packet Hop-by-Hop copy after
memcpy instead, leave the shared template read-only.

Mark the tuninfo argument const now that the shared template is no
longer modified, and drop the unnecessary (u8 *) cast in memcpy.

Fixes: 3edede08ff37 ("ipv6: ioam: Support for IOAM injection with lwtunnels")
Fixes: 8cb3bf8bff3c ("ipv6: ioam: Add support for the ip6ip6 encapsulation")
Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179336082844.3134.1265197633714491521@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261112-ipv6_ioam_lock-v4-1-89e3381be525@kylinos.cn
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ioam6_iptunnel.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/ioam6_iptunnel.c b/net/ipv6/ioam6_iptunnel.c
index cfb2c41634a0b..e8be0d922f746 100644
--- a/net/ipv6/ioam6_iptunnel.c
+++ b/net/ipv6/ioam6_iptunnel.c
@@ -254,10 +254,11 @@ static int ioam6_do_fill(struct net *net, struct sk_buff *skb)
 }
 
 static int ioam6_do_inline(struct net *net, struct sk_buff *skb,
-			   struct ioam6_lwt_encap *tuninfo,
+			   const struct ioam6_lwt_encap *tuninfo,
 			   struct dst_entry *cache_dst)
 {
 	struct ipv6hdr *oldhdr, *hdr;
+	struct ipv6_opt_hdr *opt_hdr;
 	int hdrlen, err;
 
 	hdrlen = (tuninfo->eh.hdrlen + 1) << 3;
@@ -276,12 +277,13 @@ static int ioam6_do_inline(struct net *net, struct sk_buff *skb,
 
 	hdr = ipv6_hdr(skb);
 	memmove(hdr, oldhdr, sizeof(*oldhdr));
-	tuninfo->eh.nexthdr = hdr->nexthdr;
 
 	skb_set_transport_header(skb, sizeof(*hdr));
 	skb_postpush_rcsum(skb, hdr, sizeof(*hdr) + hdrlen);
 
-	memcpy(skb_transport_header(skb), (u8 *)tuninfo, hdrlen);
+	opt_hdr = (struct ipv6_opt_hdr *)skb_transport_header(skb);
+	memcpy(opt_hdr, tuninfo, hdrlen);
+	opt_hdr->nexthdr = hdr->nexthdr;
 
 	hdr->nexthdr = NEXTHDR_HOP;
 	hdr->payload_len = cpu_to_be16(skb->len - sizeof(*hdr));
@@ -290,7 +292,7 @@ static int ioam6_do_inline(struct net *net, struct sk_buff *skb,
 }
 
 static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
-			  struct ioam6_lwt_encap *tuninfo,
+			  const struct ioam6_lwt_encap *tuninfo,
 			  bool has_tunsrc,
 			  struct in6_addr *tunsrc,
 			  struct in6_addr *tundst,
@@ -298,6 +300,7 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
 {
 	struct dst_entry *dst = skb_dst(skb);
 	struct ipv6hdr *hdr, *inner_hdr;
+	struct ipv6_opt_hdr *opt_hdr;
 	int hdrlen, len, err;
 
 	hdrlen = (tuninfo->eh.hdrlen + 1) << 3;
@@ -314,8 +317,9 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
 	skb_mac_header_rebuild(skb);
 	skb_set_transport_header(skb, sizeof(*hdr));
 
-	tuninfo->eh.nexthdr = NEXTHDR_IPV6;
-	memcpy(skb_transport_header(skb), (u8 *)tuninfo, hdrlen);
+	opt_hdr = (struct ipv6_opt_hdr *)skb_transport_header(skb);
+	memcpy(opt_hdr, tuninfo, hdrlen);
+	opt_hdr->nexthdr = NEXTHDR_IPV6;
 
 	hdr = ipv6_hdr(skb);
 	memcpy(hdr, inner_hdr, sizeof(*hdr));
-- 
2.53.0



