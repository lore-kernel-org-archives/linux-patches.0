Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912142;
	b=A78VhW1Oz6fLZs+0YUsfh31Y0Wie27ueX+KZoSB1+sWjPSbuvKl/hkg8PzZMAPT1xEIt
	 Qge3gd4ELM/aqBP8LODHqFuo8jUNdHriWhrRvN0UJajubiqCc5e1WWWMfEHz0LvNXHpNs
	 PQg+O72HQCP7JgJnNMzox1sR4Fuo5zg6zKc6BrhbDrdBVm3DLQ831Yt7BAKoYjZ+VAHw7
	 zRCsUD0hxThxV/L21GMGEA5kIY2szCJCrCmhUVmqUM5DiRTG+6S3mwur4s2fUweq4xf3C
	 Ouhawd5bzDLDhYEL64Ql8BaYidVoGEjgT2PLjM60dmUslgGpJdLmVELLB19jb5UH6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sIhXsGZKOhWgOWcsxF+1xiSyBNKtlAXL0KQZH3lHUmk=;
	b=M8hRQItasmoz/2SklsW19AbMcIrEjZh4ojfusjvnLEp9QemSvREI0+rNdGwtIri77Sfy
	 PVk+gr/jF1ILb2EBUphJol6U+Q6fiyHHo5XwykfO/rzJ749pjNvRsPBiZlAcAVs5MGHs7
	 cJXD2RjT3JHNcPhQiiJrUtBniPPjQN69ZlUPdv2+n7xHWvaFHlhYHAm+GpHfz6ogH7+rL
	 i4M31R1B/aqynyBPdPDpzHEB6lKTuquY7SaMdNuHYHf1AcjBSxsw3IHnIIRb7BoV19S67
	 jwSvSEe7Ry9pQYHhu60+k5FwtIHTpAZRqKwGybNutcuQHwtOc3fkmWK9nZondggkkQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SnlSNvXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF1E606A31A;
	Thu, 10 Dec 2026 14:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SnlSNvXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6E31F00A18;
	Thu, 10 Dec 2026 14:15:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912142;
	bh=sIhXsGZKOhWgOWcsxF+1xiSyBNKtlAXL0KQZH3lHUmk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SnlSNvXHALNc+1ifhEJ7YFd+x3GSHvudwlQyxju1jTgaflRy1Cr+HLGhCbTPaO7Vi
	 wFgv42OSFyL3ngcakRLO74OTV7AJk1dpoDeR8GUUuLVce7JEQn5+9h94NMs+po14ND
	 iJfkKuV7S2hwa/QaFQcPZV1Sy2vQWM5o4sxuQmzc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 209/588] net: lan966x: return an error for XDP frames that are not queued
Date: Thu, 10 Dec 2026 14:34:41 +0100
Message-ID: <20261210134037.496531942@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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



