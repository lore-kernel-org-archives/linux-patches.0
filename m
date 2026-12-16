Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440669;
	b=wExfp2w2Q6GFpgqOcHpWEMmBwiR891FmaCs4786T5Cn9+g1a8XZ9JnLFFaATbra1zF6n
	 tvbdI7M9qpNmo8Ne0MXl3td6DG9k6v3kdVdbhfWA5Xwp7YSLk+KqMPr615gRGECHscGgt
	 WgNb/Ebe/2iLaZ8Ibk6kzwUYUtBE9Kz5Jim3+omstsBMykSyBnSMUX7HiTn0Of5wAQKBy
	 ONXFdDWuw9igT66JvjJjQdpJhsFNhQetvH+AJIvFFlmke9Nu3+sl+/hOcqdLTb1qWMrIm
	 /aicDTK75Ktqfv6IsF6ZV6/Otn66zWn6DVPzRofPEx9WASQZnNCfO6hSBKxD523Iu/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kiZs3WkfiyT3lT+JJgiumZoqXdJQcRQQW5GMJmcaVDM=;
	b=4J2WUSCGURTn5DRzOyW4+VC6R2MHYi07Xl3QlQssX7vB5tgoqyPV8t0te2e8lB72ZpYq
	 xb5EsqycSSNwjRBC9B3TpX9BfmUN5FlaF/lucU2ARYi9I+nSV+2f/PS1cCkYSaOMzcR5Z
	 +lcJRgNdARhJ3gZ0+KCMNpiN73fps1wxW7Tn0yXQ9b3Q0Qbza1QdNj2AVO1LJJMRgy7ln
	 JFBak5WGt0Wi4jt/B/T5QSivtm7JnqDOc0Dn4D7A3ceN4bRjVest43hKVV/v2Hl1b9lz0
	 ArIwLmf+yKewiN8WCgPhh9lbsDuVpUpag+jJ4XP4nm6JScR8IvB3+rAYR9WxQ6pGiTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v7dvkAnk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D93606A321;
	Wed, 16 Dec 2026 17:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v7dvkAnk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6A301F01562;
	Wed, 16 Dec 2026 17:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440669;
	bh=kiZs3WkfiyT3lT+JJgiumZoqXdJQcRQQW5GMJmcaVDM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v7dvkAnkGoIeJ432aLlmmrEAsrGvU6yagcUbZrPpKX3ptpy5xr9Ekqyp3rQxyvK7c
	 QWaorvolRlAWHELtX7PcqRFY2h/YyHEfxnLY8MUtT0YMoniO5rVa9p+3T2pNHQTdKj
	 IIUI5k9iLLBM2xWF5NAPs3EBhvazhwEHhPEpgxvE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 152/747] netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
Date: Wed, 16 Dec 2026 15:43:42 +0100
Message-ID: <20261216145309.776455569@linuxfoundation.org>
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

From: Pablo Neira Ayuso <pablo@netfilter.org>

[ Upstream commit 1901011103a18bdbc053aed43d82ab725e5fab9e ]

find_prev_fhdr() is modeled after ipv6_skip_exthdr(), implement limit
checks here too. This patch is an extension of commit 3744b0964d52
("ipv6: Implement limits on extension header parsing") that says:

"The loops have no iteration counter, relying solely on the packet length
to bound them. For a crafted packet with 8-byte extension headers
filling a 64KB jumbogram, this means a worst case of up to ~8k
iterations with a skb_header_pointer call each."

This bug has been found by code inspection.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index 6f17cabf82e45..cce6262ef21d6 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -405,6 +405,7 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 	int start = netoff + sizeof(struct ipv6hdr);
 	int len = skb->len - start;
 	u8 prevhdr = NEXTHDR_IPV6;
+	int exthdr_cnt = 0;
 
 	while (nexthdr != NEXTHDR_FRAGMENT) {
 		struct ipv6_opt_hdr hdr;
@@ -417,6 +418,9 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 			pr_debug("next header is none\n");
 			return -1;
 		}
+		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			return -1;
+
 		if (len < (int)sizeof(struct ipv6_opt_hdr)) {
 			pr_debug("too short\n");
 			return -1;
-- 
2.53.0



