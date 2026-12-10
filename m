Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910773;
	b=mao/nP6kb4rdwq7OODVJla5QR7SWD5rKzDRsVxQ8xeLwBm88jaXUdVVPf0hOFzBpwQGk
	 sMTV0o/GfOtgxPeHVZlDaA31AHNIOAFCskNjjhFglge+9voJwdni5a29EGAwIhsnx1n4N
	 POGYStdf3JXMi7CpOtapZ3NCskzR3doQpp3GhAG9FdJtmg1e6oSNlU6bBI64eMJYAG0fF
	 gCaZoe9529Jo4k0eeqB3jtj5Uo2rZznjKmJuqtMS0HKNeqJ31LiIOL3Igaarsm08SlJFc
	 fXUhMgVsDMljd+lJk/MkGW1A17R2ZYqQg9H/eY1bEESVRjJrniUEolA/c6sQY6wM08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q7GIbh2UfnXb5jK+Yn2G3mzXXkx21uiovjQ1ruo/teQ=;
	b=PZ/ybugQrx5mw81cNvUdej21R0Q1arKNd8rDzwXWm1XVQSLnk8Qf1J2vhgCEtB9wK7zg
	 /i1wVYtPFCokwS1QaxvZPan/EwZMdQy/FpJj595qsjfUdVCggdUvFYv/H1TGPiR3H7PTp
	 lXLGN2ic3ydkZXQdiirboL52LTrdbvzn/lz9GAQIjU0hLnshewFrarPuetF+BkEvEXAgZ
	 EWJ1YdZcH73TTE3fvKXpjYZpWPvP6N64Y9zKd6nW68FeCjho7/TVc2kfG8HGQD3P6PWU2
	 TufHeyb/QMQ/ng4N4ysZ6Yh/tQzzsmkbs94qFHGHmdd6orUOykeReOy2lHPkLuR3HDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JA+FBuPG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8034A606A31A;
	Thu, 10 Dec 2026 13:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JA+FBuPG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18DC1F00936;
	Thu, 10 Dec 2026 13:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910773;
	bh=Q7GIbh2UfnXb5jK+Yn2G3mzXXkx21uiovjQ1ruo/teQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JA+FBuPGKMjMCG/PL4tonf1jxYdvxfgUTdCpT1PliJFvwlvg5IjCCClAY9lYvnSu0
	 OP+Ay4axhKeTxSLGAIRIukqSYJJgGenMQ9ZSq7tAi2VkYrcYuwwRUOIg9dzRE3v06d
	 CnVibpTWWm7T+FNQB6r8VZ5TjVDm/n6gs3Pih6gQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 231/509] net: lan966x: return an error for XDP frames that are not queued
Date: Thu, 10 Dec 2026 14:36:18 +0100
Message-ID: <20261210134029.494855231@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 5626757a1f251..86814d4da5346 100644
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



