Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917309;
	b=2c6g8KX9pgU5IfW/auEZCVXcPCidoDTo4iKLzbO0HbOQGM8rgzhakXxtsatFK8lk5qGC
	 g9Os5UOrfDJSfKDGMy2oZoP99oRVQF+y53UQzbLL1P4xujBAzmeFN7t36JPtrOGbVL8hU
	 oA3wR11AFLF+a4rbCGGKFN8FpKldy+V3qATszlMFBOswsIZnXAo6k/KU6Nx3Jz3sFsPeu
	 Rk/8MEexADCIGIug6crMrJb2TRm2mVjXs4kKnyddT+jw6XmtGfFv9pWqMdeohdKQg+xTz
	 aWQ8+h+kDRKmgeNvTqzc7emswCT59skzwT5ILWh/oSCGPzVPJPXuZuyvzXepzvwDMpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QbLynBoPIehhbMRM4mqY0eJdIReL/VnvHpPMn8azhJg=;
	b=EeHOn5s8ihXOU6LqiLU+OnxLMByl2z+CUjVTfX6qsL1uTxip0XGMnqbExsyH35V4WQKe
	 U1VJ1pV5JYQvQYY6fsenyCWtfVH9vL1/MzqfVg5zVAzLtQ+Fg0Izv65ilBeA4x5hEjMf1
	 3AxwTBn5K+EPRU4/YtJll/E8CP5DPZ4Z8zDybgFAweyK4G/XncGDxJGd9AqbUs7CoTkdx
	 qcAFdMgyPLBtnxOdqp12/CScvIiFavzShmsZtjA9wmBNJypQxP00/dlHpS35UiI4ijvwX
	 b+fvHH2dtuU3P4TAG+FbQAVRQjQwb/fy1H6qh+JcfFbqWb9fTjvQ5dZZ7okRMre0qjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uay8reJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D895E606A31D;
	Thu, 10 Dec 2026 15:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uay8reJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7C481F00936;
	Thu, 10 Dec 2026 15:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917309;
	bh=QbLynBoPIehhbMRM4mqY0eJdIReL/VnvHpPMn8azhJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uay8reJmBO4I8DG1LV7TfSKYcXjCKEeHMXnbcUnXxXJYiYR0mSHiX0n/thrJFBDvj
	 bo6oR0FfFGo0Sd7HSbQxIvgeIfXFGCtf08jZS3pORLAa88Nkvk9LqVbLHFRazc+Ro3
	 0kq1JAgedH29+l9QH7uTTTbYk7mmzyLLSHBiHoBY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zi-Hao Huang <zi-hao.huang@mediatek.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 182/443] drm/mediatek: dsi: Dont let a signal cut the IRQ wait short
Date: Thu, 10 Dec 2026 14:36:25 +0100
Message-ID: <20261210134024.931286128@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 0acfda47f002f..efb57457a054c 100644
--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -559,9 +559,8 @@ static s32 mtk_dsi_wait_for_irq_done(struct mtk_dsi *dsi, u32 irq_flag,
 	s32 ret = 0;
 	unsigned long jiffies = msecs_to_jiffies(timeout);
 
-	ret = wait_event_interruptible_timeout(dsi->irq_wait_queue,
-					       dsi->irq_data & irq_flag,
-					       jiffies);
+	ret = wait_event_timeout(dsi->irq_wait_queue,
+				 dsi->irq_data & irq_flag, jiffies);
 	if (ret == 0) {
 		DRM_WARN("Wait DSI IRQ(0x%08x) Timeout\n", irq_flag);
 
@@ -588,7 +587,7 @@ static irqreturn_t mtk_dsi_irq(int irq, void *dev_id)
 
 		mtk_dsi_mask(dsi, DSI_INTSTA, status, 0);
 		mtk_dsi_irq_data_set(dsi, status);
-		wake_up_interruptible(&dsi->irq_wait_queue);
+		wake_up(&dsi->irq_wait_queue);
 	}
 
 	return IRQ_HANDLED;
-- 
2.53.0



