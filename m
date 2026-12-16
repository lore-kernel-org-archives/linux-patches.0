Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441015;
	b=pRsFUJg/pQFeOeZxAEf6IcE7N/mmtU4KCzBimIj7FXhK6qpKm91iAe3wazVIylkl4Owx
	 ZiQoezg7u/I7S8oa9lSX27vTD9xYoScfT0O5pXVn/dHPixvzMEVhIsVTA0+FfLtnOn6UR
	 jiVo2UINbf8aC0Oew+E8hcRuVKxJOc9OjN2+PUbsid9Ku0R+p1b+sYcNfcz2sEcydfSpk
	 z2s8qkZrIreqdFJ1m4tmhnTNJ9fPKB38TVmEii/dHs6ZnhD8DprOPbLhYxTuew3Ieo0W8
	 d5gatBY7F3TY43umTvSoOZJWkh/W6kuHrVLnw2uesAXl4vEdicuhADSTJYD57/QIQgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N2PHzpfWK7eTvUMvyax2WRcnS2wOou9WTFs49bRiMXo=;
	b=xfi69uW6EJpUHSTQm0xgPpHubLn+sh2L24OBq5UEKV0+z/ty10CjqnnbSpS6lF805Tna
	 UB3ceDU35rgbDIhS9gTo93fl0hZHtuRJkEiqweMCfzzw7/OBB6x3Ztyz0hDaUgEIqE3Yy
	 iSPjpVTx3XY0vGEtoM1hfhPUnAIX7UOTzuADEu5wgvDq3onrhiYXhDlTL/b9rG+SK2aha
	 4/ckzxXxL5WibW7yLS2MO9Jhe1jOYTbiL50hXICRyuJzgXkSUFVWutAXRNgJZ4jIEhIjt
	 iRrixH2jKzpjExIjPVijxfleDVccfro8lqsDAUZHQZ/9Tb1ReWiehdTpmLYuoSFOzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GBkQ2R+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E384C606A320;
	Wed, 16 Dec 2026 17:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GBkQ2R+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433C91F00936;
	Wed, 16 Dec 2026 17:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441014;
	bh=N2PHzpfWK7eTvUMvyax2WRcnS2wOou9WTFs49bRiMXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GBkQ2R+FCk9bNDHw09NbegC2DguCQHRJPppHuOj5swKtKA6Y4KTilf8oNISjtNVLa
	 yxYYrR8sTrzXQk4Qx89Df4e8VaBM/BqpJB0UdVJUe1TDHWleKoqmi/Keaa82HZWELM
	 W/BntCWHOPw7tboW4eq9FNBBnwYiP12vV7mbszp0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <netdev-bot+sashiko@kernel.org>,
	Justin Iurman <justin.iurman@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 274/747] ipv6: ioam6: do not modify shared tuninfo eh.nexthdr
Date: Wed, 16 Dec 2026 15:45:44 +0100
Message-ID: <20261216145313.306992880@linuxfoundation.org>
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
index 7cbff7a0501bb..ed343f3e4f267 100644
--- a/net/ipv6/ioam6_iptunnel.c
+++ b/net/ipv6/ioam6_iptunnel.c
@@ -247,10 +247,11 @@ static int ioam6_do_fill(struct net *net, struct sk_buff *skb)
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
@@ -269,12 +270,13 @@ static int ioam6_do_inline(struct net *net, struct sk_buff *skb,
 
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
@@ -283,7 +285,7 @@ static int ioam6_do_inline(struct net *net, struct sk_buff *skb,
 }
 
 static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
-			  struct ioam6_lwt_encap *tuninfo,
+			  const struct ioam6_lwt_encap *tuninfo,
 			  bool has_tunsrc,
 			  struct in6_addr *tunsrc,
 			  struct in6_addr *tundst,
@@ -291,6 +293,7 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
 {
 	struct dst_entry *dst = skb_dst(skb);
 	struct ipv6hdr *hdr, *inner_hdr;
+	struct ipv6_opt_hdr *opt_hdr;
 	int hdrlen, len, err;
 
 	hdrlen = (tuninfo->eh.hdrlen + 1) << 3;
@@ -307,8 +310,9 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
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



