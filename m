Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444839;
	b=ewwZx83LeDuPfQLXaS7qj7XILg+oN52DB9YGy8SvEKLO2dUaiNBpEMTrChEeYqJvH6Kw
	 EFBZ2ARIASpxwLiyUO9bsw/0j4rlwLJ/5xrA4ffhBXyTFyUnIDe4lXQ0EHz+0nDXH1nab
	 s0geQCg7PwBpE+R8Y2kGMCxxpKa6Y10hsyI+1Ldx0vGmn5bApz6M+3oq3ZdWy51ZXHyst
	 ODVAcylgY+/eSOGklNlOuyUcmDDOTK7XHpe6afqjaSXoJzzO2r2i22XxFxeFouDo0cDat
	 v9AsulQMKzSg0Sos4et4cd3dwH4zhB2G27NBvKMSDFN5r5UfPX/KBqRE9Zs2eIYD1EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B8J7hfNRMwCfEeOq+ZDjQ0Jy19s0LJ0uLqC+fu3jV10=;
	b=4gMr7wJ/p2QXFDeSTBO9xPzFFBZ+8D1QU7YFGS7OB7U9MlzDUuLMzA24NHSiu8N/aGJl
	 nbZPeUtQfnDKQz4KcKm0m/atfE/1PBHwn66UNVQliFsnPnxlMjk1HUBL6rHjYV1F/j3X5
	 CQZgZuQbdyneU6w24s0rc3Iup0AUTnKyZldail2lQAEmp9mvQZdiQ5wPlB96tYJEX5LS3
	 O90+5AoqUbIyxy3bAc4JyPhnqIyvrBJvgSMclq6zDNOXaK4hQ92NPLIJ+Zl5LVwDH3587
	 JsTsE0kfgulX7xxn7HtpcuhWOJYwiaZNZzvGY8kX7Q1LNEHd3XXVJgHndeR+wIkyi+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2WPOXDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B16606A32E;
	Wed, 16 Dec 2026 18:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2WPOXDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8D201F01565;
	Wed, 16 Dec 2026 18:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444839;
	bh=B8J7hfNRMwCfEeOq+ZDjQ0Jy19s0LJ0uLqC+fu3jV10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w2WPOXDCZVOWK03NxSg95kTX88GcYDofYhRYvguzzbE8c9ZTpTTyXnh5qAplu6eOZ
	 nKaAsy934MKgVMzcnnM/txUZ431Vf2q92j8oImXvWiij1omtliz6SAEfV4yCiPsRYW
	 pMuk/BFIGlgm5UnEHX1eR1mEUezaxQq1jFZpPgTU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jens=20Emil=20Schulz=20=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>,
	Colin Foster <colin.foster@in-advantage.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 206/540] pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus
Date: Wed, 16 Dec 2026 15:47:43 +0100
Message-ID: <20261216145251.885971586@linuxfoundation.org>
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

[ Upstream commit 5cf0969621bc014b5305e6ff8b7e28f20060c3e8 ]

Since the driver can use a regmap on a bus that can sleep, as for
VSC7512 attached over SPI, it still registers the gpiochip as not
sleeping and adds the chained irqchip when the node has an interrupt.
The chained handler and the irq_chip callbacks run in atomic context and
access the registers through that regmap, and consumers may use the
lines of a gpiochip that is not marked as sleeping from atomic context.

Mark the gpiochip as sleeping when the regmap can sleep, and do not
register the chained irqchip in that case.

The issue was found by code inspection and reproduced on a lan9668
board (pcb8385) with a lan9645x attached over SPI, whose pinctrl node
has an interrupt, by requesting an edge interrupt on one of its GPIOs
through the GPIO character device:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 1, irqs_disabled(): 128, non_block: 0, pid: 420, name: gpiomon
  preempt_count: 1, expected: 0
  locks held by gpiomon/420: 3, last CPU#0:
   #0: 84463cd0 (&gdev->srcu){.+.+}-{0:0}, at: lineinfo_get+0x13f/0x140
   #1: 838bbd30 (request_class){+.+.}-{4:4}, at: __setup_irq+0xe8/0x5c0
   #2: 838bbc70 (lock_class){-...}-{2:2}, at: __setup_irq+0x104/0x5c0
  ...
  Call trace:
  ...
   mutex_lock_nested from regmap_update_bits_base+0x1c/0x80
   regmap_update_bits_base from ocelot_irq_unmask+0x42/0x80
   ocelot_irq_unmask from irq_enable+0x1e/0x80
   irq_enable from irq_startup+0x64/0xc0
   irq_startup from __setup_irq+0x38c/0x5c0
   __setup_irq from request_threaded_irq+0x86/0x140
   request_threaded_irq from edge_detector_setup+0x1d8/0x240
   edge_detector_setup from linereq_create+0x3e2/0x540
   linereq_create from gpio_ioctl+0xa4/0x240

With the fix the lan9645x gpiochip is registered as sleeping and
without the chained irqchip, the request fails with -ENXIO instead and
without lockdep reports.

Fixes: 181f604b33cd ("pinctrl: ocelot: add ability to be used in a non-mmio configuration")
Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
Reviewed-by: Colin Foster <colin.foster@in-advantage.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-ocelot.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-ocelot.c b/drivers/pinctrl/pinctrl-ocelot.c
index d600e63908b90..b7c954283dc1f 100644
--- a/drivers/pinctrl/pinctrl-ocelot.c
+++ b/drivers/pinctrl/pinctrl-ocelot.c
@@ -1993,8 +1993,9 @@ static int ocelot_gpiochip_register(struct platform_device *pdev,
 	gc->parent = &pdev->dev;
 	gc->base = -1;
 	gc->label = "ocelot-gpio";
+	gc->can_sleep = regmap_might_sleep(info->map);
 
-	irq = platform_get_irq_optional(pdev, 0);
+	irq = gc->can_sleep ? 0 : platform_get_irq_optional(pdev, 0);
 	if (irq > 0) {
 		girq = &gc->irq;
 		gpio_irq_chip_set_chip(girq, &ocelot_irqchip);
-- 
2.53.0



