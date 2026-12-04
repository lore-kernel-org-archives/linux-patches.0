Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386767;
	b=SVsKQgL0GLOp+6dP3nmiYH/MdmMRgULoNuG0TKePbQTIOiolJnIqhkz37qq2OznxeRFm
	 LYE8ftQifqwGavcOuqkszwPTiQ8v/FdhEhsDtUx8GL68u39Xy+XxiNsvIMKeDv7JHDwTy
	 nZpdFQzyxjP2aa7hdw+vnmueu5eaF+k83FmWXmw+SHUpqBwxPI4DPCTODxHfeR5AwAq1V
	 DRHF7FNResZiSSePIA59Zln4lAtsKz/ADs5wqFre9iygYoRAAO6uAGsYU2apCZ52HWlMO
	 Ksr4/Kn2jy+REVro4sxUF4CNost3aR6/CzfuAxhjJ6XVAPjvvd+3eqxcASFgbJw4yfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5wgXvJgy1534qnlsRKfUCkq6Qm78i7Ca7Fm/rRd6Vjc=;
	b=NyYRt10tgtXTydvQ0AyicrWFDazgE3ckn5pg4tEgRtRFDx9YbApVcMW5v0SqWg3cEzEs
	 KRTTbRyDlTImCkAZoRliVD+8ddNzxlwOnP0Ob5/+1KWuQwVFkUNcXI0ZOGtmm27ECTNTh
	 mG2sQEp0HFVZ9Z8daZy6Gcy+vs2QCgJesWW0p0CLtQvpV9xbXmLOR13jBU7sbHpT/4YgN
	 dxzoAi30Rug8uhkrAY/btBMHmfLQ3WMmeNANnr8W3MSoO7UyOKuaw/SFk/9/SZx4FlWWa
	 a8N5UqR4HwcWsabeWAYQFkkOR3fjrxU0gX9fBgc8Keuazsid7DnNFqh5QOzscL9UIBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EL+Dqv+A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC7D606A322;
	Fri,  4 Dec 2026 12:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EL+Dqv+A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7AB41F000C2;
	Fri,  4 Dec 2026 12:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386767;
	bh=5wgXvJgy1534qnlsRKfUCkq6Qm78i7Ca7Fm/rRd6Vjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EL+Dqv+Aql/V/a2fGqIEgQBQ/3fHCMHFY+Fy9MwRGrPoE/mLBb2ezGje/ZO2tjsO4
	 t6ULIvz+PAJyV0M2zuhjZqsfKHyMfO6t2aFpyPuwlmuf7mD1siCh2pb+wYG4RPq7OH
	 c/3988N8nzC9Cn6U99h6sbjZyXUB2CKWySEE5fnA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anthony Pighin <anthony.pighin@nokia.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 1104/1167] net: gianfar: clear the pending Rx skb when freeing the Rx ring
Date: Fri,  4 Dec 2026 19:08:51 +0900
Message-ID: <20261204100730.946515234@linuxfoundation.org>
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

From: Anthony Pighin <anthony.pighin@nokia.com>

commit c35761f43c582460b45429f51be5c2a0f07ed9af upstream.

gfar_clean_rx_ring() keeps a frame that spans several Rx buffers in
rx_queue->skb between NAPI polls. When the interface is stopped (close,
MTU change, reset), free_skb_rx_queue() frees that skb but leaves the
pointer set, and nothing clears it when the rings are set up again.

After the restart, gfar_clean_rx_ring() picks up the stale pointer. The
first buffer it sees has RXBD_FIRST set, so the overrun handling frees
the skb a second time. By then the skb has usually been reallocated, so
the second free releases another owner's skb and data while they are
still in use.

Clear rx_queue->skb after freeing it.

Hit during development, as intermittent kernel panics in our automated
regression on an NXP LS1021A board (eTSEC), in an L2 Ethernet traffic
test that shuts and re-enables ports. It was seen on 6.6, 6.12 and
6.18 based kernels, crashing in unrelated places such as
kmem_cache_alloc() called from build_skb() in gfar_poll_rx_sq().
With the fix, the same test ran 90 bounces with no warnings or crashes.

Fixes: 75354148ce69 ("gianfar: Add paged allocation and Rx S/G")
Cc: stable@vger.kernel.org
Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261112143140.1395197-1-anthony.pighin@nokia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/freescale/gianfar.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/net/ethernet/freescale/gianfar.c
+++ b/drivers/net/ethernet/freescale/gianfar.c
@@ -1102,6 +1102,7 @@ static void free_skb_rx_queue(struct gfa
 	struct rxbd8 *rxbdp = rx_queue->rx_bd_base;
 
 	dev_kfree_skb(rx_queue->skb);
+	rx_queue->skb = NULL;
 
 	for (i = 0; i < rx_queue->rx_ring_size; i++) {
 		struct	gfar_rx_buff *rxb = &rx_queue->rx_buff[i];


