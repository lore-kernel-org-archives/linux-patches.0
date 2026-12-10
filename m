Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914507;
	b=x9TVi/16CUKzzkhZmU6gKjBByPWf8uPz246GFuoJXkVcdnX+PTGd56k/KQFkWbpfRDaG
	 E5g5ljAl8cTBZfjzknAC/UaHnQbk2vL4Q8PTflMLOsPBiFtZw2cR8n2siIyCsVNAIkG5p
	 eRnIs5Cod5fR7hwG0rDxS8l8fpvo8ZRGwq8mzeUVAveJ6GF52tT0WdJ+IHfxk/LLUo3Kv
	 ktxk+OdMusmunyDAjfKDg83Q0AUx5KTe4YB0l5WnmEpgcnXmiq0N1RhtRokt+C3fns9y8
	 ejS7eC234PubSMQEcgbrhGqNw9RUFb2Ai2KAJFo4DPw4SB+qFQu9pdSVT898ir6OIpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+X60K2TsJW12XWFiQB41vHBXbB5r7BFze3zc8rh9jOk=;
	b=AXrCizvVQc6q+0YkGgLSGvUAJ8MI8ZyQDkHupDCnPWxuB2z2UFEWaehAj64b0SbgOf4V
	 EJqjB3M/XrApIB9P+AbrtyCRcymhUjY/AL+tmDmX7WoRctuo/tduykgAI0LnGGH8Kylit
	 lLXVcu9DSxWGQf3d5yIjyCIHfdhWlC4IX03js4OxPJU1WLNBwd8q9Wl1bE9EIdZphdAwJ
	 HGgJs9f+J2lGU4W9MXMAhTpQ86cxFQlVF+e+V2AELw+HnnZ3zdZU7Q2/mBtnueNZW3Phy
	 hwxM9LMFQG5sqcgSQdSp1lWVFGUeAZ/CED/w3THdtPUfxLypLhBtyfiPNYZ0GsQE1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZYvZNSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EDD606A31D;
	Thu, 10 Dec 2026 14:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZYvZNSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94EA1F00936;
	Thu, 10 Dec 2026 14:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914507;
	bh=+X60K2TsJW12XWFiQB41vHBXbB5r7BFze3zc8rh9jOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IZYvZNSLyEom8tAIHjNlChLGv5i4YJXVvQHBJnhHOUYelEvWRiIw6ESikvJUueokZ
	 yewRWN3ZKXf4FHCjipH6tubWha+doqBQX9z7YUaBhp1LGRqaCrsxUHZ1RP9Sj9+ITg
	 ASfxfdQuz+drlOhf6j3EJ9faDFy/28hxlg0+QUPs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zi-Hao Huang <zi-hao.huang@mediatek.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 292/592] drm/mediatek: dsi: Dont let a signal cut the IRQ wait short
Date: Thu, 10 Dec 2026 14:36:03 +0100
Message-ID: <20261210134039.848369436@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 57e8abc5c5f6f..3080bfd4fc563 100644
--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -624,9 +624,8 @@ static s32 mtk_dsi_wait_for_irq_done(struct mtk_dsi *dsi, u32 irq_flag,
 	s32 ret = 0;
 	unsigned long jiffies = msecs_to_jiffies(timeout);
 
-	ret = wait_event_interruptible_timeout(dsi->irq_wait_queue,
-					       dsi->irq_data & irq_flag,
-					       jiffies);
+	ret = wait_event_timeout(dsi->irq_wait_queue,
+				 dsi->irq_data & irq_flag, jiffies);
 	if (ret == 0) {
 		DRM_WARN("Wait DSI IRQ(0x%08x) Timeout\n", irq_flag);
 
@@ -653,7 +652,7 @@ static irqreturn_t mtk_dsi_irq(int irq, void *dev_id)
 
 		mtk_dsi_mask(dsi, DSI_INTSTA, status, 0);
 		mtk_dsi_irq_data_set(dsi, status);
-		wake_up_interruptible(&dsi->irq_wait_queue);
+		wake_up(&dsi->irq_wait_queue);
 	}
 
 	return IRQ_HANDLED;
-- 
2.53.0



