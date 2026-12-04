Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381807;
	b=r+hNeFHHHY03A80HubtGzZ72B6XO95ovBETi7Dcm1ZUKHmaoyzk8G2jMOfX6cmDuzaUO
	 5gYI/JCpfhdomMBFmq0IPzyJNH7VbA1FlzqLskVFZCT+Ld1qDqmI3VaznijFmTIjJUWQ5
	 ggj0Yjinfi8RDOUq/rBNsf8hf4om+HIBGYzRYCRiTRGVHzptHexUrzhTqCkfI2IFD4Eqt
	 zwZxKDcH+MXrQy5erTbuuoelA9U/oBkNY3LjQOLtSlGFgM23AW7dKO7VcvIOW4q72p2Re
	 V6AUibH8z3ttWjGD46eRt1M9VOyFTY2Q7u3lDFfWWJMj8RVP1TQjhZ1Z2ti62UFiNpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1XTY3a+UmD2ZDA6vNLPCpkFylo8/5H49kDr652xTuls=;
	b=g8o85fKyotrqNEm+xgEbZHES56Iu3KN+hY5Flt0XmQXDpo9+Z4tLZxF+rZMw5rr/19yK
	 DQhZCmW64NP3Y6liwDfuez+ECuYXYVHPV/8317mGPYz66B54Ulf3Hj2ymVL8RKprqBGEJ
	 UbXdVIl0MfQ38cvbLnnE4+xLbKmD+u5GxaYBAgMvePtangFf03Sl7xipNKew9r8PTHDkC
	 ko2rHbiYR51S+y7un2pQJPVQqzyy9/LFvXPmS0essFkFs/8XTODG5Xcs8+/NwazzH0BD4
	 dqZx8TnkfCc20DEQNGQB8MwnKicbFcbbktXm07HNBZDFhvToxO7z2mX6lcYNRXyEu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WbNwEv3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF376606A681;
	Fri,  4 Dec 2026 10:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WbNwEv3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AC411F000C2;
	Fri,  4 Dec 2026 10:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381807;
	bh=1XTY3a+UmD2ZDA6vNLPCpkFylo8/5H49kDr652xTuls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WbNwEv3cmY8bcGd2ehx0hBVWo7vdRbURYRSTr1hePFalKSMjs73fV6G0Z155JrKfm
	 7iew/EmTkPLayVIQHuYseHrzmsopG70bPfTxXWYPQVlfAwWAPymRnAfA1Ef+P3hD4u
	 JaPlO2osZUO69AiuXRfdqHsALGIyObmhnTctSJfQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 180/703] xsk: reject TX checksum requests that overflow skb->csum_start
Date: Fri,  4 Dec 2026 19:01:19 +0900
Message-ID: <20261204100632.656633037@linuxfoundation.org>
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

From: Tianyi Gao <tianyi@cloudflare.com>

[ Upstream commit 4fdfed6d0990c82ce3c268814ba1b2c6ad0ce49d ]

xsk_skb_metadata() sets the u16 skb->csum_start to hr + csum_start. With
64K pages, csum_start can be close to U16_MAX, so the sum can overflow.
The checksum offset then becomes negative. With XDP_UMEM_TX_SW_CSUM,
skb_checksum_help() triggers a warning. Without it, the device gets a
CHECKSUM_PARTIAL skb with a negative offset.

Reject this with -EINVAL. Use the limit of skb_partial_csum_set(), which
also rejects U16_MAX, the "not set" value of transport_header. That
helper cannot be used here, as the skb built for an IFF_TX_SKB_NO_LINEAR
device has no linear data.

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-203545@kernel.org/
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Link: https://patch.msgid.link/20261116162834.30087-1-tianyi@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 120453647cf4b..081695428431f 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -896,7 +896,8 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 		csum_offset = READ_ONCE(meta->request.csum_offset);
 
 		if (unlikely(csum_start + csum_offset +
-			     sizeof(__sum16) > desc->len))
+			     sizeof(__sum16) > desc->len ||
+			     hr + csum_start >= U16_MAX))
 			return -EINVAL;
 
 		skb->csum_start = hr + csum_start;
-- 
2.53.0



