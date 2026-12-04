Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380134;
	b=SeuhDwVA3Otier4iWrK+0J9k/PvBkah1x/Rz2N2PJ2M1TRXTjxqqn/APdfs20/oo+VAa
	 06IljfmDfcf0jNjGHCQEbJIym7t5Ib6Ms3CIsGPWmrtQ/VexAPf6kQayd5i8z8VUUrVa5
	 oZDclroB5a4euuYhastvQm7gxinN0rbZ6ZIpIriNkNsk1k8BI3KHz5VX/iUnSRZkygZVD
	 U6kPrQLZxbHnp97Cs9uZddhyzpOUl+WN5PovX2GeXz2nohmInaw/t/B80+anw97yEbFsc
	 AnrW67XZzRfRn23n/vkJb4bY/WuEffSZBUuo0rpo0VS4fsQAxaJYl3eLJflkZ/202qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uEtV8V7K6N/WEZrFMeDgjsn8TNfl9MG3ipcrwkYYSog=;
	b=KXDnxz1Bk2ns+VYaGFfFodYEUvXffwOcER56AnU/xnfQyKC4mD4892Q/mOLZdeqmUowg
	 GsJubeEuNF3N0L769hcMzV+GnXesbKIeYIBr6uNgfYRQr51kWF+gFtyqvF24cwE1SQYO1
	 NVTa/FtJQMGfKEODeWzFzluDQ12AyT9Z7xWOwY6m2K0YG4Ths6WltX6GLNTHJqSwfDAFn
	 TYAlUncR43hVCmFoiS3jcHhb684CwGH/MajyD9yISzr8W6kcr7qYGXSFVdBszEkBI5e78
	 7GweZyVj+qtpmjKrx6IOdhXOy/fZTcRoZtcnVMhuUoNDD6LDqSMMvFnDCvT8FuAb0VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LeVo7X9a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8D3606A32D;
	Fri,  4 Dec 2026 10:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LeVo7X9a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DB51F000C2;
	Fri,  4 Dec 2026 10:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380134;
	bh=uEtV8V7K6N/WEZrFMeDgjsn8TNfl9MG3ipcrwkYYSog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LeVo7X9acD8BBshB64opkwIrPuow/07/IgBg7JWJyA+v6l1Vc34jbCI8fHOPc/lGa
	 WlAKu4DjR7vybYbAHqHkMnbLwVqy1HzV0BEGTy6kj5YKtEWwqMr6vp+ANtc8PYbEO0
	 U6BRQbaOcmJb76bktU964mJgdkXLCf+t9HbEO6V8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 142/742] net: bcm4908_enet: unmap the buffer of a dropped RX frame
Date: Fri,  4 Dec 2026 19:00:06 +0900
Message-ID: <20261204100638.897128260@linuxfoundation.org>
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
index bb42b6ecde16a..03de65d9bbfd6 100644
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



