Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915026;
	b=TUoipaAPTRzIZrxB83sja/DBg/zb2aH80nI6E4Y6to+PqerEa3fJY1Tu9HZX0bcjUNcG
	 EKAwBT3KeFHx/Rim9QuqcW4HgpO3yIC3cZNR2wKLaIGtOql16U/S4A3jM0CQP2369uvWT
	 mt/ni7k0Xu1UtlmBexIfq+HsZyeHmRT9XBWOMuseabcG74OFLMARmJySPHYAvP3nVDyLS
	 zzk5b4MSm9DvG0e+wPuE3l7Zgm7o6DUyZOikfjMDJLOm85wjHL3XE3wN7IzjDsz95Kryf
	 nzuoanIoUuem7+FFy4o7qeycBKTPSHFCtOihMFCD6lIbM/TALZ1dzm1O6Dwa9NRHFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3CPNSfTm00ujOLs4qIMQ8wVbdhZXnmxc9jBIh8vUGYY=;
	b=wTPJjN7QRyG1xnXso9eEtGbGZiS6XuPVpMTecMLEeTrzg5G02kj06WuddtqQr6Asx9Wu
	 k5WnRF2ZXGoIERd4GbJ7MoKelG12Sy5muAl/JfF/UlF+paML8OxbpesxWJv/GV7OZx3X8
	 zvGaZKgrn4cyCtYiV4qS5BA5sW5/0inTaEPPF9f4uvdgMr3aEAF3mi12/aIvKbD+zhVaJ
	 5jVb3JHqfncpeocaLBwLsPiWrStLBiRbEQzteOO/PkjGhZFwyr/NRSNzZXYYlNHhQ9mPr
	 ZBHqdqLtSReSLbBgoA3QyO8mqB6UMGYGIjfqswbRxcSytVHlYFZ6a050AFzsRwwX+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vumptguD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF681606A331;
	Thu, 10 Dec 2026 15:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vumptguD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BB1C1F00936;
	Thu, 10 Dec 2026 15:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915026;
	bh=3CPNSfTm00ujOLs4qIMQ8wVbdhZXnmxc9jBIh8vUGYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vumptguDncyPA1XXTtRgYBvQZaJUt+oU8c1dd/ZQ14hRF32BTUiocrRPR5QW8Ttq2
	 F3uyrkyMs4IAIoJz5VbQ1xmUVGg4g6Nnow5jBgsKUqjKu2TMQraVJLy6hT41u+nehN
	 2FArSER1AIPDPQSDZzw9hO0L2aY8poh3LWc2npUg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 429/592] xsk: reject TX checksum requests that overflow skb->csum_start
Date: Thu, 10 Dec 2026 14:38:20 +0100
Message-ID: <20261210134043.141196982@linuxfoundation.org>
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
[ sashal: Adapted the checksum check from xsk_skb_metadata() to the existing inline check in xsk_build_skb(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 07523df68cb44..c8dfa3464019a 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -927,7 +927,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 				csum_offset = READ_ONCE(meta->request.csum_offset);
 
 				if (unlikely(csum_start + csum_offset +
-					     sizeof(__sum16) > len)) {
+					     sizeof(__sum16) > len ||
+					     hr + csum_start >= U16_MAX)) {
 					err = -EINVAL;
 					goto free_err;
 				}
-- 
2.53.0



