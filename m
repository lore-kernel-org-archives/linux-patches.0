Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382669;
	b=Cs9KWlS+/GaohD6VZknNxxsGDmGCAaA1fMPear7IyKzXeMRI0J+VXbu1roFgYVm6RSbA
	 kAnJcqfk5YmP0iVn88qCdKPvs6MISjelBIMV7+YPw9iRiEXy7/hl75F9t6CUvd2uaQFAw
	 +O6t5pbwDOzdapvkwq5p5v8K63GMf18FxQ2BccxT/x3oSNs33o+2RHIxlPYyHyfjNwmSE
	 UHMR+aoAvpMjHKVcLoRFRDlPR34u+L1NifFONPP5NHjHeuqwF6T7jlBoNayG2L9fG3MIV
	 QsCF25//4Vdc07C1alKSK2E6EdiBxC2HGbN0z+QlA4GzCi3+p9RIlT01qzhu+2kOJXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKFdf45PgyETo0q97/I8qe0AOJ+vRfGzbo59baa2giw=;
	b=saKluL0eXIigVN3pRxbLZ2kVMhGWZP5O4jIxbaTSUvSnwkIyYra+QD+lm+FXqbTnFcNv
	 /AtOQdKpIkWoUlmI/cSUDF6vz8vjqpjoWOOic02rdzsWwQ+cbSf+eWN9PZm4Kyj2tY+CY
	 MbcMmnw0dDSQZiYOPbHYlrG2w4GIGJLWen5Am1+ww+CrZAMwNjp7NSG089iJvqX4M6DpM
	 ZJMZctiDL8BHnxG9lf7PXSSSwfmEwv4IT732OMkECbvJkzL50D6sl/VARSlMWWLLUzrcp
	 YayjsS4nZpKZpqux9fVALSdP24DRrkMmSMb6n9Eh8t7k4jD+AhUTYdd6787nQL1lfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDw3rufM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E47C606A322;
	Fri,  4 Dec 2026 11:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDw3rufM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF701F00897;
	Fri,  4 Dec 2026 11:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382668;
	bh=zKFdf45PgyETo0q97/I8qe0AOJ+vRfGzbo59baa2giw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lDw3rufM5B6nMyUPHKq7QSc2KyTnTdPVNZ2y3E2aqM4wU4vGboqv9Ssf3+jwwYZ7Z
	 fZZ0eiQbKa/4N2m1l3ls22wDptCXyvXSAu53Hw3+HLp1ZFI6OKP1d5aS2gv+d8JHbf
	 pz4+do+fhwDFK/0Gg/O5ajfvQe1u1UkGxOp56c8U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Chris J Arges <carges@cloudflare.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 554/703] net: prevent receive header offset overflow during decapsulation
Date: Fri,  4 Dec 2026 19:07:33 +0900
Message-ID: <20261204100642.517858401@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Chris J Arges <carges@cloudflare.com>

commit b10c986f1769287270de248548476f6dc2275d59 upstream.

Repeated decapsulation can leave skb->data far from skb->head while
the remaining packet data is still valid. Since the skb header positions
are 16-bit offsets, a later header update can truncate and make header
access use unrelated bytes and eventually crash.

Limit receive headroom to 32 KiB. This is well beyond the headroom of
normal packets while allowing the networking stack to pull enough
headers in a single pass without overflowing 16-bit header offsets.

Tunnel decapsulation re-enters __netif_receive_skb_core(), so its check
protects nested IPIP and GRE. FOU and GUE bypass receive core, so check
their IPv4 and IPv6 resubmission paths too. Together, these checks
prevent 16-bit header-offset truncation in cases of repeated
decapsulation.

Report these rejections with the SKB_RX_HEADROOM drop reason.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@kernel.org
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Chris J Arges <carges@cloudflare.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261118-prevent_rx_header_offset_overflow-v1-1-92a5be55f994@cloudflare.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/skbuff.h        |    1 +
 include/net/dropreason-core.h |    6 ++++++
 net/core/dev.c                |    4 ++++
 net/ipv4/ip_input.c           |    6 ++++++
 net/ipv6/ip6_input.c          |    4 ++++
 5 files changed, 21 insertions(+)

--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -268,6 +268,7 @@
 	SKB_WITH_OVERHEAD((PAGE_SIZE << (ORDER)) - (X))
 #define SKB_MAX_HEAD(X)		(SKB_MAX_ORDER((X), 0))
 #define SKB_MAX_ALLOC		(SKB_MAX_ORDER(0, 2))
+#define SKB_MAX_RX_HEADROOM	(U16_MAX / 2)
 
 /* return minimum truesize of one skb containing X bytes of data */
 #define SKB_TRUESIZE(X) ((X) +						\
--- a/include/net/dropreason-core.h
+++ b/include/net/dropreason-core.h
@@ -132,6 +132,7 @@
 	FN(PSP_INPUT)			\
 	FN(PSP_OUTPUT)			\
 	FN(RECURSION_LIMIT)		\
+	FN(SKB_RX_HEADROOM)		\
 	FNe(MAX)
 
 /**
@@ -629,6 +630,11 @@ enum skb_drop_reason {
 	/** @SKB_DROP_REASON_RECURSION_LIMIT: Dead loop on virtual device. */
 	SKB_DROP_REASON_RECURSION_LIMIT,
 	/**
+	 * @SKB_DROP_REASON_SKB_RX_HEADROOM: accumulated receive headroom
+	 * exceeds the header-offset budget.
+	 */
+	SKB_DROP_REASON_SKB_RX_HEADROOM,
+	/**
 	 * @SKB_DROP_REASON_MAX: the maximum of core drop reasons, which
 	 * shouldn't be used as a real 'reason' - only for tracing code gen
 	 */
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -6005,6 +6005,10 @@ static int __netif_receive_skb_core(stru
 	trace_netif_receive_skb(skb);
 
 	orig_dev = skb->dev;
+	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
+		drop_reason = SKB_DROP_REASON_SKB_RX_HEADROOM;
+		goto drop;
+	}
 
 	skb_reset_network_header(skb);
 #if !defined(CONFIG_DEBUG_NET)
--- a/net/ipv4/ip_input.c
+++ b/net/ipv4/ip_input.c
@@ -205,6 +205,12 @@ resubmit:
 		ret = INDIRECT_CALL_2(ipprot->handler, tcp_v4_rcv, udp_rcv,
 				      skb);
 		if (ret < 0) {
+			if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
+				__IP_INC_STATS(net, IPSTATS_MIB_INDISCARDS);
+				kfree_skb_reason(skb,
+						 SKB_DROP_REASON_SKB_RX_HEADROOM);
+				return;
+			}
 			protocol = -ret;
 			goto resubmit;
 		}
--- a/net/ipv6/ip6_input.c
+++ b/net/ipv6/ip6_input.c
@@ -439,6 +439,10 @@ resubmit_final:
 		ret = INDIRECT_CALL_2(ipprot->handler, tcp_v6_rcv, udpv6_rcv,
 				      skb);
 		if (ret > 0) {
+			if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
+				SKB_DR_SET(reason, SKB_RX_HEADROOM);
+				goto discard;
+			}
 			if (ipprot->flags & INET6_PROTO_FINAL) {
 				/* Not an extension header, most likely UDP
 				 * encapsulation. Use return value as nexthdr


