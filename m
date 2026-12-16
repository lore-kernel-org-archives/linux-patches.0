Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442957;
	b=0r7Kadbat8HPHIRfNdVH90jcDD5np8zdD15IyeaVJtMet3fgZ1L5ha621EvzgSfxfLZL
	 Jgyh9Fn486+CwIwL8C/8PKA7+x9f5twENjOUF8eQbH0rDtheRiukAeFQD5/SDugHKQNo8
	 5sbNvOrOKuOk8TM+XqBeH7beOzfw9pNLnvw5v1WfMC9KDNdssIJrk/l1vEDsUt96xILbg
	 eOnIERgZuaqAvrW1iKRwXLY5o2dTf1DMJfUMJQi+nPmXNiFgBkM+zsvDRwuvaGr0LKfat
	 fg3VWKbPUxffkSSEwtgwS4YlW1zHx2yCkrSRcf4ry12TFXuNZAEXL3IA5ioA5h8wSew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=osGy0nr/96+DJ72xB0ZuN/82y/Lu73VCgcrmmDJTJfE=;
	b=ihQ9XmdATW9to9/t/aEEC6esv3kDHy3wbolbL6ZSTRKhG3Cf4y8LxBhOL2e4zESQppe+
	 KC3vk3If5Eu9uTgzO+sPdqEtiK78DaB3oUVW/FV3sUct6j2zkHSRf5GN+m87EFk5txa/3
	 ZTRFubPKnPDgHpf+WPtZF9LDc7xKXgm4sthK80KeuA0nL/rMJR+yE1Fg/cDow/Sk8OPrl
	 /uZOX+WCM5TSuIt1DWqeZO7QkYxYRSL1WpRyvDta7Tjo5+JvcEKcV1SwmSaYBoHmm6Vo8
	 g5PAM4eVEMYLA4Wt4SgEl3dTmPyiT2bA/dQpjfgckelLGi1cTQcBAg/Ls9SsyukAJyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rmzEg5t0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D00606A337;
	Wed, 16 Dec 2026 17:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rmzEg5t0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31541F00936;
	Wed, 16 Dec 2026 17:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442957;
	bh=osGy0nr/96+DJ72xB0ZuN/82y/Lu73VCgcrmmDJTJfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rmzEg5t0KZnOloa0m+gwLqNfiC+USZUsvtAOlp3VaW6BVn61gMUnpHkMThxICrpk+
	 CWhws0/WrOjQp8PSmNoa6lrPqdEvsCXcF1m6TFe5AN170OxjvV5JK3jQ8Ul1j606Ex
	 0PRFTILGwkcYV4ac9vRhasJo2sxO4OqvQKkcxYxs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jens=20Emil=20Schulz=20=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 221/631] pinctrl: ocelot: use a raw spinlock for the GPIO regmap
Date: Wed, 16 Dec 2026 15:46:37 +0100
Message-ID: <20261216145259.996785893@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index d518b23e2f91a..6c5270e0d4dfb 100644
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



