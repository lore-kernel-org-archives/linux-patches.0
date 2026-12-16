Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440613;
	b=G7IhPVfijK7oTA8LNLpFJuAswNaoqksts3YrAMFwkOYbccZBckMJlg9PE89+heWly5ox
	 v/ZbqIltEOxVq/2f3aPYDNnM7Y9hw4nvUo6W5LdJHCB0kO461I25BaGypLPVFtgtZ2zAh
	 IzmYuQsgf11h3I/oyXxso0Xv9yKB+rfBILAwViw0ZHRNHYpYyJc+yR5bu/U0IuCH5fMiP
	 +FOylG3dsgDe7hk9qPy3R1S/7XnuqFhU5cB6OScDJ2raUiU8xbf2ql3ylqUJApYONjSLy
	 QAwvOV9LTGHNc/S5/kOKwvsp1sqTgEgLajh968SIZRHu2Dg/FblFMI9LT2MIiXCQCVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yGFtrqp+7iK9r8gUHs3HjqDBIKhKatZkvEBYed/8mhA=;
	b=lOgpNo+EvwCnbfsURDsEvJfBAn5LMW5/IpGgvxJf1+jVznMNpSFvak8QGWS98Rmy08pl
	 VzGfGUDk9AD1bPlATpZ78gRzJmc4zNM38phaOZAPi9HbQ8B5daD1vx9zAdNLTurUu5IWW
	 ZWQXxqVuUtXLw7ApB9k5lHzli1QgoHvJsTzm97JeCpuAW7AD0XutUsrnLg858kgg7w0zr
	 lVMFHD2a2FsdZHbwKLPnA9AOgLPwiV9M/FLBXRIn2rwYm2LdRuLcbvN+zkVX75CaBenit
	 msDqCNKGn0vz4V5ESOfEquCANKbF2ty7CQ8Mya4s9RGMUtY599ZEXLbQRxdj6kS6qXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cR22urVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B88A606A31D;
	Wed, 16 Dec 2026 17:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cR22urVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A093D1F01562;
	Wed, 16 Dec 2026 17:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440613;
	bh=yGFtrqp+7iK9r8gUHs3HjqDBIKhKatZkvEBYed/8mhA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cR22urVPBLVr9Tf9dQP6Io86c5bo9BihvN19qPKe4BW8uoGnXIWRpQKeCGcY4BW8g
	 P3dNR34yh+B7L3OkQJW9B/QQHSvsC5dO7AQnzD+6nELHQwnccePG25bdM/olQGDpQl
	 5nE65VKEqK//alV/8luwcCqCpBU5HIZ6d3uMGMCY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 130/747] ip6_gre: return the full header length from ip6gre_header()
Date: Wed, 16 Dec 2026 15:43:20 +0100
Message-ID: <20261216145309.179101892@linuxfoundation.org>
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
index 4f1b1030cd41f..4397ebcdd7ca4 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1405,6 +1405,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
+	ipv6h->payload_len = htons(t->hlen + len);
 	ipv6h->hop_limit = t->parms.hop_limit;
 	ipv6h->nexthdr = NEXTHDR_GRE;
 	ipv6h->saddr = t->parms.laddr;
@@ -1423,9 +1424,9 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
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



