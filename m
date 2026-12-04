Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381855;
	b=dpuOdD4HjJQSWgjkDIzyss1dmGEOoHO/oIrfK3NMvH2vSVoFG/Zw+vdlxB8A4xWWxcfq
	 sYWwgXBv7lGBPewZYGQJL+HddMibu3lSLMdqaqLlYbqNy1Bmku//t/02jKcAxd55W07YM
	 Lsxu0vJ/XL/qgX21DsUFa83Gk4kNEXCmJUMJdD+n8cj0Ls+rAQJ0wxaLz0J/XS1eVS8pW
	 /sYRM9YxrP33puRE09AlEi9SPZaoSrLfG9FprvOhqliUFP7DYWCSX/G/+HhtVVA/gWllc
	 uJiE5k8vd4snWn9YGHQpXf98JNKMQs5PvgGO2e+t4oYJ7ZqLIuPcFGT8GMEhx2xxDEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HTGMYkVMFFIKyQHjNB5Jb8ZrMkEhj3s7kKT5pcHZzgQ=;
	b=EjDATTahTWCPr02drN3E7gqPTGLoajbsQXb74OCUd9g1C8iz4NSvKCWUeNdDNCVaiY2U
	 hCM+ENmCZLd+L43UIZkEae1gbBo+NFgVmxTxBDGD8h7Or9HV2UlF3Tw/N7C0llLFENz3C
	 fbmn9xDeQSpEhu+W3eXJj3nLsPWwIrl2GsAvCDVXoQTCBeORdE8crxi+mgSGwEofYgbYd
	 cpMyWeLpuFvybv2BjSxxLbVpq0Em+hMFwOegJ3zCJkY4P+VX1esn9h8OdobE5QqeJZp21
	 wBYp0WCtmyqfT/sUMceki78qp5Bp4Md3mjXgbLdmoTXW2pllQMMrlSzJh7VCCzHFcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fSUzk2Pv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51C4606A322;
	Fri,  4 Dec 2026 10:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fSUzk2Pv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37CB91F000C2;
	Fri,  4 Dec 2026 10:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381855;
	bh=HTGMYkVMFFIKyQHjNB5Jb8ZrMkEhj3s7kKT5pcHZzgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fSUzk2Pvslf1Y7foAXyeuPU4CJ8Y71adZX5G9DaiTNR0lf39rCFO69/nt1ixwC9aw
	 1XLKbt+b6CmwzhPBCG22oZ3vBIa3witifxGHCPCeAiDNPpiy9Oa78ZIDOqIPoGBl76
	 YrDOfMu1P4bp1UAriCGkqGP2lsa/eNTZBnxFMWWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 186/703] net: bcm4908_enet: unmap the buffer of a dropped RX frame
Date: Fri,  4 Dec 2026 19:01:25 +0900
Message-ID: <20261204100632.812893289@linuxfoundation.org>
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
index e9ed88ebd3f9f..219368723a373 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -661,6 +661,8 @@ static int bcm4908_enet_poll_rx(struct napi_struct *napi, int weight)
 
 		if (len < ETH_ZLEN ||
 		    (ctl & (DMA_CTL_STATUS_SOP | DMA_CTL_STATUS_EOP)) != (DMA_CTL_STATUS_SOP | DMA_CTL_STATUS_EOP)) {
+			dma_unmap_single(dev, slot.dma_addr,
+					 ENET_RX_BUF_DMA_SIZE, DMA_FROM_DEVICE);
 			skb_free_frag(slot.buf);
 			enet->netdev->stats.rx_dropped++;
 			break;
-- 
2.53.0



