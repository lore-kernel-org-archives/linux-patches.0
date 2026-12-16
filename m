Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442704;
	b=g5aFmSsJf5kO7Qav8NgBD+UAyAHLtLxTygZoxf/T1VkYlfqbI4l+pE/WMNv+A4NnRUFX
	 ZVmvhFDLNAHt/MbOddKE8hCkAx95WBUDUWozoIR/kdYpHKOXZ5UP4ImwdhRly5vDAYprQ
	 5Bs8IoZOF5Wpk60tvbfllikVoqRY25R88r1MoODZq+XNzjLcjJNxqXqPXm5K9Fk+Ijwi6
	 zavCWAg5K2kViUttWVjBVD7zF0GLoNxvg2znhYoE+SNY7qdes00EKJRHp4XqZjZx4sNGN
	 /ciE1CWoHuW6mQ8ShnMmz/8Dm7w5TVQ7C9XNv5Y6d/K9iHBnxcBQbiXajSyidWMmgvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLszOg5eKbkrCngTMZcaR4tHRkLg/zPeBEcwhhdA36o=;
	b=CVsLb4CyrPG+4C22P/xVH+ZLQWqtNG8GzHPgvmwpYjjEZhSJVF1NGdvyloWodhxNHcND
	 3ee77jNa9hw98Z4x6V/p95AHy7DMiNEogUmdl8lf6qDHl7bpnY5CmPa5vSSAMkjdz5TUs
	 iZNWzbzIS5wFDBqJGO8Aa0MJwrmvEFQCI1jKEVPIjok3W+k6JT9e5kUU+Edgk1DqNafLv
	 GCdNI3pcVdiu0XqwjLRt7RbdBqcfpdd/EqFebyLpugj9vvVVA2DsuBbrUOhmzi1BGcu6v
	 ge5EP6cvyKnwCt0ds4iF9Z4snaPPqhHgCd7o6FZMAEI2vxlt2ZtWLImxIcCgCKG6huA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqfqkaOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6D8606A329;
	Wed, 16 Dec 2026 17:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqfqkaOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF45B1F00936;
	Wed, 16 Dec 2026 17:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442704;
	bh=aLszOg5eKbkrCngTMZcaR4tHRkLg/zPeBEcwhhdA36o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fqfqkaOCabSOJas1faLN2D4FcjGBsqt5iVb07H0QgRn/hQxxRgfVGAjrVmu5heqna
	 jvdgLvxBHvJmhhXIPsCuI1JrcftXIm3RoSeNQh1EZlJs1Y7JVTBAg6Udb34oHAoc1X
	 SAblf20+6O8yAWZHkyP5LfYo2iTaRdKk883kmASM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 132/631] gpio: mvebu: fix Armada XP per-CPU mask register save/restore
Date: Wed, 16 Dec 2026 15:45:08 +0100
Message-ID: <20261216145257.648827600@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 01a84a748c039..0e73a5410ea65 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1008,10 +1008,10 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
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
@@ -1081,10 +1081,10 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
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



