Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911110;
	b=BIU2RTE5/kklfP5ZilzM1ZaOEgjMTizw30HvHAZJymeROxma8Tfh8M0LmGl5hkEqeax2
	 xLMMmELzg0Bo0FpIgRMZolwuQYnv42IU1D9o2TaRy/l8+ffXmY6XyoYnjuO6/R6PjBLyK
	 OsqCg9hbMvT8oFq2k6Kb9PcVAIU39Sd4FHRNYwqPYjZOhLFosiBVQHF5/XvH8GcF9oOXf
	 i/CT/5cAtCC7i6k1d8uhXPrMh2T11ZeV3DHyEMDXrbgoAoKLvNSMs6l8kLxrcEd4ekAnk
	 +V6wlrGusjNNbpjj108DGlBS6C8LSJi+JelG8R35Z2WNJYgCbD/WHAfyy7H9qvKMy6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjOHzKKrtg+6SYu5HJbOcK1QcgQi1rr5/5AdQvAetzw=;
	b=CLN5irLUqS9PfFUveTAbmcqm61wFPrZMK/CyH4b43jv55iblT6Kx4+sjkX/IvJP5KdZH
	 1Y9wABtFEHoKzfmx4fkeiaocYT6qtvgfFxgt/9A1bieQWod2pGYKdwlXRxqqCvPtknABv
	 YMUxmnjT70qk9LbUF7fRIF9lYFtklKx9DJLqGRpcPzycbsDdWTZSP+vtO3KWfql5N9sR6
	 29qB49VnZIw4AVrxZjkRwlJ6M5ZLppZJ2ni+Nlg0ctnR2mjJqf41fsaHBsxWI7a9KGfKY
	 7b+l4uEGmtyY0TJz2nvgncz+Fn4H8qTCzazjv9qn0wi3SJkGnZS2Ob0y2K+8yuIeAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1LbjBGcD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B643606A32D;
	Thu, 10 Dec 2026 13:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1LbjBGcD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8EA1F00A04;
	Thu, 10 Dec 2026 13:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911110;
	bh=tjOHzKKrtg+6SYu5HJbOcK1QcgQi1rr5/5AdQvAetzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1LbjBGcDErZOblsJER8OIzIwmHceD6AGq/6AATdFTBESQBA1iDwC02OTYT7IObJGN
	 Tfe1wg/b/mzQvAraM+vThV0oXoyrBUZ6yJeT3jgCzhOuzSJrmUfGgJ+ufCm6d/rJnF
	 B4GiI8Dufm60TGB3cv964qOXxZfxcscMbyA4md6w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 351/509] gpio: ep93xx: skip IRQ state update before resource request
Date: Thu, 10 Dec 2026 14:38:18 +0100
Message-ID: <20261210134032.651056988@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Alexander Sverdlin <alexander.sverdlin@gmail.com>

[ Upstream commit c4d2c4f14086400519d45ef0611c8ea4b0ac39e4 ]

The GPIO sysfs export path calls gpiod_to_irq() from gpio_is_visible()
while creating the exported line's sysfs attributes. Installing
handle_bad_irq for the mapping makes the IRQ core mask and acknowledge it
before IRQ resources have been requested. The ep93xx mask_ack callback
then calls gpiochip_disable_irq() on a descriptor not yet marked as used
as an IRQ, triggering a warning.

Keep masking and acknowledging the hardware, but only update gpiolib's
IRQ state when the line has been reserved as an IRQ.

The warning is triggered by sysfs export:

WARNING: drivers/gpio/gpiolib.c:4350 at gpiochip_disable_irq
gpiochip_disable_irq
ep93xx_gpio_irq_mask_ack
mask_ack_irq
__irq_do_set_handler
__irq_set_handler
gpiochip_irq_map
...
gpiod_to_irq
gpio_is_visible
...
export_store

Fixes: 42509588db15 ("gpio: ep93xx: use handle_bad_irq() as default IRQ handler")
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Link: https://patch.msgid.link/20261201193107.1001032-1-alexander.sverdlin@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-ep93xx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-ep93xx.c b/drivers/gpio/gpio-ep93xx.c
index 8784e433e1ffb..4568a35849ecc 100644
--- a/drivers/gpio/gpio-ep93xx.c
+++ b/drivers/gpio/gpio-ep93xx.c
@@ -152,7 +152,8 @@ static void ep93xx_gpio_irq_mask_ack(struct irq_data *d)
 	ep93xx_gpio_update_int_params(eic);
 
 	writeb(port_mask, eic->base + EP93XX_INT_EOI_OFFSET);
-	gpiochip_disable_irq(gc, hwirq);
+	if (gpiochip_line_is_irq(gc, hwirq))
+		gpiochip_disable_irq(gc, hwirq);
 }
 
 static void ep93xx_gpio_irq_mask(struct irq_data *d)
-- 
2.53.0



