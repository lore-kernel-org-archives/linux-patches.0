Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435926;
	b=qdJC499WBfPchBLhDV5bSZGBOpguqh3cUqHzyWluLWiJpEr6B7NFdXn/e0XCjQ8TIxqD
	 7KslIj8NxAPkBZ0PO8KBlK9BVa4/hpdGfOH6XF9ipj1mqqmR8/En2ozkqWqB1wW+p6geU
	 s1nIFRZaOUSSgIn/2fSc7JVIpnJm7N9M4pk+xNUAG5TPiqkdG6fpgaqXTdqMJjLcbu7mI
	 uSkelZ+YQ9cRZSJi8AoPqKV7llmtoFOm+X5lNeadeDmoo7SthQgRY7RnUBXMz/3AvKbo4
	 wEMfBNg/sDSlZE5oJyyMB0+U5rFUAZ2RwYVp9r6JRE14BLNLFPrvnE58Yaq5wA/hl5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IFwBDlEzcoHho4LlQQBXEsAxrrdUNuCNhuxuw2d8K8Q=;
	b=bqxsuN0CehO5PvGHPGJe8motG17Jin3qrsYahbCGEarcOFRkPkxop5Ysua/8sKg7vd3u
	 9P1gl4FzRO9JmIYm1NjGGHzxZWutvQDi8KlT8KApc5ga3BKG2GhzCejvBJcZkxwlOFgB/
	 EEnPpp4lqwI31Y1EaLAmQYq6bmpDTqLXpzm8yRJnddMHfj4HBZoQSgBPy28GhHyYK4pj5
	 mTki6zwQ3daU+W4uKgGCqLfhdQe9BRM3Sms7eOxVdvEz3D+On09dtdr55BddslpFmZSdf
	 7l6I31BzLIZmUXu10tvGFIXkPn1Q7SssPF1qTOmgn0CLiy7V/WsMJTFm3ppHU1wLMkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dAGhvWEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6487C606A331;
	Wed, 16 Dec 2026 15:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dAGhvWEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B7D1F01567;
	Wed, 16 Dec 2026 15:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435926;
	bh=IFwBDlEzcoHho4LlQQBXEsAxrrdUNuCNhuxuw2d8K8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dAGhvWENUfBerRgJ8Rad6Gc8UY7CKlctSmoX3CaAxluN6KmI7KcZBoGuKTYedqtdy
	 Bf1PGg2UFIy4rH1KipRkdUekHnQOrCyuEYrcCgXBW+viqP4m9KUMZxeHDLZ9N5ZMAn
	 EFwQKVBjO/niO6/US87hhmak5naQLBcC+UVkLD50=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0874/1124] Input: mt6779-keypad - enable keypad clock before programming registers
Date: Wed, 16 Dec 2026 15:50:15 +0100
Message-ID: <20261216145404.714208070@linuxfoundation.org>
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


