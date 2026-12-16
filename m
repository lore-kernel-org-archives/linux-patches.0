Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444490;
	b=Xb2JDjEZSFQsBbCLHft7fIYMRV2vFGSpTDM03etA+waP4hylZ2OH5EJ5J7fzudQYYfhg
	 OHF+ILs9i8QT+VJAj2uTmLRMe1eesrGGFqX4X4oC/meGzbKz/xhUJUUGz0Ti4zv8nHJrL
	 Wl07P0afk55vvCWfwzOy0rqGTqccO7UuXCG8RMJhWHpYMj54CiaYl3Yv8xB13xNhwCgTJ
	 NMQvgVebkYulI8WapwpZ50YcfDLvJffFz9A8TukDQTSs550i0s1Ix0uqwnsR3I3NiTxgi
	 GyrD3/fzNE6wQ4JVvYvwzisOjUupigpgrCGy6PGTy8Sn4sxGP8OTJ+3afjT54uSKTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0yWpGat5Uv7T2YZF3Q3STd6mLl4Fbzc0pWtTO/M6VyU=;
	b=IJVgDjlnk+b7jLH+Pqh2Z2G+i0PYlBH/UEKSlYWsHtKSAbuhX5WnKRfaQfZprEZs0tlW
	 7A3N/evyzPjOKeay3ZNInRqwoLp5CcBmOvoj07y5NA2K1G9bqd56EwpIp7QNMc7IsC1El
	 dMruLXzGAI+ApnUBvgd9tGEDQgGV06nnXD/Q08Ceap1RZXh21SL3JXiaKPbljDNifngDm
	 SKhpwQaiV1sYE6hyutM/yzJfF5sAKtDa8RsMi4rUf2ABOLlMcZNb+liRvMH7eA8hho82+
	 2wWfrOxkEw1Qo2t1hjj1xhyjT2wkVdRjO6YkFjzTwwG9N4BS/ToLIZofPupmXagKTJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L52f9tB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAED606A336;
	Wed, 16 Dec 2026 18:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L52f9tB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9361F00936;
	Wed, 16 Dec 2026 18:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444490;
	bh=0yWpGat5Uv7T2YZF3Q3STd6mLl4Fbzc0pWtTO/M6VyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L52f9tB39j8vG4ljBjwuZDcdFUYXLqPrQyx0CsBMWWKnzBGtyzB3EUP+mVY/NodKy
	 edbWJQUa2t+xBKGSi3tZgxpyPFHKn//QdiGdDMQvOGJ0eeyxVmzHJmL8P8U2RnCcVG
	 GeUtlnD7MeuF+Ez7BtT1za3/RsCdHUT5C4UZm0Mc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 128/540] gpio: mvebu: fix Armada XP per-CPU mask register save/restore
Date: Wed, 16 Dec 2026 15:46:25 +0100
Message-ID: <20261216145249.651099154@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 72cdc657393b5..3dd73e950ac57 100644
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



