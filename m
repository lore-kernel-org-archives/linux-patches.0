Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385600;
	b=xxknzqepRN7J59vrLnAlndyRqjQNXoXLQYve7iJiw+vibM/AmzG9i0x2nwXGia2RG2xB
	 ip7NRnLoxxHBObd7JuP/l4sBToscupzyQBHR7MY1plcQ7T1QP1VCEbUK9UC8msieUCJVW
	 3mT//nVoGuhUnXEkGa8CXyv94kmzeSxxy+LkfwtWHVZjNaYi/EXaQlZIi/+gO1pjnmM/p
	 LURGLutiF88m98VgLzgVpZkGM6m8tgBP4cJ3/IKohhesA4JL1eLf8ZMAuVOUorkJDRwbs
	 bNJe9kjnnzmQNO84rA1NwKZihUIUexLlYCn3Kc2/Sclpmp7bSzX/C1g29LM6X2zI7KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkbrDYLCKZroOq7KAxfADHc4AjaTWzvdi97tJ95m004=;
	b=XaPwUPOB6L2CBZlal+/j8t9tcUykn6HuWXY9XwA/qxtYzXST2FyUYgTGTuibLGuDthBE
	 /AnhZJNATQEtgOub+PCAHkKvRPWR/ZSIxuptsXJoeprU3UETh3eoK+19K2NicNsFoAdKR
	 lR/EjLklLiHqW0iKtyOw4oerfJO3TNG+KAZJe6iInbLXeQ3AC+rlkLJjq0nVIkMJPlNrZ
	 NqunJv1BXIh2F+Po0FHIl3/NCuD0P0qu8KXvBgeRzGe/qBttM8JdJ8jWRMrsVAdaHEn4Z
	 ctoVC2847QNBAjqcN7Ymr84BMqNHtJaeg7X2O3uTTq8X5fuZ4+w1vD2Ag1CASR9eTIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JTBmTJPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ACD606A322;
	Fri,  4 Dec 2026 12:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JTBmTJPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E1B1F000C2;
	Fri,  4 Dec 2026 11:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385599;
	bh=IkbrDYLCKZroOq7KAxfADHc4AjaTWzvdi97tJ95m004=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JTBmTJPhQg8NoBizmGMXVgbxEIfagPgvBWbPLLeAcopJzw2ln5CRViRRsjjwuODSD
	 eliDVycgD3b8CLxbzceSdeCNyn0ywzxnYvzPpaw3BHeLZ+jI4IQ1bDjGPOlqY5kzzQ
	 gKNbsWMjbhxCBZBh17DWx66Fbtf/wpJzCuhEJpyU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 0588/1167] gpio: sodaville: fix use-after-free bug when registering the irqchip
Date: Fri,  4 Dec 2026 19:00:15 +0900
Message-ID: <20261204100717.370083218@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


