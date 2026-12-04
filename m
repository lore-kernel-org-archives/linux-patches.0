Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388275;
	b=3Nc5VgRoYpFKx8WRm+5Qt6EXwwTBv+U7AsUsxt2zEy3zOU5sT1HdlD8qkHiUZuKeLYHV
	 c/DeQzB/BZQMeqrA6cKypZZQc2NUPvW+GLrH6WRx0HVasxfuCQkaK0RH6RHYozY9JHmoL
	 BUmOignL+Q//yMnjMzWG0yULvpt0SU+NsZQfsTRElL1uZlalsorGbIjCJCduAjnogbiri
	 3ULvzEhhdkRWygnoA9s+4eQ9DX9D/Uv5uLyQ57dTS/O/E0Dhwpjcu6ytuA9gJ2T0Msys5
	 /mqheR46QBo0W2wfuyaURW7JOoW0JNMXqY+a/DgorIzgXQDc9LR92it8bkL5KBODc0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K9qsiTwoLb6rzZ/X9T/OqfSzFjNktu+336vU6hSmgQI=;
	b=pkcxzVZ10wG54RWV2fI4eVkeggifl71F5ay9eaGX0ad7tve0QNY22g3otjsSce0pNgKg
	 LwzFp1pES4b2s9Z9BfI+0Jp3Ms+N37kiNsbrb87XgNU1D5KNaNpWkL2I+77oJNrB+m+m3
	 GkgTJDhbMvPiAXJ6l1tRaQaagCHkZqZNnvU/0jH88nNNIiV9LwIfzcJ7YyjmJhUpdvDVX
	 a+LHO5QtfBOtZ0G4o6TCthT39QvRHP00EqPM+fFboXDJJSL4SOEeHyvwcb5dzIo71dxNM
	 35+B0SvVoAtGuQU24dBMaSVQsTWb4QmFWSN8BjfrGaq3vSLXq5pVaJVPStDFgOqigng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="anAu/nCw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70677606A32C;
	Fri,  4 Dec 2026 12:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=anAu/nCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8941F00897;
	Fri,  4 Dec 2026 12:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388274;
	bh=K9qsiTwoLb6rzZ/X9T/OqfSzFjNktu+336vU6hSmgQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=anAu/nCwmHxa3/8JBkHpRjhVMAzNXwQWNw8SaQDVQiIiFTBfW1vg7cX7QyVcjJXTq
	 g6CoHpWL9uDwIbRkeigK38rOdrl9qeP2VHcUcT6tLaByhpBJHteDr8zSW8xDSDqWvR
	 BbSmEH0LqbZkwI4AjZuV9LjQ40jiNiMmBd/t4BmY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.1 0553/1059] gpio: sodaville: fix use-after-free bug when registering the irqchip
Date: Fri,  4 Dec 2026 19:01:24 +0900
Message-ID: <20261204100658.511936437@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

commit ab9102375b7c77e0c4d33c7594e514454dc9f2b3 upstream.

In sdv_register_irqsupport(), if irq_domain_create_legacy() fails during
device probing, a generic IRQ chip is left registered in the global gc_list
while its underlying memory is freed, leading to a use-after-free. Use
the managed variant of irq_setup_generic_chip() to ensure that the chip
gets unregistered before the memory it uses is freed.

Cc: stable@vger.kernel.org
Fixes: 9381fc5d655d ("gpio: sodaville: Convert to use managed functions pcim_* and devm_*")
Closes: https://sashiko.dev/#/bug/linux-2f7ac8b6-5034-4ff1-9afa-5700ff44e3e9
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261105-gpio-sodaville-use-after-free-v1-1-f572f40feedd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-sodaville.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/drivers/gpio/gpio-sodaville.c
+++ b/drivers/gpio/gpio-sodaville.c
@@ -165,9 +165,12 @@ static int sdv_register_irqsupport(struc
 	ct->chip.irq_eoi = irq_gc_eoi;
 	ct->chip.irq_set_type = sdv_gpio_pub_set_type;
 
-	irq_setup_generic_chip(sd->gc, IRQ_MSK(SDV_NUM_PUB_GPIOS),
-			IRQ_GC_INIT_MASK_CACHE, IRQ_NOREQUEST,
-			IRQ_LEVEL | IRQ_NOPROBE);
+	ret = devm_irq_setup_generic_chip(&pdev->dev, sd->gc,
+					  IRQ_MSK(SDV_NUM_PUB_GPIOS),
+					  IRQ_GC_INIT_MASK_CACHE, IRQ_NOREQUEST,
+					  IRQ_LEVEL | IRQ_NOPROBE);
+	if (ret)
+		return ret;
 
 	sd->id = irq_domain_add_legacy(pdev->dev.of_node, SDV_NUM_PUB_GPIOS,
 				sd->irq_base, 0, &irq_domain_sdv_ops, sd);


