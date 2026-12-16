Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442043;
	b=0bYH4TMBaLtgDAAADHiQ36/X6rlL4BKUfLah9R6Tnt/96hzcY3kPzFDY20JHRu4Zyvc7
	 8tg7iQz3UNY5tQ14XhTJ0jMCj8zsCxJ2Pch1ECxxxjMvcV6mcj/tzmwJic8VB66kL0Xs0
	 90/ClMNmXaGMljUG6db7R/ccrtqxA+UrQGO4K65lZnZ7wXZHtxmuEYHmvXTMxlZD2Zujk
	 PqS1H+KoDHxp2fe5iMm9Eyqe8UXk+LNYbgNblmUNlgEUAXK7OnQdCu1TDBT6imE7n2dOg
	 aVQZX//ZU3OPi02/KdWX9tqWfEW70FclCi+4fKAwGPvEBXY+9QHP26aMr/k/v6hWiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGwCAaZ8PHOeAeAnwKBtgm4ruL3B+RMOci/oq69kO3M=;
	b=dMenxQc5wAQgiATfcCAbVuvlQ5PpxG5zw/5YXVgNqmQW/07iT85W//4EcfjyHt/aSbxA
	 El20H3RCpKgvK/rCI3p6XvWuQoub9chFfQFYfu0wei6mufFCBlQlBLkyfSAHWMMuARyWW
	 RCSTI4tAfuAT8g+NBqGdzA/wcAQDeRYJzpBqt9SZB8wKJxZFvL9SYkYYtKVCiJhRK2YMP
	 kOUkW7rZ/xie97YU1weCNyAyItw3q1KgZKUTBz3E2m0PExex7NXWydOEBRRqljCm6trMS
	 ZKjKygauYRIA5+SXZmWjE6QknssMTpcuFhbydoGH8PL76anU4WQCOM1qiqUr0aGB9Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KZaMwShG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F3F606A31D;
	Wed, 16 Dec 2026 17:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KZaMwShG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C49AA1F00936;
	Wed, 16 Dec 2026 17:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442043;
	bh=NGwCAaZ8PHOeAeAnwKBtgm4ruL3B+RMOci/oq69kO3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KZaMwShGbY00spnbKDjA7JpR4foBd6nT4ciiCTZDBOb9rIqXeK//onJa2NYv2G/Ov
	 udHlGNAmRmnO4CWQrGLgDkaXJXZIS4RBNMvpFHm+nlpHyhSkTB6FstgDgZ1xzKIkgd
	 WaefYSMc+JjFNjBp4Agp/7vDg2VSNt/iMGwJ8u/I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 641/747] Input: mt6779-keypad - enable keypad clock before programming registers
Date: Wed, 16 Dec 2026 15:51:51 +0100
Message-ID: <20261216145322.770429837@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Lee Jones <lee@kernel.org>

commit 5ceb392b2f932617960eca362c7d1aeceddc4f37 upstream.

mt6779_keypad_pdrv_probe() writes the debounce and matrix selection
registers over MMIO before acquiring and enabling the "kpd" clock via
devm_clk_get_enabled().

When the keypad clock is gated off at boot or its clock provider defers
probe, accessing unclocked keypad MMIO registers can trigger a bus abort
or silently drop the configuration writes.

Acquire and enable the "kpd" clock before accessing the keypad
registers.

Fixes: f28af984e771 ("Input: mt6779-keypad - add MediaTek keypad driver")
Closes: https://sashiko.dev/#/bug/linux-fc15622a-407a-48b2-88db-195cdb311dbf
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-9-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/mt6779-keypad.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/input/keyboard/mt6779-keypad.c
+++ b/drivers/input/keyboard/mt6779-keypad.c
@@ -195,6 +195,10 @@ static int mt6779_keypad_pdrv_probe(stru
 
 	input_set_capability(keypad->input_dev, EV_MSC, MSC_SCAN);
 
+	keypad->clk = devm_clk_get_enabled(&pdev->dev, "kpd");
+	if (IS_ERR(keypad->clk))
+		return PTR_ERR(keypad->clk);
+
 	regmap_write(keypad->regmap, MTK_KPD_DEBOUNCE,
 		     (debounce * (1 << 5)) & MTK_KPD_DEBOUNCE_MASK);
 
@@ -208,10 +212,6 @@ static int mt6779_keypad_pdrv_probe(stru
 	regmap_update_bits(keypad->regmap, MTK_KPD_SEL, MTK_KPD_SEL_COL,
 			   MTK_KPD_SEL_COLMASK(keypad->n_cols));
 
-	keypad->clk = devm_clk_get_enabled(&pdev->dev, "kpd");
-	if (IS_ERR(keypad->clk))
-		return PTR_ERR(keypad->clk);
-
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;


