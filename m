Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380159;
	b=06djDHsnJwsVckl0IR1HDmG9XaY0WwrNzkic2gg/odBeqSjDST3jSmatLpXp9oPpnBWj
	 EJ2xccTcZmSKcczl9lkPHCauJtjhOlTizFK8jF0Px1PcGQqG2tAOp7r89Y60AiYtUzXXe
	 DmdSNZ7i5noR73hpDZXUqoiNVfg9L6dAtzigV9t1YjbGOQrfHOSpA8qO2FvbVJCWkNtqT
	 CgTK47Wfz8qCSW/Ut7MN0HBdq24bbSUQ8hHLfFTuhxWmaSgznJbPww3qXLySg5LnGlU50
	 Bhmnkb7nbPA78rCD44qPxSSMF0vBTORLuPiaFmyVLFCO8oWJrZqYK6QHrvYbzYSEASw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/HcyCpt0devGUEBWNEeOR63rp118FZySc0OomF2t47k=;
	b=zOWVm/9VT0raCmIJWpCM3jyBplkJVs+QRNvZwTSGgCH6o73ve2AojRmJ5fGTVhpqOpnS
	 unwGta/ID7J2+7BcGitk5TC94i69M9ITLBQJtk02EG1j4uzqeFUynM3e01+fEgTlJrdpo
	 vMiWS7qvK80pyAaD/FBZ8xcV2wK+Im0DlzHUklh6puzcXHQeb8Npgo8REzjkPPuzcklBL
	 +MSuvbLWUEv30+/3f+ciyIEJfYsWGkugphuKc1l/GqE6zUZKKxLx9mB/UTdSBTqNT3lpx
	 NgZzofUNlCtjuwD8Ji63UFZHJh5U5zsbw1CQ2y0i7J3yX13Vc2o6ieyxoFFgThhxGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kFChgZaa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8C1606A6B3;
	Fri,  4 Dec 2026 10:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kFChgZaa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE081F00A0E;
	Fri,  4 Dec 2026 10:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380159;
	bh=/HcyCpt0devGUEBWNEeOR63rp118FZySc0OomF2t47k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kFChgZaa5C+GNzxMhKnT2LY3cXODoJI8O1xCMY9MOxGnWwbY12/SF9l2qTfSyKWIx
	 Mn0nxecIOSWnLIrm3kk3OJ1d8GlE299xf33jDovwPpq147RevcbQPbyIOvD8kE8JSl
	 tR3cRNFLM8FLDlnZ0qQ9KKEjXQpw/4QQ5vGJLQbE=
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
Subject: [PATCH 7.3 152/742] dmaengine: rcar-dmac: Fix PM usage counter imbalance
Date: Fri,  4 Dec 2026 19:00:16 +0900
Message-ID: <20261204100639.154362963@linuxfoundation.org>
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
index 44eab2d21d54f..2d2baa36feeae 100644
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



