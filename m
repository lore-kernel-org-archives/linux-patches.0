Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442510;
	b=nYW4rkX+uKzkGRRsIX8Fr4Vh4kIE6axH0EwGrduo+lTMmM+YDzjL/tL2fkvTaXq9pfSR
	 LzQDRB9TTxdi4YBwuwaoOApacvCfHvOt3I1EqDPdVNWWNIg1lmRnRkaucAHBjCBBLV6Lg
	 e8CxiZLJ/13DomnxNjKnmME1ppYt6YeB85P2pTMZeThfsLClC6VHHx6RTv3uxPoCKpO74
	 GjQYjaw79FvsNq/KXyJKZmO4JkKpUiOpRly368iqdio49M9Abk2LXqgvxhWpCwp0UhiKS
	 I9otkvo4L8P5IOWk2GSja4Zf+LuW4jyYxD+cpoIml3naW7M4F83QmvyWdarEl6hLRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MWSqmNUoo3Q8yhqnbsqQbm1BtNYNjTF6FQaa9XKuYoI=;
	b=u89/wAQH4NIXMyTGEjGTQTzzDpt8w5PE4pWVUeYEUpJ0q8aD3gwxHM1hSyRJ42s3bL+7
	 yTfxY5j5yqpwC54/isBkEJXRlTOQMD5i9SaI86liN1xdUaevlXNdDiTLTbjrRMnYrmzAA
	 9vT1fO/YevvKObPaofQhFR3ORUSSDfAAWkBbTzvaa9uar0VZZgWRqO4pzfUkxhtAVZIax
	 i8qfCSDWt84huUCxxL4cM5AiKkYPk4C2TiyYMWDdjFz0RuqZJ+6xuCX6d5QDwlRe+AbB2
	 fKRfo+dJ/Tc6KcWBm+jNleod9kpvhScAjfKkd8FW+DM3MBljmFsFT12GKp9h+Y8G2VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tNkUMjsc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DDF606A31D;
	Wed, 16 Dec 2026 17:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tNkUMjsc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318DF1F00936;
	Wed, 16 Dec 2026 17:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442510;
	bh=MWSqmNUoo3Q8yhqnbsqQbm1BtNYNjTF6FQaa9XKuYoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tNkUMjscFCVL6T2MR9OvVG4UKjrotTXWCzcatDIH8/EY9v4rt0QNEL6HjLTTFSiBh
	 VUPqpJqoWZf5cDRdYbUFaOrFwuJ6ay/x8/j58zz/I0XJGliq/tMVLJBoY2u7CiUroR
	 04MpTLGo1kVmDLLAJ7eLEA9ZVZyhLts4yXjDs7LA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 062/631] xfrm: ipcomp: account full fragment pages in truesize
Date: Wed, 16 Dec 2026 15:43:58 +0100
Message-ID: <20261216145255.702263652@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced the single PAGE_ALIGN(dlen) charge in ipcomp_post_acomp() with a per-fragment PAGE_SIZE charge in ipcomp_decompress(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_ipcomp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index f2e70e918f114..edeaf91a660cf 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -81,7 +81,7 @@ static int ipcomp_decompress(struct xfrm_state *x, struct sk_buff *skb)
 		skb_frag_fill_page_desc(frag, page, 0, len);
 		memcpy(skb_frag_address(frag), scratch, len);
 
-		skb->truesize += len;
+		skb->truesize += PAGE_SIZE;
 		skb->data_len += len;
 		skb->len += len;
 
-- 
2.53.0



