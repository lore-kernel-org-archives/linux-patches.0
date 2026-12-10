Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914391;
	b=fSlW/n7axODjKUrQ8j64GQjf9a564W0SV20b/QS8bs6aW/I8Jwg3wPusw4XIBq8BlbVA
	 ZcuF8eubBGkHWZ5SxpsruB2RucQgtfOn+Xh0fS0eWIQzCf3vgNT9PXpynv/ercKkxvSGS
	 Clw4VzvV2aAZ+7sTxDNZ989YgxxIwQF2lLify+LEojCiZ3AA5Wz5tcry/G4RC9IOe53S9
	 NOogioJ3w3m1/sUmIt78jOHhaK7pVZ3qKaEjTcnDGd8vJjmQ70tvheqrxd92vM1DRG1QX
	 bUHO75vhtJqFGN+dYWGKiRmJ3J/wm+YvTXEzGIx6iaq2tGnIEg3hLQVOfvWHZFZpmPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fN5rzxb3RbP6Ma+PifiafVWdiFCl1i561+ACyiRjajA=;
	b=mxHahHuW4f9R6zCZT3GVLQ0Q6J5byuvzQoUkzXh1gQ0Io3l2j/mjWiRmqguv6GMHugyr
	 Nv/aA22Sir2kixP7kZsxnJLPfV4TPLBynMcJ8cbZI/kaJ+MiZwfg1eDoYEv4ZojmLMW1N
	 1gReHbIPK9KVGCy5dFGgIVah/CKgW8Ak/HiriVkqV7Ht6gNFQwe291PYxtGZj8G3rtJGl
	 ewSt4L1iZK/HmCaFbfG/GUOa88YfCxEkiK668BIAHjNLPlBwgI/GFDWact7oEl2RxB4fC
	 kVpnt6x+n5Zy+JxSLJJtfQRyaZ7BimwhxDT3w0sdwJH98M/p0tDoxv2u4Rk6w4WGILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PrDJP4y0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157C3606A31D;
	Thu, 10 Dec 2026 14:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PrDJP4y0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25DA61F00936;
	Thu, 10 Dec 2026 14:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914390;
	bh=fN5rzxb3RbP6Ma+PifiafVWdiFCl1i561+ACyiRjajA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PrDJP4y05rjAutD7BsDMT5w7e4XoRMaPlaib5nJ9I8rpIv6MIebgda7kHOSoe+W95
	 0U0uNmvYfJ65w1i6BLnKJEvRo2Yt06/lUi7pL7HU9AVoC3FZWEK2M6TBnG+PdPeDj0
	 +S3ZbKNp5PXgL7Wb7crEiMb1aenDqeYhEYrhFX9c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 224/592] net: lan966x: return an error for XDP frames that are not queued
Date: Thu, 10 Dec 2026 14:34:55 +0100
Message-ID: <20261210134038.153056076@linuxfoundation.org>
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

From: Daniel Machon <daniel.machon@microchip.com>

[ Upstream commit 0651cae60e847cb947311167cf1325bb8ab64d31 ]

lan966x_xdp_xmit() counts a frame as transmitted when
lan966x_fdma_xmit_xdpf() returns 0, and its caller only returns the
frames that were not counted.

Before this patch, lan966x_fdma_xmit_xdpf() returns NETDEV_TX_OK, which
is 0, when an xdp_frame has less headroom than the IFH or when its DMA
mapping fails, without queueing the frame. The frame is then counted as
transmitted and never freed. An xdp_frame can have less headroom than
the IFH when an XDP program grows the head of a frame with
bpf_xdp_adjust_head() before redirecting it to a lan966x port.

Return -EINVAL and -ENOMEM in these cases, so that lan966x_xdp_xmit()
stops and the frames that were not queued are returned to the caller.

Found by an AI code review agent. Reproduced on a lan9668 board with an
XDP program that grows the head of each frame and redirects it to
another lan966x port. With the fix the frames are returned to the
caller.

Fixes: a825b611c7c1 ("net: lan966x: Add support for XDP_REDIRECT")
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261123-lan966x-xdp-xmit-errors-v1-1-f25b6661167d@microchip.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c b/drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c
index bc81948f492c2..693d1f36fa599 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c
@@ -637,7 +637,7 @@ int lan966x_fdma_xmit_xdpf(struct lan966x_port *port, void *ptr, u32 len)
 		xdpf = ptr;
 
 		if (xdpf->headroom < IFH_LEN_BYTES) {
-			ret = NETDEV_TX_OK;
+			ret = -EINVAL;
 			goto out;
 		}
 
@@ -651,7 +651,7 @@ int lan966x_fdma_xmit_xdpf(struct lan966x_port *port, void *ptr, u32 len)
 					  xdpf->len + IFH_LEN_BYTES,
 					  DMA_TO_DEVICE);
 		if (dma_mapping_error(lan966x->dma_dev, dma_addr)) {
-			ret = NETDEV_TX_OK;
+			ret = -ENOMEM;
 			goto out;
 		}
 
-- 
2.53.0



