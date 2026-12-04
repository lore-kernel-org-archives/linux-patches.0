Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389463;
	b=Hw5CjE1ZCgCXfifoW3nDLPFphMN78yw5Keew6inFTiUSJLiAQIJRHCJHXIymCbZkQ7ph
	 vgx/PsXAz2t666nXBNpTJI7i6lz7BhaB5muXDGsrKtg1fo35XWMnv6FY++qyegdcH2m2X
	 4jGvWaUYq8c8fSwrfEd+ao2DSm/gDGw/qavlt3255HggkIibAYIN/e4jeLxUiZghwzHJn
	 1bS/DJUk6CMIyywhBY0SgcHCGmUy3xrZb0e04ILjmb2TITFC1yWTTNVKUPjinzmq8B4rD
	 5IQiEEs+g6RGrsKMl3kfKFJZiFlW0/P1vH0SAJExpFSwK3ygDnffzAWJkfAt/b8KAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4KCXW++CfYwWDXnHopMLCmrFJwrLbvd+FsiHfns0lNw=;
	b=v9rF2v38X7UCejz2x7xBpKLx9+WGwglYp+mk8/KZyQsvEtEHwwntz2U1K0iey8DFf0xu
	 OB9bE5F30ExuNtO/I5zHnyIn/sR72/HZA7AtVP3sQQkT/xkOxo+znTLtsr1Q5d131JoZW
	 GSRa9p8PCgBeHlYoRCiJYgCNjHM3wDFlJR3A5WRjkWKd8XpR+cORkdZ9YPmMsZHGlUjFl
	 A+VBeHYLgxA+NbFPhTcMMdfDlAv6Akuinsc/XlfdTdJRr7sKG+RNjMvU9fEQxutGkHgvS
	 1FtIT0Q3fYjGmDJU3VACgt6Y6WosHbGqZa0uDdLUkDvzaNPcUWgBHwlQWqgUYNHvxVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKPEDkCu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AFC606A330;
	Fri,  4 Dec 2026 13:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKPEDkCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6D31F00A07;
	Fri,  4 Dec 2026 13:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389462;
	bh=4KCXW++CfYwWDXnHopMLCmrFJwrLbvd+FsiHfns0lNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gKPEDkCuvLpZQ6tkiedj/czzHjBf59mxHZZN8QaEsVPdFC3kM6tial0abgFwKx57r
	 niFuxxPLPn25jOM2anL/Rlw6j32F+cftu3aLDp+ia1qrnSQ7gTmZUhGgyirH1iWPaS
	 Qn2o7A+08GrSwSt1QbaJS0gQhohFBwYyeR5cwrmQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anthony Pighin <anthony.pighin@nokia.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 1001/1059] net: gianfar: clear the pending Rx skb when freeing the Rx ring
Date: Fri,  4 Dec 2026 19:08:52 +0900
Message-ID: <20261204100709.917690880@linuxfoundation.org>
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


