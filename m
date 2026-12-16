Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438910;
	b=PnuAUeHE4kbnUrEWVhL5TiHvqTrPkAK9mTvEF4CGyairpyaBtz/fHPs0ahKZZFFHUgm7
	 VBMMg+jd9FQJh0FhLU6N8SpkUaT8OVudFFuctHvcUbYbBgRIpuLzOITWcMzzzYYunlTi1
	 TCkifWCPQgFhjeTIaV/00WuuPCoyhAoPnF7M/ZpoQEwWy6q2u+86SZaZ59iMWuD7Mzpdz
	 H2qw8L7NT2CsEpXjZtfp7SORFWDTUoOB4X0LJWeEPlzeeH4PZ7qUC9lDDTrRyo+7kA10F
	 yMBwmLS1e41iP+MwfxOniOKjkEFhdLqu/3bB2FNbIHms0F+YZN4fGOELsx3AMrCVbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oE53RznXZyaOJwMlE2a+87u7X/GPs+hAbeGFwQiCeqQ=;
	b=z7U6mtw85kKmfCOboeDMf0mCYOaQNFm50F14CxPz+sm8Ol3Xk5ZtqH406y46vywq/ele
	 YquzEncV9ste9LnULXL2JNBnXpq2XcFTHsHvdl//IX869JBu1ExXuxnFLdljt94DgOx3o
	 b7i2SpCnD7A/Z3idKSef70RXaeGFJdTZCwOaJyazcgd04viumwJTMPbpD2ca0UW9Bjli3
	 s+thm+bE+a8eP+nh/eYVCK9yNagfD8CMhdTLyKSoDa+bXPy5wZfA+XhOqdHKF/rTsFVN/
	 4oxq4N7id3k1ygq6yffcl+1PSZBC5inW87TjVfXpns69UZVabGtqwJQ1KtdXmypEGYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o5ORSiHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0728B606A33D;
	Wed, 16 Dec 2026 16:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o5ORSiHh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3E11F00936;
	Wed, 16 Dec 2026 16:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438909;
	bh=oE53RznXZyaOJwMlE2a+87u7X/GPs+hAbeGFwQiCeqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o5ORSiHh0AnSZk11xqxwouL+hgVXUSuauq3LCrk5inWVvXw8PnLVn91UkCO6vSnwH
	 TBEcRGebfUNG7SkEFzKtNWHM4/zp0lNdnDNxcWn73CmjeqK4r2j0puglB3p7H1JJmb
	 +GoMVaMgHZZpq+9fTOJnOH00ITGaEySRBiTDUR44=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paul Cercueil <paul@crapouillou.net>,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 6.18 509/986] pinctrl: ingenic: Fix hardware dual-edge interrupts on X1600
Date: Wed, 16 Dec 2026 15:46:08 +0100
Message-ID: <20261216145341.200904006@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -3596,7 +3596,8 @@ static void irq_set_type(struct ingenic_
 
 	switch (type) {
 	case IRQ_TYPE_EDGE_BOTH:
-		val1 = val2 = false;
+		val1 = false;
+		val2 = is_soc_or_above(jzgc->jzpc, ID_X1600);
 		val3 = true;
 		break;
 	case IRQ_TYPE_EDGE_RISING:
@@ -3630,15 +3631,13 @@ static void irq_set_type(struct ingenic_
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
@@ -3713,7 +3712,7 @@ static void ingenic_gpio_irq_ack(struct
 	bool high;
 
 	if ((irqd_get_trigger_type(irqd) == IRQ_TYPE_EDGE_BOTH) &&
-	    !is_soc_or_above(jzgc->jzpc, ID_X2000)) {
+	    !is_soc_or_above(jzgc->jzpc, ID_X1600)) {
 		/*
 		 * Switch to an interrupt for the opposite edge to the one that
 		 * triggered the interrupt being ACKed.
@@ -3753,7 +3752,7 @@ static int ingenic_gpio_irq_set_type(str
 		irq_set_handler_locked(irqd, handle_bad_irq);
 	}
 
-	if ((type == IRQ_TYPE_EDGE_BOTH) && !is_soc_or_above(jzgc->jzpc, ID_X2000)) {
+	if (type == IRQ_TYPE_EDGE_BOTH && !is_soc_or_above(jzgc->jzpc, ID_X1600)) {
 		/*
 		 * The hardware does not support interrupts on both edges. The
 		 * best we can do is to set up a single-edge interrupt and then


