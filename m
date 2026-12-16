Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444318;
	b=jY6sXxy/uW0fKS6/2f6FiSeLFOkKxFV5rQMK6zDHTc7SJPezix9kiVRzaMGXajF8gCkN
	 naaZrFu1KxUA+DlHcPjMCGbr7D6BQyCJrY/Mo+geBeyhxD0U3DwrFbPgpW6BRabORdBwP
	 5UewS5kw9SOdMUGKwKBFtdTEZrtscipMWMhtUNisrLW49KU0SD0a7Kpd9IoBKw9NsbOZL
	 v0W/MPCJu/Vog5bsbFkAWHWmbRe63j8ypNAtIast57pOcFrmGbUhB3PKrTw9GX4VRZra0
	 u156LQiuqh5e0koVjEyoL/kxx53x6D5m0V55XOOidVNSWqhaU9RsgpOvxbB8Mq1LnyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YNw5PPM4cMnSG/h4GiUoJoXM2Q8Lnzq7WzrSkwvh7KE=;
	b=jEWLNpJOUqip5a6gZVVFL77tEUKNRWPTmWhNkRHH+rIgYI9y1G1oh0dF06BAqIMKqHlc
	 mTGzOdFB2aRFfRh/V2cmB0Zrnmm2pnP5HwAq7HIMViZTIJnj/RymmhaBBykaM7wRlB+KH
	 y+Uh6xGnWZrCpo5y66OLFfaC6uGVWLV7gMQwGKXo/IDnMSSt4NXN4uL4JaZh9X+8Rg1O4
	 o52DxASDN5lSx08NT7RJEpAI6NEpfozVT443Arssh1h8vd3viuIj9rjRFJxwYZDb7wN65
	 m500d7Ob54M1DKCAGRLG4cgwknqu4S4Q6ItNPFgxh62uTyu4/pgLAROjBPWdDDAa/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eWz6bOBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5221E606A6B5;
	Wed, 16 Dec 2026 18:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eWz6bOBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4EA21F00936;
	Wed, 16 Dec 2026 18:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444318;
	bh=YNw5PPM4cMnSG/h4GiUoJoXM2Q8Lnzq7WzrSkwvh7KE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eWz6bOBH5EEN16DG1IXRF3/yZZoa5Mnx/8r4qTV9JpM9iN8KRo18WhSTb0AJcUheE
	 ogFcX6c7OWkVyf6S3PunMXumMajP0wCZ0RBQ7yHwigSo8+krtsp0PwET/HYTVO5WUA
	 4JT7M227Dh5bw8ZjLPVFsd3MvRbDDkbq/e9ayt0Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 069/540] xfrm: ipcomp: account full fragment pages in truesize
Date: Wed, 16 Dec 2026 15:45:26 +0100
Message-ID: <20261216145248.030720729@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhiling Zou <zhilinz@nebusec.ai>

[ Upstream commit 66a8ea84d849423c832910f3be3cabe1f2dd0d56 ]

ipcomp_post_acomp() allocates order-0 pages for decompressed skb
fragments, but on input charges truesize by the decompressed byte count.
When the output ends partway through a page, the unused tail of its final
page is not accounted to the receiving socket. Repeated IPComp packets
can therefore retain more memory than the socket receive-memory limits
charge.

Round the decompressed length up to page size when charging input skb
truesize, matching the pages attached to the skb. Leave output accounting
unchanged.

Fixes: 7d7e5a60c62e ("ipsec: ipcomp - Decompress into frags if necessary")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Link: https://bugtracker.nebusec.ai/f/13830
Assisted-by: LLM
Signed-off-by: Zhiling Zou <zhilinz@nebusec.ai>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ sashal: Replaced the single PAGE_ALIGN(dlen) charge in ipcomp_post_acomp() with a PAGE_SIZE charge per fragment in ipcomp_decompress(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_ipcomp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index 7471f22a08ad2..2e09674cd0e6f 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -84,7 +84,7 @@ static int ipcomp_decompress(struct xfrm_state *x, struct sk_buff *skb)
 		skb_frag_size_set(frag, len);
 		memcpy(skb_frag_address(frag), scratch, len);
 
-		skb->truesize += len;
+		skb->truesize += PAGE_SIZE;
 		skb->data_len += len;
 		skb->len += len;
 
-- 
2.53.0



