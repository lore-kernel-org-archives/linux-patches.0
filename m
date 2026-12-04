Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383389;
	b=pzWze/GVmp9FmJoeyBUkdCqbX1aGyQWmv7lhUhgncUjNO8fRK+4EJ/WYHImj0YxD9CJ9
	 aLVHwcy3rxJGe2V0Ej9zY0jchmj4UOQzSfL4h/bYgCKSEn+9nuWB+bCbFzTMTvkjpQkp+
	 66lRPqIXEcgEp8tXGaukYObS0FOlUJ/dWHOdvQ1Y6KA+J+vd4m2ls3b9j7FW4xBY1Url8
	 YfrZxx1fftWSXoFN/jQDyH7KI/VGLWRnaKMnxRX940yEunlyIS4Uo9GtDwbKUFvp2+Hju
	 wgiBQ2iF+nuEAvfM6bc808EgRFNA+b/g20UGuA8UcUSnGEY7dadgiJD1AowIdXw0vBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OLIN6DSHb2dWoLcDFGuHGMIw7JW4M/saD1tANXZuWcw=;
	b=cQVlZ8W2Uyglh2f1Qk+8xomFN4PGPQKmDqyYrsCQOANgIc9E6jex9/W9gY/0/A2vN93m
	 hfmKaZvvV0MwsBGjM+YdPQy1VypZOLxiIeG1PV42lJnt7Dn2kRtXJXGepZ8LmtYgY5nVV
	 uFd0rLtXLC9OJ6SEuErN/Q3yB6dplvSMIwVnJowSBaruu4bO5wzVLMHgG3+taXG7ayu7q
	 jLx1UNSzFRkB1tjz/wgF0RgG2UWQRZbTcMHjwv9tpNUeBSgmWR1U7dGr4iyOIFtEwapG5
	 NAiy+qQfvPDygBTeN6aUwkLgPwjOjYtCrXSyjJpeHprOvXXsWYbQD9Il5byNxwJEERQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g+ZYRHH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BDA606A32D;
	Fri,  4 Dec 2026 11:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g+ZYRHH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE3A1F000C2;
	Fri,  4 Dec 2026 11:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383388;
	bh=OLIN6DSHb2dWoLcDFGuHGMIw7JW4M/saD1tANXZuWcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g+ZYRHH1J3wiCeb+t68obuEyCeVRZF/rT7e4qTQWYyC0E+kLoFj6snTNVSB5zy4IC
	 dXSeHvGG+W2y3yzSe4JAWTYHv2BUsmQlj7WBHG0FeiYUnDlHqyWhOcxylMOVvIjVlL
	 1kqW7AX0l6Iaq38WB2+P8wLsJB7oVD5YwbMEK5Z4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 205/555] net: bcm4908_enet: unmap RX buffers on stop with their mapped size
Date: Fri,  4 Dec 2026 19:04:08 +0900
Message-ID: <20261204100616.229671419@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index d531bb56703e2..a44ab9169d024 100644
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



