Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388973;
	b=iG9r99fQQmidvzcJx9Qshnzp3W9nzSSF1er2yM5y/OXBZEAyHcbLf6yzmWRTq4Cl/w1U
	 1SRMn/GepBgrra5vOrgf9tDTRnK9OYwkRluod6+6/06/fKpL+4tklhJ+U2m/N+1JFsubt
	 eDZa20t384DiARqfpw/aWVUKfPcDbpDqzKFHOhaX3H2AhpiSm+OcIylN2Hvxrlxlp+t3c
	 YX9G81NaJtsJlnq2Ykzc2iW7ntdf+dEurT3Bsa3t8dIWxpM2ljflULI4yLJv0Jrum66Fe
	 JtvyTA3so5vN5CK8HeZ62M5kxJjzIOMDSBvYAJsGFdaoRNA0GSO5bZwr05vZN393RFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CbaRZAa0rpI2O99L7c8h+mBx+GalFxwRt3IuHHjY15A=;
	b=zaHuqsknCkYJp0xzrNUv5wxOHpBs6K6oPj66oRpnFjOo4JhRIni+HtC6y2S0LG1Kv8fQ
	 lUOUAkprTV3VrSfFIAo9UYED829/Fz/5QnOvuYwrfKbFQXBqvmZ1R+eRhrKa9lknALTbI
	 83Fc5WjJdrvGQmHsB0OwSrfnqOeWUus2TOOFjwlFm41dzCIh2Xwx8YOZ5qh6uPNXnn1uG
	 ojIe115AJ0sATIDDlPjrxYBHeZCzBuSs34ue4dLUltssE8zuutbUaQkFgSxfe6Sw5Ev7/
	 T1Bw/UNkXre52DlAqRATy6AYIlZ9CxivPSMubz6fFxiTHsphAM+ni9h572ek0o8875g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qo3Px0+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B416606A322;
	Fri,  4 Dec 2026 12:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qo3Px0+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462D71F00897;
	Fri,  4 Dec 2026 12:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388972;
	bh=CbaRZAa0rpI2O99L7c8h+mBx+GalFxwRt3IuHHjY15A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qo3Px0+iGmASPnbtibr9yOV8dHIohMz06dfTB/p2nmLuas0z4ph9oKnWLBX3mVCxM
	 gqt2U7WazWJZk5UCjYLdx+D4lFr27UdqsoZOq157y2KkEw7oejtxfLocmKx5qfL6tp
	 JHD0vcsvdgb63XWOY/GgTplv0M7TyeZfcRfpZDZg=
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
Subject: [PATCH 6.1 0819/1059] dmaengine: rcar-dmac: Fix PM usage counter imbalance
Date: Fri,  4 Dec 2026 19:05:50 +0900
Message-ID: <20261204100705.240914874@linuxfoundation.org>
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
index 641d689d17ff1..046920ed514e4 100644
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



