Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913527;
	b=AeoKVZ6ct3jlOxJFUNDqv/rxoq2Z5Z6KaZXTBFoKJIssIIt3yucgDPOWWgcHVY8VEtiD
	 3USPKK+Eo0R46AZ6rH/ajpl8wuWcYcFjUw1uBSp97pRCA+Yl4kd1p+J92ZNldnXApGSKr
	 gEfLJfN2KwF5GoilPOImDGAp/Hd8Ow15s13kknCdSpDUWH9Vsf6psJ4bAKFUzxbb5mJlm
	 pTDJkP4Cqu5j4CpfbzC8hC9j9DW2b/GyEWu96BGiAPr5RhFZ5QdLNhcgu4hv7WlUvxuhc
	 liQmtJQhFn8TFuODB5pUxhccZ+cKCiYQFa+aqujOVBTo4Pefla9CThwuqU09R06mPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zfaaEp2gv04wZCIkY29BdKSbh5WkZYa78PNdwmhfl/o=;
	b=OyTn5L/xgfUt+a+7qhB0O/RXSftbjnF3Xgku+J+0VxdmaquVFAnrew7NvHiZqwrxWp93
	 KiHINMRqFtbkWiJWMnioNYYVExupsK3PLqXuuOfOMRXwdi2dBz/yGJa2U6CgR29E+X9me
	 z8PuCZp+mQz00Ftf8OW3gvF2f5MFTXSJUTA38aDFYQGf7/12PbLJNlODzpWXLO39yLHvN
	 caG4pf81rrZ8ADnzCmPbHd1/tavTHj/Xnp60RYzmldX4ONZenPPnLJW4EDoFGpRVDh+NA
	 4cH77H/fUm/wtPXWcIpa0a0ZrBot26a/83O6MHBgQ3LjSCUtkSlsCflzl8acTfJopbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="k/T2HvD0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D14C606A31A;
	Thu, 10 Dec 2026 14:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k/T2HvD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22E01F00A10;
	Thu, 10 Dec 2026 14:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913527;
	bh=zfaaEp2gv04wZCIkY29BdKSbh5WkZYa78PNdwmhfl/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k/T2HvD0Eb39MNK8QgQOpDl8glR+NqMWpvwHiwRzO3I5MyE6isVctTbuv4atx6Gda
	 c/SGxqb+oazKYKd7MhhOxSVHd/01Kj6a/C+pTGVWzfBLvy3vWghrmpZ0ELerOCJq+7
	 kCdWC1USDd7pKOZHglbV7dn0tjmSqbYgtIrN4eBg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.18 530/588] xfrm: fix IPv6 first-fragment protocol decode
Date: Thu, 10 Dec 2026 14:40:02 +0100
Message-ID: <20261210134045.381136562@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

commit a1fcc50e87dc2d42f8b11059f875ed99d1ee250b upstream.

Commit 7a0207094f1b ("xfrm: policy: replace session decode with flow
dissector") replaced XFRM session decoding with the flow dissector.
While the old IPv6 decoder kept walking past an IPv6 Fragment
extension header, the flow dissector stops unless the caller sets
FLOW_DISSECTOR_F_PARSE_1ST_FRAG. For an atomic fragment followed by
extension headers, inbound policy lookup can therefore see the header
after Fragment instead of the actual upper-layer protocol and miss
protocol selectors.

Make the dissector continue through first IPv6 fragments. Keep the port,
ICMPv6 and GRE selector fields zero for all fragments, as the old decoder
did. This also keeps the result the same when a BPF flow dissector fills
ports for a first fragment.

Fixes: 7a0207094f1b ("xfrm: policy: replace session decode with flow dissector")
Cc: stable@vger.kernel.org
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xfrm/xfrm_policy.c |   35 ++++++++++++++++++++++-------------
 1 file changed, 22 insertions(+), 13 deletions(-)

--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -3487,23 +3487,29 @@ decode_session6(const struct xfrm_flow_k
 	if (reverse) {
 		fl6->saddr = flkeys->addrs.ipv6.dst;
 		fl6->daddr = flkeys->addrs.ipv6.src;
-		fl6->fl6_sport = flkeys->ports.dst;
-		fl6->fl6_dport = flkeys->ports.src;
 	} else {
 		fl6->saddr = flkeys->addrs.ipv6.src;
 		fl6->daddr = flkeys->addrs.ipv6.dst;
-		fl6->fl6_sport = flkeys->ports.src;
-		fl6->fl6_dport = flkeys->ports.dst;
 	}
 
-	switch (flkeys->basic.ip_proto) {
-	case IPPROTO_GRE:
-		fl6->fl6_gre_key = flkeys->gre.keyid;
-		break;
-	case IPPROTO_ICMPV6:
-		fl6->fl6_icmp_type = flkeys->icmp.type;
-		fl6->fl6_icmp_code = flkeys->icmp.code;
-		break;
+	if (!(flkeys->control.flags & FLOW_DIS_IS_FRAGMENT)) {
+		if (reverse) {
+			fl6->fl6_sport = flkeys->ports.dst;
+			fl6->fl6_dport = flkeys->ports.src;
+		} else {
+			fl6->fl6_sport = flkeys->ports.src;
+			fl6->fl6_dport = flkeys->ports.dst;
+		}
+
+		switch (flkeys->basic.ip_proto) {
+		case IPPROTO_GRE:
+			fl6->fl6_gre_key = flkeys->gre.keyid;
+			break;
+		case IPPROTO_ICMPV6:
+			fl6->fl6_icmp_type = flkeys->icmp.type;
+			fl6->fl6_icmp_code = flkeys->icmp.code;
+			break;
+		}
 	}
 
 	fl6->flowi6_proto = flkeys->basic.ip_proto;
@@ -3514,10 +3520,13 @@ int __xfrm_decode_session(struct net *ne
 			  unsigned int family, int reverse)
 {
 	struct xfrm_flow_keys flkeys;
+	unsigned int flags = FLOW_DISSECTOR_F_STOP_AT_ENCAP;
 
 	memset(&flkeys, 0, sizeof(flkeys));
+	if (family == AF_INET6)
+		flags |= FLOW_DISSECTOR_F_PARSE_1ST_FRAG;
 	__skb_flow_dissect(net, skb, &xfrm_session_dissector, &flkeys,
-			   NULL, 0, 0, 0, FLOW_DISSECTOR_F_STOP_AT_ENCAP);
+			   NULL, 0, 0, 0, flags);
 
 	switch (family) {
 	case AF_INET:


