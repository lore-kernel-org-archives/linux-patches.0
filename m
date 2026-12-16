Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433726;
	b=I0RZfbKZEHlDNfrhtuaLM3LTDQnYhx+CtOcu7yatEmdO8rQVWfobqI3iVHTDqJDthUCQ
	 FHlaxvbrlq0cMgZ9bkJ2egksPWH08b5P5pH9qHsmh55RSoJHh3VkivL5PDl4oP1DfrQK4
	 ycO7E21WGzkAR7a5rOFL/ateK0rF3P0B0pd8E05Slu4iSx8cBk0/+RRdu6O2N/Yj1yzm7
	 8zNljTmfQlf8TWibb0uMRn8gQONQMx6dnUxcGyeZrbCBXOxQLQfAI9GHrj1hlhreWPjxH
	 MPDbpmTEDyopXPNX4HUtRgLW3adhDGOl0y+H7ZqXw7I3OeUBRHn3kYvtYO8Gu9i46tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M8bLDftBgQWSmqpKDVeCwLeWeRAqPKD0vzAlBiZY15Q=;
	b=5W2vafqV4LfdumA5XbuQkRq7fHHnZi8Kq66PWwDJzP7LlrKmDJq7JJodjOl9kEDHskAD
	 HgclCSQn4Agp3CZ23Xr3vUNT4sJOPEIs4D1JLRbKHi46jIyRzOjZCKgu+2OyEA/HTjgCR
	 MxD8V+1OarXIf2ooyBk8+aNkihgzKlD/Vibq8krj2vU3L5MqmLWCyyRsS7wtxEqulYN0v
	 zyDv2EJO1VTkDh3aMVDfsqpIC9JsAmiJRsk0uAgAUPxVGIc5mgoOjbQtkNkqDais+RoTO
	 OzzOt3gkoIuCv+GIiiRnluLTKKK+7F0Ptoa7CSBrHWY5A9u43RKOLRMDF3fqgIwm/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e+p7YrYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9480B606A31D;
	Wed, 16 Dec 2026 15:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e+p7YrYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26501F00936;
	Wed, 16 Dec 2026 15:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433726;
	bh=M8bLDftBgQWSmqpKDVeCwLeWeRAqPKD0vzAlBiZY15Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e+p7YrYI/cGjPtI9yelD9a7aTnje6ZH7ucrO6u011popKyIs2jjDtlgNf/dGqFSbs
	 HyCN5qKYqANHUrqF81FmOMmbiwe8HG09sxPYUA9/tC0AXS+9VNe9KasJ6ubPWjwy8z
	 P6CURAcyPIeiN7wXUfsCXSF4njgzs+vUVdzKHoGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jens=20Emil=20Schulz=20=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>,
	Colin Foster <colin.foster@in-advantage.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0307/1124] pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus
Date: Wed, 16 Dec 2026 15:40:48 +0100
Message-ID: <20261216145350.145600762@linuxfoundation.org>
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
index 06dd49782d749..90a1f859db67b 100644
--- a/drivers/pinctrl/pinctrl-ocelot.c
+++ b/drivers/pinctrl/pinctrl-ocelot.c
@@ -2367,8 +2367,9 @@ static int ocelot_gpiochip_register(struct platform_device *pdev,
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



