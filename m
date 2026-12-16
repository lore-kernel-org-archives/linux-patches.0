Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436973;
	b=S+Gau5AlKlpq9t0wTEyFG8NYVImqDgDfT2d8vuFXD3sujoBijemY/fyLM8raEjkN9iVl
	 HmFZmD0TxdzkQO3Jw/VgFgEXAmeJfWVL1m/+VEwI605p6LvrZehMpfYbre28SitiXUFt+
	 YS6/By9Rg8C4D/dXofwupW4//ntoIfsYG9ZFtDAdfnG0PXlT+LemRkR2X2GHZdK1c8Itb
	 Dj/rzZZNUcg34MCKWDtTJBWuYQJWmC17Z9amZg3A1kQdPAVeqNtWvvfAAQDHkhh4giv/W
	 xnYl/tgTFM2Et3aPT/qZA14C6/yWzf5d6P2/0NtpJflhIWjh4413OaN3sG/uQtyG9DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eEM5xeU65JmM0NYlrvP6iiz/Bsokh0kHPrrxUHkPHyE=;
	b=rmPqzzKRvHyttmHF/bDXksfVlVugdmEqKfYdIQNHhuCn1dASArL28G6iGbKHmvXUczB7
	 9+4EfFTRk2N7WeUJuRFUjEmUOeNOwCT+2xgC76MTplKnTaIhDpzqxKgeKURlGBD8Q84/2
	 +WhJbN6KeGjo+d/mC96Z8D4KWGP0LOywu+055QQcnwba6XiWDAcjhjPO3MSNXiyOSdkGq
	 iW40H4xedPAtDlONGjMW+uy5bged/sKZ7s3srmSv73p2ELdn9lmsoejU6bHlsigDVTaep
	 qHKTfH8EjnBKIPyHVqhO7dTrN7UMRlc1L/GcuUWW4DLaT4pCUP/wEKLGCIxwiffX6oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2KiQuDle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30136606A693;
	Wed, 16 Dec 2026 16:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2KiQuDle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3706C1F01568;
	Wed, 16 Dec 2026 16:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436972;
	bh=eEM5xeU65JmM0NYlrvP6iiz/Bsokh0kHPrrxUHkPHyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2KiQuDlezM03raQ9ZRj9V1qnAKwLM8NAcZPPcLwk5ujcltGRicXpgurynWT/Hp5/K
	 oJneNsO4PtVzU3Mce2ia2RLQcLU99JdW5Xf7rYb4FUJ5amiwZI30u7KUCgzOjVhQ1V
	 7VQyaN9dN4iBcaLrHO97E7UaEERxFLeOnEbECZOg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 124/986] netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
Date: Wed, 16 Dec 2026 15:39:43 +0100
Message-ID: <20261216145332.573789330@linuxfoundation.org>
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
index f25ff2a12a824..b129cb4b385f4 100644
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



