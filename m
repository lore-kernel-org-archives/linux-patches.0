Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435166;
	b=F07bCO2SwBaXFdE/oVs3s1HwIdCWdN4NBMkkJWcw9e2A7BSMMVve0Nd7WiBc4b2t92dO
	 S6oi4SqcKrAviToTEXmqAZC32H5GU5hf4ZxkyOyefOQlbqdUfv5bE1GBqbm1SZ0gP1KS9
	 YOeYUKEyA0FFzImOKTD9jONW3E6S4B+LdvtGVsc6PRHSLVY7Lze19YdFxuuQQtBGbawbW
	 V39jFkkx22r4VIdKU3oXX3Q9Qx8zDslSKktrA7sMzuNIKDLOlDQARtg73mChhejbjd7Fc
	 LZkr5SNW/qchSMvL9geA4PVsenimXNpGvR2O+tjHnvC3HUwG6Mlc/1eppe7mXinCcpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2gQGzZ92oKiqsEPr8S4/4AkPHOu4p+uuL6Igh+KecYA=;
	b=bajasmxg7huGyQzuari26CPxKD1GpKlTk9Yyj5kip409dVh24lCsw6FgAYs7kZ0wlH/f
	 qoTCXLPGhfuFzlsTidgAFe25U2XLXTZeNE/W+B4DRlBEbi03WruV8oiY+1VAhSqQQ1D9R
	 FibyPobOcDstF5u3XXWMBWsYdVtwDvKXAiWP139urOyhMSBpL4anLjaEE+WKvwYMe/2Zc
	 mccUbT9z4RnQEIKzUTBvf6kqUIlNgibZihp8pRa7XJxMoKPpaTcXqRVLvxE+CzJnY6cfP
	 1+9v1GVxlnxFIYAaQboWHnKMIr4S1zFimf05tjefth2wxpLiAb80kHmip/e3kr3ytuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o+5Mtl38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA55A606A321;
	Wed, 16 Dec 2026 15:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o+5Mtl38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128091F01562;
	Wed, 16 Dec 2026 15:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435165;
	bh=2gQGzZ92oKiqsEPr8S4/4AkPHOu4p+uuL6Igh+KecYA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o+5Mtl38TdZFfHLXTddnOqJye18zC+A4zaNFYI2FyulOrAIrg1pAEZfOr5kPN2NDw
	 K+4QDSzn5nBYaEKI6vWi5se1cqDKEiXCLQZm+l51hR3sQKDouPSeHuZAfvosPmDxR8
	 rqFusyxMhODHJ5JdQlrcG003gGsuJsKyYKnSHHos=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paul Cercueil <paul@crapouillou.net>,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 7.3 0602/1124] pinctrl: ingenic: Fix hardware dual-edge interrupts on X1600
Date: Wed, 16 Dec 2026 15:45:43 +0100
Message-ID: <20261216145357.691992492@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: H. Nikolaus Schaller <hns@goldelico.com>

commit 2b098538c9a547de1300fe8c1f25ddc38d805391 upstream.

Use the hardware dual-edge detector on X1600 and X2000.

Set PAT1 when configuring both edges and program EDG on X1600.
Keep software edge switching for older SoCs without EDG.

Tested on X1600 and X2000 using GPIO buttons and register readback.

Fixes: 4da56f9c6f14 ("pinctrl: ingenic: add x1600 support")
Cc: stable@vger.kernel.org
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pinctrl/pinctrl-ingenic.c |   17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -3595,7 +3595,8 @@ static void irq_set_type(struct ingenic_
 
 	switch (type) {
 	case IRQ_TYPE_EDGE_BOTH:
-		val1 = val2 = false;
+		val1 = false;
+		val2 = is_soc_or_above(jzgc->jzpc, ID_X1600);
 		val3 = true;
 		break;
 	case IRQ_TYPE_EDGE_RISING:
@@ -3629,15 +3630,13 @@ static void irq_set_type(struct ingenic_
 		return;
 	}
 
-	if (is_soc_or_above(jzgc->jzpc, ID_X2000)) {
-		ingenic_gpio_shadow_set_bit(jzgc, reg2, offset, val1);
-		ingenic_gpio_shadow_set_bit(jzgc, reg1, offset, val2);
-		ingenic_gpio_shadow_set_bit_load(jzgc);
-		ingenic_gpio_set_bit(jzgc, X2000_GPIO_EDG, offset, val3);
-	} else if (is_soc_or_above(jzgc->jzpc, ID_X1000)) {
+	if (is_soc_or_above(jzgc->jzpc, ID_X1000)) {
 		ingenic_gpio_shadow_set_bit(jzgc, reg2, offset, val1);
 		ingenic_gpio_shadow_set_bit(jzgc, reg1, offset, val2);
 		ingenic_gpio_shadow_set_bit_load(jzgc);
+
+		if (is_soc_or_above(jzgc->jzpc, ID_X1600))
+			ingenic_gpio_set_bit(jzgc, X2000_GPIO_EDG, offset, val3);
 	} else {
 		ingenic_gpio_set_bit(jzgc, reg2, offset, val1);
 		ingenic_gpio_set_bit(jzgc, reg1, offset, val2);
@@ -3712,7 +3711,7 @@ static void ingenic_gpio_irq_ack(struct
 	bool high;
 
 	if ((irqd_get_trigger_type(irqd) == IRQ_TYPE_EDGE_BOTH) &&
-	    !is_soc_or_above(jzgc->jzpc, ID_X2000)) {
+	    !is_soc_or_above(jzgc->jzpc, ID_X1600)) {
 		/*
 		 * Switch to an interrupt for the opposite edge to the one that
 		 * triggered the interrupt being ACKed.
@@ -3752,7 +3751,7 @@ static int ingenic_gpio_irq_set_type(str
 		irq_set_handler_locked(irqd, handle_bad_irq);
 	}
 
-	if ((type == IRQ_TYPE_EDGE_BOTH) && !is_soc_or_above(jzgc->jzpc, ID_X2000)) {
+	if (type == IRQ_TYPE_EDGE_BOTH && !is_soc_or_above(jzgc->jzpc, ID_X1600)) {
 		/*
 		 * The hardware does not support interrupts on both edges. The
 		 * best we can do is to set up a single-edge interrupt and then


