Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440735;
	b=by7q2RQXWM0jY3WPZZJYs8Kr6xRNfdeUK1iu1WbSEcPPhEDd49aNsPkBkiJ7UrKMjwEY
	 VWJVO6ePoidbWKd0+H0+zrOUce9xcDy3Yb8FFeHBXnVaUdXJcQidnt5XA3FZtY90pUfng
	 0QtDtlz90ZLXsWfMQAKSeeKK3clJBpxSCQxiMl6iWMEDuqJXwKDDkRlYFl0LuPq0/Ha9e
	 XnZzyV2VN3Xs2ZvlQN1Lvr2y7D4kFrANOTkiL9zKrrwgPN/IZOfe7+QEichYTmqoFnSqu
	 JMpap2tFB100RqvxYwW91Ip/r5k/aah4UvXpaT+iajdIMmnPGfSVEOQBxp87+WuOnkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JgjUkA3YvoPg2PhlLkd+PafKtQUrTQHJRh19WvKrHbg=;
	b=q3gUM25Z0FT+4NRTjBc1N4VBzHAF8hJzFqEoY9xzebdi0a2lQDl7fr6p3QbBJYCoe+Ha
	 CfvbTydDPfPjZ/2f0zZuksNTNcnXMLGjpRBW/QlcvehtQITefPREMc4wD9yoGZkHYcfH2
	 KKrewRXbAsA22G6pJ1Kj9FZK+K1NkXOHfKpT483a+BU8I4CYQfJy4cUC69yOL1lJRJZrq
	 jZM9TAo+OhB8IZp1mfsQxkfU8BB81ayltT7MieDPtWuio8jwZl907smKuwm02rGEs5YkH
	 Ld+8VOpbOY51cKO5pUDnFDn+GJ4nO0Knj78elMEEGzdx8jfQGbonjX7l3lsdRA2wFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TIEK2zLo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D808D606A33F;
	Wed, 16 Dec 2026 17:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TIEK2zLo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381281F0156D;
	Wed, 16 Dec 2026 17:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440735;
	bh=JgjUkA3YvoPg2PhlLkd+PafKtQUrTQHJRh19WvKrHbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TIEK2zLouaKV9W6YtaFi1b1YCrNe3ZiVokh/VYBOR8aS6Uewno0eLpmxtBlmNV4yB
	 4pIqqTihKS8Z9e3UNHq+DTX4SGfdn0xqjAqg4n1bTLQl67fb0S4jEDq5sbZe7/CNCO
	 u8zc3zCAs4Lzr15hq0FJd7lJDdJ1U5vb35KGLtcU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 173/747] gpio: mvebu: fix Armada XP per-CPU mask register save/restore
Date: Wed, 16 Dec 2026 15:44:03 +0100
Message-ID: <20261216145310.346733503@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 5c152cc6440ba..5b23c138f0c6d 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1007,10 +1007,10 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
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
@@ -1080,10 +1080,10 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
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



