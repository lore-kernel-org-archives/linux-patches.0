Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444788;
	b=yjhOAuViTpkDCuK7ZI/4ecjrEm4nW5lUwNSWW9+x73W+/gqBbfrjoc/ZwtsQHPyT7GY2
	 rUbdjKArGTlrkU0pK7ZoWMOsXCvzkzLcjeFEn2dNKYOP4wZmCee+0B7mU16+qukKhJGRO
	 J2pBFZSDKaHGMGXZDNAKSx+bosLx6Fq+dunCkxtcmN1pIP7/w74ve17vxw89ixg6MFiPH
	 0z6LU4MpVl90UURoOtm3ON872NxrlIUvdXr8PaskCZFEphczkyGbey3U/OOvGCYPcbrQ/
	 //4wpW4D2qoD1KakdhjeQ6AvK7N5R0kQRYuzv+a9qIgTdhyD4QULTn4eUjc6o8nkOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CAn5GBtpgYB12Vr9uNo0Ogzg4xGE8HhrljWaXqtyYXM=;
	b=awQG5H3gLlX50L2H/T5eX1ReZg6zG3MCKzPTquL7//MGYpDDq/y3YXtE+5XqDaefbYI3
	 XYX1RhFjySCVx/J7qC4yv8+tC8wsVYeO7g3uKzHh80XhsgLjx1XvggfnME3VPrXi8Ke/R
	 qk/jNBcKy3cH0KikVNKqU0e6jO81kIim+1Jk2fSMwdOTkLETcaUWp36x7Bj2FdV2FyzxV
	 5ZDPSwx33GAO0ZEoG1+kwC+EZprnrQTuL6j30l2hHNeUOpf9hOL5lJOU4LcADG/VL+wYu
	 cVmVCOMKWF2UbqjWdcUldBqsUk9vcl4zsvwLcquM6I+ACxVksI/jOBAXrGNJm1utY9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JPGq+Aah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79824606A32E;
	Wed, 16 Dec 2026 18:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JPGq+Aah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8B161F00936;
	Wed, 16 Dec 2026 18:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444788;
	bh=CAn5GBtpgYB12Vr9uNo0Ogzg4xGE8HhrljWaXqtyYXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPGq+Aahr7c3XlM20A286Vqz6LdfdNvA4UdPYLhyiVzsVX58cqfT06QpLx04u59V5
	 S6XeAQzDno5CS1AgIeADzXaKUvXnLPhV5AD5KQjqNZB77eYvlETXzrZwxUplhzaOXR
	 ka0FzT+TikC2x+U2H1DMUWhUKwfmfQUXdc2huYXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jens=20Emil=20Schulz=20=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 204/540] pinctrl: ocelot: use a raw spinlock for the GPIO regmap
Date: Wed, 16 Dec 2026 15:47:41 +0100
Message-ID: <20261216145251.833229690@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>

[ Upstream commit 754c5f89ae2eafd6aabb4ef01917211faa0485ce ]

The irq_chip callbacks .irq_mask, .irq_unmask and .irq_ack access the
GPIO regmap. genirq calls them with the raw spinlock irq_desc::lock
held, for example from irq_startup() in __setup_irq(). The regmap is
created with devm_regmap_init_mmio() and guarded by a spinlock_t, which
is a sleeping lock on PREEMPT_RT and must not be taken under a raw
spinlock.

Make the GPIO regmap use a raw spinlock. Its accesses are short MMIO
reads and writes. The other regmaps of the driver are not used from the
irq_chip callbacks and are left unchanged.

The issue was found with CONFIG_PROVE_RAW_LOCK_NESTING on a lan9668
board (pcb8385), when a level low interrupt on one of its GPIOs is
requested, and was seen on lan969x when a PHY interrupt on a GPIO is
requested:

  =============================
  [ BUG: Invalid wait context ]
  -----------------------------
  swapper/0/1 is trying to lock:
  c3046c10 (pinctrl_ocelot:34:(config)->lock){....}-{3:3}, at: regmap_lock_spinlock+0xc/0x40
  other info that might help us debug this:
  context-{5:5}
  locks held by swapper/0/1: 6, last CPU#0:
   ...
   #4: c3200b5c (request_class){+.+.}-{4:4}, at: __setup_irq+0x140/0x840
   #5: c3200a7c (lock_class){....}-{2:2}, at: __setup_irq+0x168/0x840
  stack backtrace:
  ...
   _raw_spin_lock_irqsave from regmap_lock_spinlock+0xc/0x40
   regmap_lock_spinlock from regmap_read+0x2c/0x80
   regmap_read from ocelot_irq_unmask_level+0x6c/0x240
   ocelot_irq_unmask_level from irq_enable+0x38/0xc0
   irq_enable from __irq_startup+0x70/0xc0
   __irq_startup from irq_startup+0xb8/0x180
   irq_startup from __setup_irq+0x4d0/0x840
   __setup_irq from request_threaded_irq+0xbc/0x180
   request_threaded_irq from devm_request_threaded_irq+0x70/0x140

With the fix the report is gone on the lan9668 board.

Fixes: c297561bc98a ("pinctrl: ocelot: Fix interrupt controller")
Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-ocelot.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ocelot.c b/drivers/pinctrl/pinctrl-ocelot.c
index 1152a83b76541..d600e63908b90 100644
--- a/drivers/pinctrl/pinctrl-ocelot.c
+++ b/drivers/pinctrl/pinctrl-ocelot.c
@@ -2064,6 +2064,7 @@ static int ocelot_pinctrl_probe(struct platform_device *pdev)
 		.reg_bits = 32,
 		.val_bits = 32,
 		.reg_stride = 4,
+		.use_raw_spinlock = true,
 	};
 
 	info = devm_kzalloc(dev, sizeof(*info), GFP_KERNEL);
-- 
2.53.0



