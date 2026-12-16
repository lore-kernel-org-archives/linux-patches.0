Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443428;
	b=eAGDMiuFltcPuJRrZbN2F2LhQjMqp+pbMHUhAJ5NP9uagEt6fAToK6OpXthwf5HeJxV2
	 oJGUAdU0OERMyh01TUed53nJ47Hqf132Dn/X2UfyS3SSeRhhsgiMEanzzebMDV+8LB9aq
	 SgKdRc1P3eeDXQACWqTuruh7AY0Eo+ngsieQ2VkA5g6uuWPVb5cOIoDp+WNe4Qzh/k1iZ
	 XVI4Waq1oOhudQXX7FmEWExfDrqBvpmke9jqqG757XWsj97heU7I6G7BRiskeVXSn0r3v
	 qYl+5Xa1mfUREu6NtCvZBIYMRYLkmGYARyMTR6BN0XqxHz3+4aNOqxLjPIBOkthMFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VPNBUgqMzCWomJTWCZlUYfxujdGaJzuMnHLy+Hnxfmk=;
	b=xXvllbgvuWHwI+gHtpcsg65iUq5vjWJh9ITNFs1g2z3RMuM4NyCAhgV9wp72xW/jaCh/
	 D/4SHHhkic/B5/cngDb7eKOTDP7Eh9WOHHvDSjiFfi5cmBcI6aLMoI0WvUgg9LykjW4QL
	 1jrKlGB+x7HKj/QDze2FkvNZRQhZBlN/p+eOOewupJqVvnTZ6z5BI0nnzicO9QM9pRh+6
	 SQlQ9mkX5WskZ/a3Frg2sGe1AkFBeJpSdf2x8syGuHy8WT2UJHJTIE/n3VAZNs5LWJxqc
	 Xktop/CFsdXgkK8V22zAJWSRhCsnGDRUcpk7LzCDHH9upqvH6IPZ/iyuEHXI5ZcWZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gBue69l2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41687606A31D;
	Wed, 16 Dec 2026 17:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gBue69l2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9988B1F01562;
	Wed, 16 Dec 2026 17:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443428;
	bh=VPNBUgqMzCWomJTWCZlUYfxujdGaJzuMnHLy+Hnxfmk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gBue69l2z99TYSCa5QJlUDVeB6fagkDTkgRZsrxnc79vo3BWLKIPsz/6g3rSYBh1y
	 tEXLTNO3KDCtC+4Xq6gv5QidEhUO8brCVzOEKNP9t+hdY22Zzyfb/O/lRKD23ZT/4h
	 umR5fIzqq3XI0szDtNzhFy8R7874CeflZ+DkyvYE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 382/631] net: lan966x: return an error for XDP frames that are not queued
Date: Wed, 16 Dec 2026 15:49:18 +0100
Message-ID: <20261216145304.204023968@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
[ sashal: used lan966x->dev instead of lan966x->dma_dev for DMA operations ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c b/drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c
index 3590b99a794ed..9f11c33486684 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c
@@ -741,7 +741,7 @@ int lan966x_fdma_xmit_xdpf(struct lan966x_port *port, void *ptr, u32 len)
 		xdpf = ptr;
 
 		if (xdpf->headroom < IFH_LEN_BYTES) {
-			ret = NETDEV_TX_OK;
+			ret = -EINVAL;
 			goto out;
 		}
 
@@ -755,7 +755,7 @@ int lan966x_fdma_xmit_xdpf(struct lan966x_port *port, void *ptr, u32 len)
 					  xdpf->len + IFH_LEN_BYTES,
 					  DMA_TO_DEVICE);
 		if (dma_mapping_error(lan966x->dev, dma_addr)) {
-			ret = NETDEV_TX_OK;
+			ret = -ENOMEM;
 			goto out;
 		}
 
-- 
2.53.0



