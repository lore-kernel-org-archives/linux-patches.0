Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386433;
	b=FAY1bAVZKyKDOfTNN9BlT80BAYJdVtxojdX6NABU2tj3RcJUAkAaRb0zt3DAE9Uyr5+4
	 gbsTiQFKrnW8h6LI8yx4YxYT7ZH91B6I7J1C7jCUswApBH7fT9QLZ8PNDgFzQSJYi4/E/
	 RBqj7gUk3YFgys1KwoSM9snF7Zyqw3x28bs+95udyK5KprZc+1XXQl59xCLp8Xhq+1/9+
	 STgE8Q8H4vRpUsKaCjUFgAMdUQqwK2qaWw5hEi9LIHkRbrQZ0g947vSBMgvSQQWsaNvYK
	 i+gSvRUs2byh6lm1IxSzYWSzrFti42Y59QhtdO3BZwAoreYTJuCGszIhh6bj165kJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1t9SZZURVbqP2oc9kR2Ew6+U0T2sYRDayutEHbn3fL8=;
	b=gKnWOaFuYfeC1huomsEdr1NmaNEfjVvcdm/4dlTNi+4yK9QaIygbxWuvh4W22QAYma2i
	 kB9HAh6xFhTA3CRgQNxCTkgEj1EqWjpLs2MkkGI8P0V5xmNsbL+e6qiGoX8zLcbUTgxsr
	 9n2r6e/XwKwR396M9lj73WEk2OfnWj/N5kAyrDwSKwmBugxxtwwmN0vowOLG3UzDtkEyq
	 q0buJCbbPZrkkRgo3VwfQ2C0pZccnlNsoiXmc7iPGn1vJqCn7aPuAz5w4I2jlZEOgmHsl
	 tdJTj26gWhjmRPQauD3Xe7wcAJ0EF/VWTNpPIxyUHWZS8Xgw/Y/6fHs45utproqbDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnHPHmxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65935606A322;
	Fri,  4 Dec 2026 12:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnHPHmxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5B871F000CE;
	Fri,  4 Dec 2026 12:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386433;
	bh=1t9SZZURVbqP2oc9kR2Ew6+U0T2sYRDayutEHbn3fL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UnHPHmxkLKKr1BozYLJAxsgiZqQrHrdp32vGCNoBEwbzImolHyJw+Rkz5+kbaiGHo
	 RXHwPE3uPXf40gb4qY/c1jY1hcYNzlEfHdgCvR9jSAyEVEIcR207mkXKqCTgMvO+So
	 3fuZ7FYW/N5QPgo6TG0lDwHYOVqLKpqbf70V8FCM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0960/1167] net: bcmgenet: reset the Rx discard count with the ring
Date: Fri,  4 Dec 2026 19:06:27 +0900
Message-ID: <20261204100727.198222913@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

[ Upstream commit e99faa3a16209ea5d0b83cc58b64785efd2d9045 ]

Ring init clears the hardware discard counter but not
ring->old_discards. Discards after an ifdown and ifup or a resume are
then missing from rx_missed. On a CM4, after an ifdown and ifup, 3666
discards showed up as 0 in rx_missed.

Reset old_discards together with the ring.

Fixes: d26ea6cc48da ("net: bcmgenet: collect Rx discarded packet count")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index 43099c7613cc3..9295b3aea6e1d 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2736,6 +2736,8 @@ static int bcmgenet_init_rx_ring(struct bcmgenet_priv *priv,
 	ring->read_ptr = start_ptr;
 	ring->cb_ptr = start_ptr;
 	ring->end_ptr = end_ptr - 1;
+	/* Zeroing RDMA_PROD_INDEX below also clears the discard counter */
+	ring->old_discards = 0;
 
 	ret = bcmgenet_alloc_rx_buffers(priv, ring);
 	if (ret)
-- 
2.53.0



