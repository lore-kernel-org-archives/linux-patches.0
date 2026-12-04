Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383402;
	b=D0wv9AAs6zjq1bDqGRwC42NOSXdBZw09UIl1vfl66e4swfcZWUwbHFdoJKzsEod5zlSi
	 Jy95Npt9EWKJ6g08XK/vefIop9pm82AdEo1pRY5YclGnrcasLZGPq5iN2eUuHu1JDsYti
	 OMvNZJbQIuuqS92Of1Sa03Z3/3Xm7IMpvxthiC3uy1oEVeUp6OaJvhngbmV4k9DgaANJK
	 jSglFCNdMJa2mrEfJSVMYfDgkshnC/n70BE8Xg5MX/fHad25nFi8im4xPxUl3v0BmpDpS
	 XL2O1oBTWBRjivSZMG5ZMOk1EpK37cOE8t1ga9YliQb0ItOTlBrnoVAhxPlTRnHJtsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xhniyU6tRSXTm/zKCyjyHfzPKk5toHM3oCmb/yr+Za8=;
	b=lWrXoiU0KWWYzrb800YqcP+CLJIJ/JOhEDWgSbFGE//6c0qwxYACojdTFp8juNrDsJAE
	 Q8dCiQslta3FuOnNisIGeBysZOSbwGrE9fZCCFw2+eTsvh10Pyn9BR+nRI4+4rNAtX72z
	 hQBFT9pAsiTPAtUh58K9FjsjbX6bjK3dtFwh8Jp79CZtRixTEWWdnBiqQ5Sk5pD1ZvfYU
	 xnntv3bcjjUvm2nWPF1+c3JARU28YFZGn52FZGLKzWQ74I346YZVlmjJ2TKSscv/y/Fvx
	 eUlSzWhxMeROoSLOPw+AdOY4fyHQNylKTlYIzDCwifxBB+YglEjNkJO2SIr58fzSOZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UE9w6KEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3F3606A322;
	Fri,  4 Dec 2026 11:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UE9w6KEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C1D1F000C2;
	Fri,  4 Dec 2026 11:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383402;
	bh=xhniyU6tRSXTm/zKCyjyHfzPKk5toHM3oCmb/yr+Za8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UE9w6KEqi8ycieTFW+mWbKa5XmvfgCc/lx+Qabb1KhsI3ZSeteCrb7EQOswT5IZET
	 KGoDYzVHMq8kE3/Qwwif2V1xGCKDnP/FEvlPzD60FnDXDrYWiB+Imm/0d3BPavJvNT
	 hLVi6ThyYqYZqxCWyhJvGwC/+sbiPasrSboKcWzM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Shurong <zhang_shurong@foxmail.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Frank Li <Frank.Li@nxp.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 211/555] dmaengine: rcar-dmac: Fix PM usage counter imbalance
Date: Fri,  4 Dec 2026 19:04:14 +0900
Message-ID: <20261204100616.767992242@linuxfoundation.org>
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

From: Zhang Shurong <zhang_shurong@foxmail.com>

[ Upstream commit d3c108c095712a3b7eab292ef7ea9a57ff5cd5d7 ]

pm_runtime_get_sync will increment pm usage counter even it failed.
Forgetting to putting operation will result in reference leak here. We
fix it by replacing it with pm_runtime_resume_and_get to keep usage
counter balanced.

Fixes: 87244fe5abdf ("dmaengine: rcar-dmac: Add Renesas R-Car Gen2 DMA Controller (DMAC) driver")
Signed-off-by: Zhang Shurong <zhang_shurong@foxmail.com>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Link: https://patch.msgid.link/20261012123020.11320-6-wsa+renesas@sang-engineering.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma/sh/rcar-dmac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sh/rcar-dmac.c b/drivers/dma/sh/rcar-dmac.c
index 1094a2f821649..5388115e8f52f 100644
--- a/drivers/dma/sh/rcar-dmac.c
+++ b/drivers/dma/sh/rcar-dmac.c
@@ -1068,7 +1068,7 @@ static int rcar_dmac_alloc_chan_resources(struct dma_chan *chan)
 	if (ret < 0)
 		return -ENOMEM;
 
-	return pm_runtime_get_sync(chan->device->dev);
+	return pm_runtime_resume_and_get(chan->device->dev);
 }
 
 static void rcar_dmac_free_chan_resources(struct dma_chan *chan)
-- 
2.53.0



