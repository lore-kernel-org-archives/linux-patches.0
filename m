Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383644;
	b=krweOxWnXvfFrmmtE071isGK+jDzkl+ldnuH7vGzL/6V3hctgpMnDjsP9AXpJqa8CYCR
	 iepougZevIK2Twc/WCQDZ9Tek99lrdE3TDx/lFq/Gr3McNaw/biHJz/fbc5juM2rJTLTd
	 s/wzITxCes9g/hRcY9UbuOtIStPmaDnOH3o7wz6KUJomQgEdzKWh1pRLaW2Ta58LLg8Kx
	 H4NCWsyQvAF+sf2DI3EtCD37Cc8vxxOEbDH+HHpD9YIT/vkDlxqXuxs9qpfxMiYjEXP83
	 AIkGDWLCTxtZ2m6FkbXDiY1JfUi/58IQu8ew0Jt6p6K1/bxeKaSNM3wg1TqGr4DHacA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WlaIxkzcHpJAPyxlTIdOn/IkYxfo9Ka17LcV0uVgPrQ=;
	b=MzxMRZy4GPgGo/suAJ03YRJWoj+VCZ0fLe5YuVXWx7pGr/RAYKgQFRZ5Hhzye4rJFS8H
	 Pea1B7TpQcw3KKlSeqBzAdGPrO30CnnjxFd4Bly19X6L2y6CzNhjvueqRUssLgN42kXUX
	 DmKMqjvX+f1IbhaXLBufAAin9hMtl+fzTZuMsUGZREwc1j/ydwgtD3Djs66Z+L7Qo75AL
	 PSifVCW1fbUTkYDAOOcvGI8CQKzkPZlUIhjfYuZurtQN2ZzyKc2WSuWkNYkwrZmzP8wZD
	 In7wlz0HVtagmo42XXhRQIQIsO6QVLNHu3JNJjT9CHwTNbtyqpMP+sU8bsJm/ZVYC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pJoGmk1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B586F606A322;
	Fri,  4 Dec 2026 11:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pJoGmk1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2E1D1F000C2;
	Fri,  4 Dec 2026 11:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383644;
	bh=WlaIxkzcHpJAPyxlTIdOn/IkYxfo9Ka17LcV0uVgPrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pJoGmk1MT8GLRCijq1fvy6Vdsd4SbH4krpjf17I150hAs+dicWWbtioVM6YraxznM
	 NLyIrekT1N+sTkARmE1J4/ckQE0ttjrBiCfKG7rhAXD5IFRTRksneDV/NHBCFXuw9V
	 HxtXYxmV6UW88AYh7fAvkWYAmFn9k0USibeL2urM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 283/555] net: bcmgenet: reset the Rx discard count with the ring
Date: Fri,  4 Dec 2026 19:05:26 +0900
Message-ID: <20261204100619.904369609@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 5413497aba081..c6f53ebd4a570 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2727,6 +2727,8 @@ static int bcmgenet_init_rx_ring(struct bcmgenet_priv *priv,
 	ring->read_ptr = start_ptr;
 	ring->cb_ptr = start_ptr;
 	ring->end_ptr = end_ptr - 1;
+	/* Zeroing RDMA_PROD_INDEX below also clears the discard counter */
+	ring->old_discards = 0;
 
 	ret = bcmgenet_alloc_rx_buffers(priv, ring);
 	if (ret)
-- 
2.53.0



