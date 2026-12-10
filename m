Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915208;
	b=kqGm8OTJ+TxumyDd75ggZfDgqydJFrGgo2YjN9hosKVX0zxkeheBj5Ndj1ItlcGn4UA9
	 hc0FIVUEdWnsvn3ntcCucvgMiLlYPVwhIcb6v5wVx0lUlrXgoNDNu2LscySfP0fA1bMUA
	 bP0L+QUu7Tk7Iyxn8pmVWmAArmtENZgHBVQbqc8RRQgj1RBIEyvGiiv59yDN/sjJkL3aO
	 oQSXvsakzLVQsb4PEyTYNrusbbsNXh2lf+Bw4lJlxF5ThioFe7DwA8bdI9nvW5+u+LHgT
	 cVa+NUODVzrcey5rFy7RL1GSt3YbKMjrJGWn9vyzTGiiJX5wJEGDVpyvhoLCquobfrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jHO3VJWhKAapgRg0l41a+yyEjdpM9sXmGwJKx/SDf9M=;
	b=rwJf73PhjDS/w4X6Z+abwPUjjdXuSw2Q0tNqMFUv+muJRiTqLnClaoz5dtzWxPpxJXk9
	 PbLT/YIrF71yCiiCQEdovc6fYvr7RcDGDq0iA2q5vON3/HIeNsevhXopAXG01AOx5HzAB
	 HvA87vBhiktqT79THUuUILPo9P9yWsj2AMKNLJkS6sxO/sOy63d/y+SjsFEDG6Iba4mdo
	 wD2/pTIDIe7H0E4ToUkr90t6WkmTbd7Hx1ffxhEUtI4a8Etaasr8cgQvYl272tfR1f7Rl
	 8mycuxRozfEx8mRqzbm1KgHcIVwBMVNqnQavAYhj6N0YH5/eev+IlcUTVYYf3P/t6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rWCIQgS9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A15606A31A;
	Thu, 10 Dec 2026 15:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rWCIQgS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428CC1F0092B;
	Thu, 10 Dec 2026 15:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915207;
	bh=jHO3VJWhKAapgRg0l41a+yyEjdpM9sXmGwJKx/SDf9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rWCIQgS97tqiTqyPQiBGoJYP/JXrIYR3HwpOZizJNJgqneg9Cyb2FW5i0BAIYDomw
	 yhr9kPdlHwRQPGRXNnWFNies5g3DVG9bZipBFaz/+t+0lV2pB3/tWR7VIT0CZpu+Zq
	 mOTrJLOYQeB3Z8q/Nkze1rH7o8LXy2hqWW8hqdvs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	Lorenzo Colitti <lorenzo@google.com>,
	Sewook Seo <sewookseo@google.com>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.12 541/592] xfrm: check inner family via skb_dst for small_ipv6 DF clearing
Date: Thu, 10 Dec 2026 14:40:12 +0100
Message-ID: <20261210134045.911126831@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sewook Seo <sewookseo@google.com>

commit fdec80191ba24cfa4f6f374156efa2dab3828bc1 upstream.

Commit 6821ad877034 ("xfrm: do not set IPv4 DF flag when encapsulating
IPv6 frames <= 1280 bytes.") intended to clear the outer IPv4 DF bit in
xfrm4_tunnel_encap_add() when encapsulating inner IPv6 frames of at most
IPV6_MIN_MTU (1280) bytes, by checking skb->protocol == htons(ETH_P_IPV6).

However, its caller xfrm4_prepare_output() overwrites skb->protocol with
htons(ETH_P_IP) before invoking xfrm4_tunnel_encap_add(), since
commit 0c620e97b349 ("xfrm: remove output indirection from xfrm_mode").
As a result, small_ipv6 always evaluates to false, leaving IP_DF set on
outer IPv4 tunnel packets even when encapsulating <= 1280-byte IPv6
frames.

This issue was observed on devices in production use over IPv6-in-IPv4
ESP-in-UDP tunnels where an intermediate IPv4 link has an MTU smaller
than the encapsulated packet size (e.g. < 1362 bytes) and ICMPv4
Fragmentation Needed errors are either filtered or not actionable below
IPV6_MIN_MTU, causing encapsulated <= 1280-byte IPv6 packets to be
dropped instead of fragmented by the outer IPv4 router.

At the time xfrm4_tunnel_encap_add() runs, skb_dst(skb) has not been
popped yet and still represents the inner packet destination entry, as
already used a few lines below to set top_iph->protocol via
xfrm_af2proto(skb_dst(skb)->ops->family), while skb->len still holds the
unencapsulated inner packet length. Check dst->ops->family == AF_INET6
instead of skb->protocol so small_ipv6 works as intended.

Tested on User-Mode Linux (ARCH=um) with a four-namespace IPv6-over-IPv4
XFRM ESP tunnel reproducer across a 1300-byte MTU router link with ICMPv4
Fragmentation Needed filtered (verifying 1280-byte inner IPv6 frames fail
before the fix and pass via outer IPv4 fragmentation with the fix, while
larger frames still preserve outer IP_DF), and verified all tests pass in
tools/testing/selftests/net/xfrm_state.sh.

Fixes: 6821ad877034 ("xfrm: do not set IPv4 DF flag when encapsulating IPv6 frames <= 1280 bytes.")
Cc: stable@vger.kernel.org
Cc: Maciej Żenczykowski <maze@google.com>
Cc: Lorenzo Colitti <lorenzo@google.com>
Assisted-by: LLM
Signed-off-by: Sewook Seo <sewookseo@google.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xfrm/xfrm_output.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -276,11 +276,14 @@ static int xfrm4_beet_encap_add(struct x
  */
 static int xfrm4_tunnel_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 {
-	bool small_ipv6 = (skb->protocol == htons(ETH_P_IPV6)) && (skb->len <= IPV6_MIN_MTU);
 	struct dst_entry *dst = skb_dst(skb);
 	struct iphdr *top_iph;
+	bool small_ipv6;
 	int flags;
 
+	small_ipv6 = (dst->ops->family == AF_INET6) &&
+		     (skb->len <= IPV6_MIN_MTU);
+
 	if (!skb->inner_protocol) {
 		skb_set_inner_network_header(skb, skb_network_offset(skb));
 		skb_set_inner_transport_header(skb, skb_transport_offset(skb));


