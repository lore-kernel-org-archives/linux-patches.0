Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380136;
	b=lscq3Gj76cS1PyOGXi/EJMjU+ZEFiDf2qaMO+yr2Ivkp5kYE6fOUJOC0NoJO4cZP2kdY
	 QzDrpkPT/IeTAorP5yVjs9zrGAOkldNz3bS5zav91n4PmdZH38V6P+/3oJFhxhQ1FtFCW
	 /qCZSsN2vSv9VZfumUZ0dwJIqHtGBpa7yMraEoooyDPDL0VykOgnIVySm9BfeqdY/uAlJ
	 Of9QOVdRPIfySdzNxzVz1UanA5Z7E4EwrtYugNDIfj24XZPmqzvU3UESHZT4+1C9RTSdO
	 TChZihnmpTGtedZbwO0r3gSIWFEWKnLDOVKgNoFfetYMH+3dlcmatqp4V27k0Y5IgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4OWra5vDnrUWjsMfpxfwUEB3iqSGuaevawKpHKUv2lg=;
	b=1QpYKUC/Mj4pj118tVkARxlV179GZ/CIUzWrgLqwDgzfuPlni8X0c+WK3Km4Y0ET7cOq
	 RYfp1rz6vAIOXIHdSHUdOLoRKWBa9q+6/b4oQjX2Iy+B/9peU8PN0r3DDXyaVUQ3c/m84
	 g5QvCVaLhID9YOPEO5BMDjnHpAiAAO1oHRntxadOQc7anhqoLye6YI37ACjS3TYVr25N8
	 T+FCasij9kuUQexefTNW3k5V9Olhyo+yrXiGC+3vHc9n31IhBj4m3WfD44fmXNuZpPiEO
	 sSVBZzJ1BfcSsPz4PTj7UTaYD/OHAM/f+T4Xd4Mn+TD9rVAZ14jc/zWp7GjtoUdApkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I3ZzfNd+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7117606A322;
	Fri,  4 Dec 2026 10:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I3ZzfNd+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228F01F000C2;
	Fri,  4 Dec 2026 10:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380136;
	bh=4OWra5vDnrUWjsMfpxfwUEB3iqSGuaevawKpHKUv2lg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I3ZzfNd+2hKTeH5a3DWtFG6HvwGgedFt8erYvN71ZB/b1dIBITjiKcuZdxpLBZE6+
	 W/SkK5Benb7ZXNCFQduB6NHojwxySWwQhSAKAXtiEFKuv7BBkqrpWW6vJvbOZbvMj2
	 4QaUDGpVeENL0KixhvnBOSZAjEwhzsDE+u8CtDOg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 143/742] net: bcm4908_enet: unmap RX buffers on stop with their mapped size
Date: Fri,  4 Dec 2026 19:00:07 +0900
Message-ID: <20261204100638.922730902@linuxfoundation.org>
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

[ Upstream commit 1da02595e8d2647a04c2cdd4f668dee0b8ac1ae9 ]

Since the switch to build_skb() the RX buffers are mapped with
ENET_RX_BUF_DMA_SIZE and slot->len is no longer set for them, but
bcm4908_enet_dma_uninit() still unmaps them with slot->len. Use the
size they were mapped with.

Found by reading the code.

Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
Link: https://patch.msgid.link/20261113235847.517308-6-kudzo51@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 03de65d9bbfd6..4065769da9660 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -334,7 +334,8 @@ static void bcm4908_enet_dma_uninit(struct bcm4908_enet *enet)
 		slot = &rx_ring->slots[i];
 		if (!slot->buf)
 			continue;
-		dma_unmap_single(dev, slot->dma_addr, slot->len, DMA_FROM_DEVICE);
+		dma_unmap_single(dev, slot->dma_addr, ENET_RX_BUF_DMA_SIZE,
+				 DMA_FROM_DEVICE);
 		skb_free_frag(slot->buf);
 		slot->buf = NULL;
 	}
-- 
2.53.0



