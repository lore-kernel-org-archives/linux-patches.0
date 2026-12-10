Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914099;
	b=uTE0WJjFJNnZiICFv3CYgfYrR5VJajyvvf4n/BHvSYmud5Xon/uE50n5h3eThujedUwE
	 /ccvulbX12ysP4JYMndXxVFdcZplq7OEfo/cD1vST8Wck7zkHMI86KTsOkhnNAzs7AIVK
	 h+OWGFQvNR05M2g+M9hdNxp+bKS9JJKVWy644XbixOPlSD10NplsGwjaoVqH97n2Knqdc
	 toHNZ85eoVlRfwwjryy2XXnmPpwCje7UdZa/yXJRfS8L3N82bSdVDAfxlpcW007OemuVy
	 IcLxWgAuqhvz5rMi6QwsvfGd++k01wwRnTbHhY9m6aE+GsFtIBYfbDmC1sJOj3zHMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zCXNYegyaBDzcLzo+7cJcz4iokCHzUGwwQKNeLy0LKw=;
	b=bVNNCZppc4fNpRmYPEC0ZChxfQJqns/f5jMhvWt4fmiEc39JdPl7zJLpPzmZoEIbnyYX
	 TC7sbx3e/hXKHIQbJgsnEJPpEzJUdo88qQ6QIt47Xt9nion1Z5cqJlntn/PUUwUmwdxcP
	 Sx07qnrHPjKrrgtRF6itB6cqdWW1xWFKKYX8NZF+xePIkfsRIDMoMVacEyEHG20pR0rWO
	 r67WjGRNTliUCAmWAIAHSNvwIivJgs6AGK0IQQNTeXZvTQrtkA0pJY0Vuoaqb3ufwY4s5
	 PJs75ZbW5RiJfziM/ZAxoxc+MiMSHDkuZvCUwYdADW0/9raeUMV1B+2y5Ps4mawSbIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zWomavmJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38985606A31D;
	Thu, 10 Dec 2026 14:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zWomavmJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623CB1F0092B;
	Thu, 10 Dec 2026 14:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914098;
	bh=zCXNYegyaBDzcLzo+7cJcz4iokCHzUGwwQKNeLy0LKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zWomavmJtv0/vn77wu8ZDa1vqP6ifXfbsaZFnVqvb+iQHfaAK/4w438SSCwurP9jN
	 MK9nCQXBUgPed1gk0VhvorzKA4R8cYvJfSJEt40h6x06w/+pgQQlQ95BJI7jauggPH
	 Rl4U4rTmXP5/OxxhvyV94eBHAlQL/eW6YcLEw4xg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 148/592] net: gso: cow head on tcp fraglist fallback to skb_segment
Date: Thu, 10 Dec 2026 14:33:39 +0100
Message-ID: <20261210134036.212894085@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Willem de Bruijn <willemb@google.com>

commit 3f137feaad8e56597493fc7dd2bc70a6248f9a69 upstream.

When tcp4_gso_segment() or tcp6_gso_segment() cannot use
skb_segment_list(), they fall back to tcp_gso_segment(), first resetting
th->check to the pseudo-header sum. This writes to skb->head without
unsharing it. If the skb is cloned, e.g., by a packet socket on a bridge
port, the other holders see the rewritten checksum.

Call skb_cow_head(), like skb_segment_list() and the UDP fallback
already unshare the head with skb_unclone() and __skb_linearize().
skb_header_cloned() is equivalent to skb_cloned() here, as GRO does not
set nohdr on the head of fraglist skbs.

Discovered by an AI code review agent. Reproduced on an unmodified
kernel with bridged veth devices and an AF_PACKET socket, and verified
in virtme-ng.

Fixes: 17bd3bd82f9f ("net: gso: fix tcp fraglist segmentation after pull from frag_list")
Cc: stable@vger.kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261120044733.222627-2-willemdebruijn.kernel@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/tcp_offload.c   |    5 +++++
 net/ipv6/tcpv6_offload.c |    5 +++++
 2 files changed, 10 insertions(+)

--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -106,11 +106,16 @@ static struct sk_buff *tcp4_gso_segment(
 
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST) {
 		struct tcphdr *th = tcp_hdr(skb);
+		int err;
 
 		if ((skb_pagelen(skb) - th->doff * 4 == skb_shinfo(skb)->gso_size) &&
 		    !(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY))
 			return __tcp4_gso_segment_list(skb, features);
 
+		err = skb_cow_head(skb, 0);
+		if (err < 0)
+			return ERR_PTR(err);
+
 		skb->ip_summed = CHECKSUM_NONE;
 	}
 
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -181,11 +181,16 @@ static struct sk_buff *tcp6_gso_segment(
 
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST) {
 		struct tcphdr *th = tcp_hdr(skb);
+		int err;
 
 		if ((skb_pagelen(skb) - th->doff * 4 == skb_shinfo(skb)->gso_size) &&
 		    !(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY))
 			return __tcp6_gso_segment_list(skb, features);
 
+		err = skb_cow_head(skb, 0);
+		if (err < 0)
+			return ERR_PTR(err);
+
 		skb->ip_summed = CHECKSUM_NONE;
 	}
 


