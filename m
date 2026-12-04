Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380157;
	b=vjUKbXL/IREddQegir74yb7eNNhZVpHK1DeJ0wgP5Hg72Nq4Ycr2k+UKIpc4yak2Tu/T
	 QCOgRENlnMHhK7Zq6ZNgfy/tyorpe7uOl7reaSh7MAlRy9bP4/1MqTtcrZB59n8OxNogM
	 uBZu4NeRXDxRsoA5baK7b716iDBBrsHtalqykZAeAQDxE58AG9ENClS7oiy8kkIFr4IdF
	 BMjlos209YTyhcFRjK502hhp9uyrGSiCbvIuUK5xZpUfwSGuHZTh5AvQWPo+Mk4ovm5Mv
	 WB02CuHx18nfaVHBsZZ0Vxe6ZtAplGp/b5rge1+jXjOGVzyv5aIYdkALUtab3B2JRAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NO3uJmmDkL9I1ikixMGg72Q0Sd2oONR6puIAlOBchOI=;
	b=OZMGcfduQbeC+PboLq+ZaE6i85mQ783t0tWz/YmDDyUXAKaEGbIN3P6pt/18Z37+Rn+1
	 HcI4tYU839FMwahEWRSmUPlO3Pbwt4sAJjHfQjc4JKr5acwg5rHUsdycb0aQvF8UCDQdn
	 if3eikdSbaKUpG6U4VfCVuyltEwUAZTtOQz5Q3UT5tGTnBPBtoemn8UFy+MOSJjVqrbTK
	 Bs1c30VQamv/1bzFnQye0hUJJg2zSfgkDkQhMTBg6QPNwhWlRpxKj0GgtMHGxyoMUAfoW
	 S/Gp/zrBV05N0DKWoe0x9oQsp6eJjLKOYpxNSywXyS+6fhEevFoy7liwMBIKVsp+piQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dBPLxdqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F6B60A260D;
	Fri,  4 Dec 2026 10:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dBPLxdqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CDFE1F00A1E;
	Fri,  4 Dec 2026 10:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380156;
	bh=NO3uJmmDkL9I1ikixMGg72Q0Sd2oONR6puIAlOBchOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBPLxdqHvjVrQ3oJEi/wpe87c9ebckjHV4IXzLU+6M+GaWyHCm231LEHotiVsg+yU
	 i/LToYg6OwBtmsjSjd8az62w0ztt7PnEMxaprlcdrNq5VkOXqcaVhF12nU9MckpNQL
	 gzjIcOuhd3KRJBrori0L3Nyap/WQnshtLKzjISw0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 134/742] xsk: reject TX checksum requests that overflow skb->csum_start
Date: Fri,  4 Dec 2026 18:59:58 +0900
Message-ID: <20261204100638.689049163@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 7d31e06cc0d1e..c4ba5b98bd816 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -1005,7 +1005,8 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 		csum_offset = READ_ONCE(meta->request.csum_offset);
 
 		if (unlikely(csum_start + csum_offset +
-			     sizeof(__sum16) > desc->len))
+			     sizeof(__sum16) > desc->len ||
+			     hr + csum_start >= U16_MAX))
 			return -EINVAL;
 
 		skb->csum_start = hr + csum_start;
-- 
2.53.0



