Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438003;
	b=YgbfhQGphwk5iFMq88cltCAwSZpwHcX7nIiuinrW+o/SkXDVjK6dxkNcGawkCQfUGUXR
	 ORafRoB4GVPBEYdUICnXzgx1+csHXPSvgA4bxlqn1xZRCbpBd4EOB4BiiIwgnFbMnsEH0
	 EYlhApcUgVy6PztPoXIFky2fd91g6XeyKTlQ/2OjNTNpSU/M5hjxqoTMeTS44pydQdPbM
	 T83NGj4CcZIYymnXZsgvY1G50sNCG9dexgS+mLKvTWZKYXr19w7ybDVt2YGh2/PKwdB/4
	 3SbMYVOEjEA4eiZCJgRuLC+OkX9BLRjYC7aWUfU15UsjhymPFiRVWmqgBphEW45zJ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FfCcFrJFEQjMy6e86E5L4EkrtMz6y82ewz9Qu0oInxA=;
	b=jQyHrDVxupcjZJNkzdE6aWSmtOuF3xSnEX1m/oS2D0jnzA7RwjwLS7xursHe/9EvnJWd
	 i7Z/BGcKEgvldF7phfVtkCBSmR8gJBtDAZtbUgHzGef13cLrS8cYAq7RLPoiDB90vCZZc
	 JQR5EW4ks3cLIkz+1OqDJ7z7afIjtY6tVe5lifOc387DRKcVKdmrmk9lR0TXYsaLA0Pjh
	 zP+jEjUXV/Uoukalc6pfBh2pHLL1eq2Vm2XKnSqbqk7BqJ3HvOQEiJG6J5GM3NCxx7ZO1
	 QiirMc4BMITz9Qe0ie2HJL8gCm6ZdPklMZ5lYf/NuveIvT4p1pzo2ZTcQldPxwFuqqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xFll9BYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94F1606A324;
	Wed, 16 Dec 2026 16:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xFll9BYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E563B1F00936;
	Wed, 16 Dec 2026 16:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438003;
	bh=FfCcFrJFEQjMy6e86E5L4EkrtMz6y82ewz9Qu0oInxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xFll9BYlYEAVRw+m20M5AgKfAnGuoWvotkmA8TpS4VOKQJ47bsYRqsOdAsGO5GUcg
	 lJeXTehi/ytfMxpjYYeiBiBHXoLdiyVxY7SWhI+6LuSnYWq/qJvq/oCJVcQxqU6Qw+
	 Me4fYIW6gtaVTb3sOe5jF2DQgNMWDp4kScp31b5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 148/986] gpio: mvebu: fix Armada XP per-CPU mask register save/restore
Date: Wed, 16 Dec 2026 15:40:07 +0100
Message-ID: <20261216145333.118367610@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index c345552a2d942..f4d79da0edf8d 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1002,10 +1002,10 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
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
@@ -1075,10 +1075,10 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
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



