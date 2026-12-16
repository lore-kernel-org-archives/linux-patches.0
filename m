Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433263;
	b=jrWBWZxizI+UKLDh+f3CrQewsT49nQFq9Q3GA1gojnvUhrfaE7dfDm+6Ui2l043x8cHZ
	 NZ+AqDZpHzIrSwrS7Di7YUGSddgh9V28SzxLyfse+TnPUtrx2spRliXxMTKrD16dakanM
	 pXgc5HAtghaPy7eaMH2UuDRbMMcG8PCQpZ9wV987z8xzcYxqWNPNShzeo/fPpvIEGx8Ah
	 SKuvnNfbiRC8azrPf+3jrDtqGBpo1oqSnMJSo/nDFpAqu0gCEppoLO2xFML8rQrX2qMFg
	 eC3ZcMgr2JwEPLshFvhiHLayMwrzshvA0tV9qf5OVYKh/quLcjgPAqsk0nuXI2EX+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Glo0OIa9CBqTZ5A4eTP18Yn4fM/McfNFHTTk76H2mA=;
	b=d2VTUg90gW2FKXMcoAM9NAKK8HKT4lCMma4oipBg4bgoliEAYFQd+coyYmbC4ZiTajS6
	 jo2qcHnyFu1ie0sWWYPJnBTnT0bu2BdzDrW78UL774MDUaRmNTDHsee0vL6D4dcBI2KQa
	 1Q4PstzqhFsOE1uE8L2kjIZqzH6+UafHofh1/crpsELi05vygQvfKIRQbFswklMvTBLZ7
	 1yRkR18ZKQnGH24D7txNzYdisdH15TuSow4BVbnQHLcgDcjg/4PVjQ9WIaZ4NQe7OXQG8
	 sBX9HOItJQMxgZSqTaYS6yfNe9cxGEWPXbJFDv58Oko9HKsrrQRznhKTmWC7Q0sPQUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SfJ5j2si;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324B3606A320;
	Wed, 16 Dec 2026 15:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SfJ5j2si
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54E011F01567;
	Wed, 16 Dec 2026 15:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433262;
	bh=3Glo0OIa9CBqTZ5A4eTP18Yn4fM/McfNFHTTk76H2mA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SfJ5j2siEgTTLDRRgzOGO0K22AHyHs2VeUIxhzuGeObUafeaVI+bEnr8dVfMi4sP6
	 vWPGJrqh8HSQw3mdOOV3VMGBGp3pBQSNiKFYOnwF/AySa6BFbIpdMCMYUBXKQhKDOg
	 ZlLChJ5i0+yxq0nmdDNGCCNs+cPHn1jsgrp6XI+M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0142/1124] gpio: mvebu: fix Armada XP per-CPU mask register save/restore
Date: Wed, 16 Dec 2026 15:38:03 +0100
Message-ID: <20261216145346.149284297@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit d8e27d04274746093f8d5a4e909efd9885262166 ]

The Armada XP variant keeps the per-CPU edge/level mask registers in a
second I/O window (percpu_regs) rather than in the main GPIO window.
The suspend and resume paths however read and wrote them through
mvchip->regs with the per-CPU offsets, which hits unrelated registers
in the main window (including the global GPIO_EDGE_MASK /
GPIO_LEVEL_MASK registers) instead. The per-CPU mask state was
therefore never saved or restored, so interrupts the kernel had
unmasked could stay masked after resume, while the main window was
written with per-CPU mask values.

Use mvchip->percpu_regs for the Armada XP per-CPU mask registers in
both the suspend save and the resume restore paths, matching the
mask/unmask handlers and the probe-time masking.

Fixes: b5b7b487431b ("gpio: mvebu: add suspend/resume support")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261126001323.583722-1-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Stable-dep-of: 9615e6b160d0 ("gpio: mvebu: restore suspend-time irq masks under gc->lock")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index f4d0defa273e7..1d9fe877a7bdd 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1030,10 +1030,10 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 		break;
 	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
 		for (i = 0; i < 4; i++) {
-			regmap_read(mvchip->regs,
+			regmap_read(mvchip->percpu_regs,
 				    GPIO_EDGE_MASK_ARMADAXP_OFF(i),
 				    &mvchip->edge_mask_regs[i]);
-			regmap_read(mvchip->regs,
+			regmap_read(mvchip->percpu_regs,
 				    GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
 				    &mvchip->level_mask_regs[i]);
 		}
@@ -1103,10 +1103,10 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 		break;
 	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
 		for (i = 0; i < 4; i++) {
-			regmap_write(mvchip->regs,
+			regmap_write(mvchip->percpu_regs,
 				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
 				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->regs,
+			regmap_write(mvchip->percpu_regs,
 				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
 				     mvchip->level_mask_regs[i] & level_cache);
 		}
-- 
2.53.0



