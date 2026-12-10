Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916016;
	b=q4CfiOt3lF/G/A/L6NKYpF3TfxvB1SrlonjAvrRjmeDenIrXcNV4/cn8riD9fJigeAOr
	 LW19JBoCuN6lKPDiu4xbNs2Pkd5D3YCI1HjFp9/Zpv+q0U7FVGPHeeNFK7u7/zf0DL4Ea
	 36w5+H8HoxVy/UhOPIGE3BCXqQJP5sCd11LBUJdYa5/Sdl0+YaK9r4adhJ91Kt6UkiW2b
	 1BfExwmcBfPdZxxH//zBwhZkvYnc7s+F8+rVu/YpKoN9t7wkiKleEFv6szz9/z8HxZkoX
	 cZ3+vi5g/9t1dgo6AY9tUFe+aAzDOKiBW7eKS+pH0odEjSCqD1oXGYYE4G1DqZ6gIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qB1Z1ZOyS9FYX7uSnQJITJttVe+VxIzAqHE944W7BlI=;
	b=N8xT5Xj3QEogMs4AjYxd2+Y4Bv2jWD56CtmSg9jKMYVtq8LpMfFRAgQzg1nGGQhsyxlo
	 aib944qa6kIA7mtH4IKiR02y4RQ8fGurD7iEgzCqEs+GRxG5gAhO4O8OJw+iVJT62sc57
	 46AgTO842V9N35Bs3ozcFnRoiAe29lBYDW48y1sHZtcbC7fYX44gBWt3h5YmLiWqsRQOI
	 DxVP0+tE0evxPQ77VqUWaFnSbwfWtnD3DK1e7wT6k8SwRRxVeWm7VSPc2rUmEKQSLSTYC
	 gP0ifECciFtfu6l/Jhx7mvCdnsQ5VLnUg7wty3hBpKzTRuKFpj+Z9ZNKjAw6NbM6XcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bxDGHgI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49F3606A325;
	Thu, 10 Dec 2026 15:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bxDGHgI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC711F0092B;
	Thu, 10 Dec 2026 15:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916016;
	bh=qB1Z1ZOyS9FYX7uSnQJITJttVe+VxIzAqHE944W7BlI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bxDGHgI/cMTgXWYbKRT5WbCj7lK/oeISKGMOzFEUAYnlSqszoiehRPGAYuzxADM1c
	 W15vkO6EzPgOTkDRUmE+/wCPS3DDun0ZeP6leL29ctPyk3HDjgpjW24qXcPH36OfXN
	 u5WfF/s8gd6yhiZe/ryvieaGeBGkLr1fYXb30ZwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zi-Hao Huang <zi-hao.huang@mediatek.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 225/502] drm/mediatek: dsi: Dont let a signal cut the IRQ wait short
Date: Thu, 10 Dec 2026 14:36:13 +0100
Message-ID: <20261210134029.180499433@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Zi-Hao Huang <zi-hao.huang@mediatek.com>

[ Upstream commit fae85bb910f1c5c70d49d7d72e699ee1783902eb ]

mtk_dsi_wait_for_irq_done() waits for the DSI IRQ with
wait_event_interruptible_timeout(). If it returns early, for example
with -ERESTARTSYS when a signal is pending, both callers still treat the
command as done, because they only handle a return value of 0 as a
failure.

On an MT8196 board this led to a hard lockup during shutdown. The wait
returned before the IRQ arrived, the panel disable sequence went on and
restarted video mode, and the late CMD_DONE interrupt was then handled
by mtk_dsi_irq(). The handler writes RACK and loops until DSI_BUSY
clears, but DSI_BUSY stays set while video mode is running, so the CPU
never leaves the handler until the watchdog fires. Forcing the wait to
return early reproduces the lockup every time, and it no longer
happens once the wait cannot return early.

The wait synchronises the driver with the hardware, and it is bounded by
its timeout. Use wait_event_timeout() so that it only ends on the IRQ or
the timeout.

wake_up_interruptible() cannot wake a task in uninterruptible sleep, so
switch mtk_dsi_irq() to wake_up(). Without it every wait would last
until its timeout.

Fixes: dd5080a54df8 ("drm/mediatek: add dsi interrupt control")
Signed-off-by: Zi-Hao Huang <zi-hao.huang@mediatek.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261118-mtk-dsi-irq-wait-v2-1-8bda52993c6f@mediatek.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_dsi.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dsi.c b/drivers/gpu/drm/mediatek/mtk_dsi.c
index f154b3a7c2c2d..3d4b16191fd94 100644
--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -560,9 +560,8 @@ static s32 mtk_dsi_wait_for_irq_done(struct mtk_dsi *dsi, u32 irq_flag,
 	s32 ret = 0;
 	unsigned long jiffies = msecs_to_jiffies(timeout);
 
-	ret = wait_event_interruptible_timeout(dsi->irq_wait_queue,
-					       dsi->irq_data & irq_flag,
-					       jiffies);
+	ret = wait_event_timeout(dsi->irq_wait_queue,
+				 dsi->irq_data & irq_flag, jiffies);
 	if (ret == 0) {
 		DRM_WARN("Wait DSI IRQ(0x%08x) Timeout\n", irq_flag);
 
@@ -589,7 +588,7 @@ static irqreturn_t mtk_dsi_irq(int irq, void *dev_id)
 
 		mtk_dsi_mask(dsi, DSI_INTSTA, status, 0);
 		mtk_dsi_irq_data_set(dsi, status);
-		wake_up_interruptible(&dsi->irq_wait_queue);
+		wake_up(&dsi->irq_wait_queue);
 	}
 
 	return IRQ_HANDLED;
-- 
2.53.0



