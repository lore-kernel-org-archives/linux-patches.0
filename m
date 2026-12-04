Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386372;
	b=11RoA40ONrk8NmCCcuj8g9AQjNU54XP4DzcOw08XfExdneKy8M22PwqNC6ZhM/ZBc1Ag
	 80yTHIuQkq5J7ElkDROaZsCjZMiMPwm3oopyRkGm/ZNrIqhKLgp5V3tMSRMztCWti0UGU
	 SI7B8WViWxyJotxxiANmF0voJT6ngMnQvhlfENTbo2ruZmbqgLgP7DsbKWtmrP814Ocei
	 Y9u+7Ivt93nwFdTBEmdgfwK4DgZGc76CtN4sH+XBksOAO/bp4XVuDqLZIGvcsN9Kjdtyo
	 5z15hqTcddwDE1cPW0agrx5py20P8Cg85QG5Fg/Xb/O+qJp9VAehmQTCb6qJgHZzarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9B4+JUIC3F/lhH7wW+Q5wlQ2r6L0rTBCOYk63LS0gCU=;
	b=vYAtQJgMzp843fO3WYUNH0tyRMCNPLpw4gfETYqG4DTSrMcXo/vooX9MBSnY9i8XhKTv
	 Dv+a0awB5Wuf+3HM8UXqgMZmBlk0LQFJ0F+eWFPmGCZDSOYjYgAcPBhrG7sLFVKwhnLnX
	 zPwp26YK6Bm7BklimtYeglo/bAEQ7CalencJgD7d1hVKuTRC4dpsMX4Jo3vecHn4wiXim
	 8iXn7Hije2uIaohH0BEDHqjH+LKRfSs1vH+7BsMWnUMhxNN0VP03/uTWo2ZqBPQvW47ym
	 ThXk2PRytZD2FT5UtmvDnZ0xNgAh1XZsFa2l9MuApnXTtXJGw2eQOGaLT+/fORDo7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="k/QYr6kY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E581C606A330;
	Fri,  4 Dec 2026 12:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k/QYr6kY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EF301F000C2;
	Fri,  4 Dec 2026 12:12:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386371;
	bh=9B4+JUIC3F/lhH7wW+Q5wlQ2r6L0rTBCOYk63LS0gCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k/QYr6kY+g4KQlBWCb540pxvvLp2fhBeOMp4QySIl6pr/ySG90lkQOroeGK7fBvxn
	 qj400lHNE1dWjs5htLkn51GiQoRzLqLmik+r+Urr3/MZ4LuTIGpWgkSJM2GmF0aoLi
	 +BsBDT+QcpLtBP7zXfLZw3iwadVhCHnlvfeqIb58=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0897/1167] net: bcm4908_enet: unmap the buffer of a dropped RX frame
Date: Fri,  4 Dec 2026 19:05:24 +0900
Message-ID: <20261204100725.570645104@linuxfoundation.org>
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
index 831492f55c9c4..b98c2c59863c5 100644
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



