Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383998;
	b=vm8XLPGGjwmRr8FMEX8ryhiGeNBuKSwef/mgcZKyGqnJx6gyyA025Y+n0bFNG19wNHen
	 dnNZMWbRgEXNEJ1pbwIaNh3HZeVL3QGKrlwWDQY4zwKiDNVk5VtsN23K0djPhbwJ3jC0J
	 KSbiM1Vi4EYZiJqk5wfFijPCNLQ9btZ5VYU8SHP+KSGab3x/yv1t58bxAiAUFWYHqTm/u
	 GNa2pCzIPfoQLkQFnIxwjoSXNf7GRfQcLNsloDOIaFaJHgLV1p6vkkk37zcIaoX32XQy6
	 vxKjWUnT8DJU6s8xglMP/OxBG0hlPMrstwNk3X9HqKfzLY6sZgn/sYeuwdDWwJYTQ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HlWXnhH40d5MyHjfatPfROwGLUe599tHsbaz7XYQ19g=;
	b=Ai9+IyYsBSGsgcXJJaNC5+wFly3sWyMtIykRN9nxmqcM0IeACdntbipMN1wcZuVX2fhO
	 FDuoXc3/BouAZyyQijkTtLD2TzjT9O9vwRjG0Zaqkr59hXCJZaVkBEeG/y6pgMrsOM+4J
	 JDO0I8QkMSygmXZwcwYkC8PNu1xE4FOaXH1Wm+0+xEVCmhvxjjWb9jrv9uahEYwTHHErB
	 f7JPsuGc7SZEe97jsZKZWDClH/fskKNIHaMACGtu5fZVdH+wQmYaCsctRazOFHJ2pay7r
	 TpNxQqn+zc6UU6w35q2plvQeO2TZ4a+kY2opEGued1jBFEhW0ETiL1k63mfPRjs5aAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NTlgPQSH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584C5606A32C;
	Fri,  4 Dec 2026 11:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NTlgPQSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBCC81F000C2;
	Fri,  4 Dec 2026 11:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383998;
	bh=HlWXnhH40d5MyHjfatPfROwGLUe599tHsbaz7XYQ19g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NTlgPQSHkDGB11EFe95wCfa1OO41YSFArsAf/x3koUVkFc14s6wAdbVf+S0ggtTsu
	 pxk1xoOlSyuY/f8L5auF8VngUefx1VB7ecQeMYhx6dzF1QaCcg+oyECuJwe4Bq7sU4
	 qP1aA6FkNHuOC0EDhVd20tDgJHtwjACCg1e/c7KA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 451/555] sctp: use skb_set_transport_header_careful() in sctp_v6_err()
Date: Fri,  4 Dec 2026 19:08:14 +0900
Message-ID: <20261204100626.627376669@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

commit 13391f1a8c584e7c1addaea3fd47105d92cc724c upstream.

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

sctp_v6_err() stores @offset, computed by icmpv6_notify() from the
extension headers of the packet embedded in an ICMPv6 error. Should
the value be truncated, sctp_err_lookup() would read the SCTP header
at the wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain, since @offset is relative to
the IPv6 header embedded in the ICMPv6 error. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and ignore the ICMPv6 error if
the offset can not be stored. Do this before changing the network
header, so that nothing has to be restored on failure.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261113124625.4010206-5-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sctp/ipv6.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/net/sctp/ipv6.c
+++ b/net/sctp/ipv6.c
@@ -170,8 +170,11 @@ static int sctp_v6_err(struct sk_buff *s
 	/* Fix up skb to look at the embedded net header. */
 	saveip	 = skb->network_header;
 	savesctp = skb->transport_header;
+	if (unlikely(!skb_set_transport_header_careful(skb, offset))) {
+		__ICMP6_INC_STATS(net, __in6_dev_get(skb->dev), ICMP6_MIB_INERRORS);
+		return -EINVAL;
+	}
 	skb_reset_network_header(skb);
-	skb_set_transport_header(skb, offset);
 	sk = sctp_err_lookup(net, AF_INET6, skb, sctp_hdr(skb), &asoc, &transport);
 	/* Put back, the original pointers. */
 	skb->network_header   = saveip;


