Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438639;
	b=49E8bD+r+sE/PQ5gHkhhVKNt34CL2GOEud9G1QxZiJawpEAMTIuV3DWx+mdf93zXyBdZ
	 jf94vEJZBrCBrsdo9QJlcGbMPKjmh4BNQZYWYBSEoVYFKqagiGAwOGtNcGftM4Ti4EVQU
	 /DY97nWE4SDXy1G3/KhNTvZJiC71qlkPuzxyPp7nNfkOm/hwakccCy8xf3e4LeLk7y1ZV
	 GqtaK6165QI/j1UTuRfVngix0Ca0TR364dIwopSKL1RK4sbdp1jSsNSYJ5DlicRqB/7Mr
	 FgeSuJppvM+05wwSiJtKOn6FLj432g4Cg/7FqN93wTrx3lSqMWohIMbZ8tWgXtoLkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oNvJ8cXwkoYI+UFl7rmZ4sBw2k1fFDeOTwmat/mOhbE=;
	b=O3PNBIlMYpNgm7CNyav1GCm4VM8j4b1dArEH475U/Y3/cHsbE2sW1xGAffoe5F5iyPYx
	 vJYbpPlVk7Q3qjL5cV3yf1qQP8SjjgKlO+z5R3nuaI1SMjFYnE2FrY3Ati0BihDsDc+ia
	 TEO9MUBILRStEI9cLm6xMkvMOycvQvYZavukUHEZ4bIekJ7l9LLnSKzvJR6Q8U7VA8hEI
	 xljJOEd2d6C/4/GXmw/3MCYziRpSUR72OecEwEPVi/+1xUzO7nMh8jZOyWS9mEnetsj0W
	 bL1tNKK3LKKyYZrJH4+F9DwJDawz2Cf/mV9Lh+ZTIEzrTg/LNg50xb1xfj7y0bhJFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VpFg9HGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E88606A320;
	Wed, 16 Dec 2026 16:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VpFg9HGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BAD1F00936;
	Wed, 16 Dec 2026 16:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438639;
	bh=oNvJ8cXwkoYI+UFl7rmZ4sBw2k1fFDeOTwmat/mOhbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VpFg9HGLgvpauhmLJdfumPZIoxEXYUvPIuidqpjAam2pDiD7c9cz8xTfequQtscOl
	 jiXqU2nDiFX1L5UCNi4rzK0QoLs5TiQscoglTmIrKrEF0F0h2UGSrvvv0LQvVtXvyn
	 f7Qoi1wGf8hnEppry3t1NqZBxYlW1Zpyyx4jUc38=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 414/986] ipv6: dont send redirects for decrypted skbs
Date: Wed, 16 Dec 2026 15:44:33 +0100
Message-ID: <20261216145339.072697485@linuxfoundation.org>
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

From: Todd Freed <toddfreed@meta.com>

commit 2cca0ee2bc1fab31f3bdc4f949660440ac044efc upstream.

When ip6_forward() forwards a packet back out of the interface it came
in on, it sends an NDISC Redirect to the packet's source. The Redirected
Header option quotes as much of the invoking packet as fits in the
minimum IPv6 MTU. If the device had decrypted the packet (as indicated
by skb->decrypted), the redirect sends part of it back out onto the
network in cleartext.

The redirect is built by ndisc_send_redirect(), not icmp6_send(), so the
previous patch for ICMPv6 errors doesn't cover it. On IPv4 the redirect
goes through __icmp_send(), which the patch for ICMP errors covers.

Both PSP and kTLS RX device offload can get a decrypted skb forwarded:

 - mlx5 decrypts PSP packets whatever their destination address. A PSP
   packet encrypted with the server's key but addressed to another host
   on the link, and routed via the server, is decrypted and forwarded.
 - kTLS RX device offload keeps decrypting a connection's packets after
   its local address is removed. With TCP early demux disabled
   (net.ipv4.ip_early_demux=0), they are then forwarded. With early
   demux, ip6_forward() drops them, as early demux attached the socket.

Note that the forwarded packet itself is dropped by
sk_validate_xmit_skb() because of skb->decrypted.

Reproduced with mlx5 (ConnectX-7), with a client C, a server S and a
peer P on the same link. On S, forwarding is enabled on the interface
only:

  sysctl -w net.ipv6.conf.eth0.force_forwarding=1

PSP:

 - C routes P's address via S:
     ip -6 route add P/128 via S dev eth0
 - C connects to a TCP server on P, with PSP on its socket using S's
   key.
 - S's device decrypts the segments C sends, and ip6_forward() routes
   them back out of eth0 towards P. S sends the redirect.

kTLS:

kTLS RX device offload only decrypts the flows of local kTLS sockets, so
the packets have to belong to a connection to S that is no longer
delivered locally:

 - S has a second address S2 on the prefix. C opens a kTLS connection
   to S2, with kTLS RX device offload on S.
 - S disables TCP early demux (net.ipv4.ip_early_demux=0), then removes
   S2 while C keeps sending.
 - S's device keeps decrypting the connection's records, S forwards them
   back out of eth0, and sends C redirects quoting them in cleartext.

With this patch, no redirect is sent for the decrypted packets (in both
cases), and packets which weren't decrypted still get one.

Don't send redirects for decrypted skbs, as for skbs decapsulated from
IPsec.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261117203137.804424-1-toddfreed%40meta.com
Fixes: 784abe24c903 ("net: Add decrypted field to skb")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-7-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/ip6_output.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -598,9 +598,12 @@ int ip6_forward(struct sk_buff *skb)
 	/* IPv6 specs say nothing about it, but it is clear that we cannot
 	   send redirects to source routed frames.
 	   We don't send redirects to frames decapsulated from IPsec.
+	   Nor to frames decrypted by the device: the redirect would quote
+	   them in cleartext.
 	 */
 	if (IP6CB(skb)->iif == dev->ifindex &&
-	    opt->srcrt == 0 && !skb_sec_path(skb)) {
+	    opt->srcrt == 0 && !skb_sec_path(skb) &&
+	    !skb_is_decrypted(skb)) {
 		struct in6_addr *target = NULL;
 		struct inet_peer *peer;
 		struct rt6_info *rt;


