Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436956;
	b=iO5x7XXU07DFEehLQLivXmcylI7+DokmV4d6McQYXHN7Qoxew49JeEb3emc7tJTA3B2C
	 OwC5MPEHYiIw70ABIS09nV44k05GcHrjdAP1+5aYkg254I1VyBKeYytOu/oCISIR77PpI
	 ug3UsCFNwbW5/ysakWQmIlkubH/I1VFjV0S8vdQl2t8aOmQ4snLJo7CO81WJwp3w9iJe3
	 d8TAWl58kga2EgUgMyc1vkbU4VQS+WwCksFxfRcLCkppf1FoYDPJjNDHWEvhcBkMiNX9R
	 j1yjrVw0fOh1XkDR3hOkidtyULGERx/KwJabL+Hc/HQ/VHCPf5o8TpyKZUt7WBZjpyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SVNiF6nLVryPbaiUxwXXLKfEuUCW/pncilWLhlQXUA=;
	b=FkN66PaMHHruNwZ4B91BcE+YUApU4JuPjGA9HCkok/g+vZLy3qw3gxQ+b30zZ89pOSgV
	 LGPkdQyao7/ysuEOwJyKeMcMrl8IwleFenWkOomMnUxX9BaTp0hSVIGFE1iuldietRogy
	 LKLG6TWz/oH3dSnWoQopZJvXH4UTLRNh0xDxsKaUeoLRXd7gxuYZlnjD1G4Bf2Q/CUo+7
	 5fBZWZ0llwUz1G1AMJu2PcIxja7YbyStt4eLzvdZEajb1l7VptJcG3ELxcYl8sQnxN2vi
	 9g+ggd4nFPUHC+ZwQhfCTWyPRe31UPd2SeDDgM+hQnlJ2BfWvgIasGEtv/pgx9sUG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJbBe2yu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2718A606A322;
	Wed, 16 Dec 2026 16:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJbBe2yu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5491F00936;
	Wed, 16 Dec 2026 16:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436956;
	bh=0SVNiF6nLVryPbaiUxwXXLKfEuUCW/pncilWLhlQXUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sJbBe2yuv/hoZLFpNDD78EblhKhyhsQRvPr2IhAB0rPFOck4CIVc9zKMInj9nrTiH
	 vPOorRDHfxNKdldrC6vXRg9NAcvrchKm8BWHUGkynk51X5jujxgxMtOoJrkBVAVjEA
	 UD3I9G4R7fMMTNpTeyZclt3q3TJyX9YKyjlwiWDA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 101/986] ip6_gre: return the full header length from ip6gre_header()
Date: Wed, 16 Dec 2026 15:39:20 +0100
Message-ID: <20261216145332.053110463@linuxfoundation.org>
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

[ Upstream commit 52c4864252b005693930fad3b4596be78ccee930 ]

Since commit 76cc0d3282d4 ("ip6_gre: skb_push ipv6hdr before packing
the header in ip6gre_header"), ip6gre_header() pushes the outer IPv6
header and the GRE header, t->hlen + sizeof(struct ipv6hdr) bytes, but
it still returns t->hlen. packet_snd() copies the user's payload at the
offset dev_hard_header() returns, so an AF_PACKET SOCK_DGRAM send on an
ip6gre device with header_ops (remote any) writes the payload over the
outer IPv6 header and leaves the last 40 bytes of the packet
uninitialized. A packet tap on the device then copies those bytes to
user space:

  BUG: KMSAN: kernel-infoleak in _copy_to_iter (lib/iov_iter.c:197)
   _copy_to_iter (lib/iov_iter.c:197)
   __skb_datagram_iter (net/core/datagram.c:402)
   packet_recvmsg (net/packet/af_packet.c:3573)
   sock_recvmsg (net/socket.c:1176)
   __sys_recvfrom (net/socket.c:2333)
  Uninit was created at:
   __alloc_skb (net/core/skbuff.c:716)
   alloc_skb_with_frags (net/core/skbuff.c:6940)
   sock_alloc_send_pskb (net/core/sock.c:3096)
   packet_sendmsg (net/packet/af_packet.c:3023 af_packet.c:3209)
  Bytes 68-107 of 108 are uninitialized

Return the length that was pushed, as ipgre_header() does. With the
payload in place, the tap also shows that ip6gre_header() never sets
payload_len, so set it as well.

Fixes: 76cc0d3282d4 ("ip6_gre: skb_push ipv6hdr before packing the header in ip6gre_header")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/d44228785f9c0173d8671caa36b9c551075e2c8c.1795755931.git.kyuwoncho18@gmail.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_gre.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index a3020853e9e50..e4cc51f41b8c8 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1376,6 +1376,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
+	ipv6h->payload_len = htons(t->hlen + len);
 	ipv6h->hop_limit = t->parms.hop_limit;
 	ipv6h->nexthdr = NEXTHDR_GRE;
 	ipv6h->saddr = t->parms.laddr;
@@ -1394,9 +1395,9 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 	if (daddr)
 		memcpy(&ipv6h->daddr, daddr, sizeof(struct in6_addr));
 	if (!ipv6_addr_any(&ipv6h->daddr))
-		return t->hlen;
+		return needed;
 
-	return -t->hlen;
+	return -needed;
 }
 
 static const struct header_ops ip6gre_header_ops = {
-- 
2.53.0



