Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388951;
	b=mRcGonn6r3PYk8yng3pi/p/lvOigqIjPQfXti73AwEBSOZrWg33eQxVZLL0u0eMIl+s4
	 2uZl5TIcwoMJnFvYWo7FpRehyBn3c4TfSGmBui3fo8cqhv6fiU6mSWBzqdCND5kP3+eA8
	 2i+SLv5IRdo72QWbCh2Pjnw/BY8An4+BjzRb4X2wa+6fTRAc5CVwHTcS2VQ5cSYg1VTbK
	 1pjkthQNs1TgJRVt2eoockUqe9rOXqE8mER6DvSesDMo2Qk7IIUfC4mG3c0T8gHT2r4hp
	 GKwrbQIBZ9shMIYtoIRyeqcuVABjJ1Z6FgOOMFQBow3XnpeUQdxa7/XMkv7bkYcS3nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3GOPDzF/cPATMb4NbGvXQY7r+QZmjoFxOkBo5kIkhag=;
	b=my21cI0d3Fcb2KHwUBURyZj7p+j27xDEjKWWT280LOBlCWRsjjxqtw1+XjGQzAaDlAp7
	 Vwax6COK/AGLDasTW+FmLh5iccsrffMlVNGqkfT2yt1TdOY2hw1T3lZoc1LMcOreOZevT
	 eJWJ3JoLldMHOVIDkKp/WBW6tDldrAFVq7Sp8DK4+xMET4w02nqIPi1gbOUAAISVN7diL
	 RKNFpXkKmEODDZFYhQt2vgXUk4jIbiSNTuQqp6MIVQHS2LHJbkI8TrvshnmBDwIBJk1cD
	 dV6mSVIhfi7ddo2A3mNwGh0spPa5WYvhwtEGTkkfMxXQnJHJbscOcx+bhB2JzVSsVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="nkHVc/u1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF013606A32C;
	Fri,  4 Dec 2026 12:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nkHVc/u1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70061F00931;
	Fri,  4 Dec 2026 12:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388951;
	bh=3GOPDzF/cPATMb4NbGvXQY7r+QZmjoFxOkBo5kIkhag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nkHVc/u1sauu5DVqqrIeH1XEIcEJtyqo7fiiwq8yZw+VzhmrAfNRUySa4KQEpvc/a
	 YUuraHbAcDKOOU/JnQ9/FFNz+0pD9iviqPeaFP4LzK4tOZ4t6p4pkixrUR6A1vLEGQ
	 gDg08UX97mbjkpEnKQU4w7ZqVK/6+PWEAFp6trPc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0813/1059] net: bcm4908_enet: unmap the buffer of a dropped RX frame
Date: Fri,  4 Dec 2026 19:05:44 +0900
Message-ID: <20261204100705.089723610@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Kordian Chmielewski <kudzo51@gmail.com>

[ Upstream commit 1b48d619448c8425bd907722784f08e4e8fa4c5b ]

When poll_rx() drops a frame (too short, or not in a single buffer),
it frees the buffer without unmapping it first, so the memory goes
back to the page allocator while still mapped for the device. Unmap it
as the path for good frames does.

Found by reading the code.

Fixes: 4dc7f09b8bec ("net: broadcom: bcm4908_enet: fix RX path possible mem leak")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
Link: https://patch.msgid.link/20261113235847.517308-5-kudzo51@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 4ac9a0c6e0e29..f5824e72f66a0 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -658,6 +658,8 @@ static int bcm4908_enet_poll_rx(struct napi_struct *napi, int weight)
 
 		if (len < ETH_ZLEN ||
 		    (ctl & (DMA_CTL_STATUS_SOP | DMA_CTL_STATUS_EOP)) != (DMA_CTL_STATUS_SOP | DMA_CTL_STATUS_EOP)) {
+			dma_unmap_single(dev, slot.dma_addr,
+					 ENET_RX_BUF_DMA_SIZE, DMA_FROM_DEVICE);
 			skb_free_frag(slot.buf);
 			enet->netdev->stats.rx_dropped++;
 			break;
-- 
2.53.0



