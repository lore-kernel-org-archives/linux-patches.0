Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433723;
	b=4GFTrBezIWpFtLOXLYvjWJuIhbOyiHVKmRVDITBbfHykiCAhb2NJtErAkKkglRnCsBNh
	 /q2aZdag4up1EjSet4ykS4IOuzF2pjr/qDeuTmb12cWG1xPbuiB1ZdM+QbG5/BJIVJHBG
	 Okep9AQNw/cj7UxDU51HrcG89H+1GY01Iyd5nZucTCiw0wnm2M2YLdF6/0iA1HOq+YjOB
	 hKuYpYsUJJ7GLzEOTRY2f/tKMGSeRsFOFYHdRYX8d6Rw9RPM9LUx+/RGMEq83CdHDKorS
	 0ZZQVHNNexCDVb7ktcQkWEFnW6gvCaBfcknLXYelEc4aCgzS8AnHP7+DzZrCIsZBcLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/2lRFIPshk6f8sfv+2z1zbXH+bvWERagXsaSK2nOcNo=;
	b=ga9P+D2ETm463XM7cBWsI5UXHd59tkssQTvA9+U/ZYLEVXPPbBXa2Yq7QGcBHKjbX01B
	 pHCLPCBBt3tX7Kt596aaMakiVRMUKzcm9KKh7YqjkXBAaKthpTDUdH0oida0quE6rkTMF
	 O95HZ7dKj1cUujbNddXt2a4FlM9qcas4y8L+766GtJV5Xpitt4PNQD0BXwZDwIsBWf6Q0
	 UQO7RENAteXV2s6FjNS5aEnBQeAboGZk1sElyDluvdyvh9NuTjP4Tq3pmrh8qVzHKzR3x
	 39QmVgjPWK33WlyqR3CGxczxyCerk3jSI5HjsAFm4xlrmTfPoJ/nyUYtpYCAciEquxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CP1xwRTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C0C606A31D;
	Wed, 16 Dec 2026 15:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CP1xwRTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED73C1F00936;
	Wed, 16 Dec 2026 15:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433723;
	bh=/2lRFIPshk6f8sfv+2z1zbXH+bvWERagXsaSK2nOcNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CP1xwRTIUMkvJji4lEIQouuto0dwOVCtQbkPQx+VfZ46E0HTiWxxbG4KQhFiBg6/S
	 /FP6IYy7LqBaQ3qpsgpeUExbAHB0WuiI41uhWqjRxbm6ef13Mwm4RFWCTFwrLDjgpI
	 HvFObhBhaSGzQDPckN24U/T1xY/fBJmmS4G9uQZo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jens=20Emil=20Schulz=20=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0306/1124] pinctrl: ocelot: use a raw spinlock for the GPIO regmap
Date: Wed, 16 Dec 2026 15:40:47 +0100
Message-ID: <20261216145350.122415260@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 58d3cde9f964d..06dd49782d749 100644
--- a/drivers/pinctrl/pinctrl-ocelot.c
+++ b/drivers/pinctrl/pinctrl-ocelot.c
@@ -2440,6 +2440,7 @@ static int ocelot_pinctrl_probe(struct platform_device *pdev)
 		.reg_bits = 32,
 		.val_bits = 32,
 		.reg_stride = 4,
+		.use_raw_spinlock = true,
 	};
 
 	info = devm_kzalloc(dev, sizeof(*info), GFP_KERNEL);
-- 
2.53.0



