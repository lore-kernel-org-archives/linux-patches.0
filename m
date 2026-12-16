Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439559;
	b=1wTfh70x4Ar7Au7jrHL1rsPRWhlRNjBOW0L40Z1m4J1zBfpKs17UoDzUhFY8kvlkUz6I
	 PcOW3Ux4nT9iGz8ciqyotao1plakVSTlioy6lRLhkeufTpKMf0qprxaKHQtm1X9gk3g0j
	 2xInQkIoMpv1gv/gpa3KpnvHcrW7RC6am2wlZKaH2burN8V62mVgSWdG5hGeKtKKWAVXx
	 IEsW9EjiqbO36pz+SgM33J+xc8fB3XsOYXk3E4shLIRjiz4qvAbvUCNksDxqcRsrNc6uC
	 cdfHCynn/jV2gojTC6Y5BTtgA7xv2sE3AraKvb3PF466U3dHrf79VRm/PBmAU5DkVYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/Nq0S6mEfpl6IJhuxeYu2mo92FiDyFzJ99bMoL2yio=;
	b=AjgBcilAEcDBjdkp2uh7Wd7Z6sp3E11L30UUYPaBrR1ETxYyyT/sbaaOdj8hs5/fj+3i
	 PXTxkkjZc4ZLfy4H9fR1eBFChaciqemblRv3L31OoN4/6qq8Y065T9jI1ehZ/wkJ09EeC
	 9rcu4Wdvg9PLgzh1zhuXmV4QnuR8pxKZ6a867OVaV3AoAOujBXx5j4GFapDz+qS2i9bEd
	 kb+rXMMg7baFw6NsdNWs2Z5jd5tWFXebuB7LRJexgsqrntJwhpKINa8puYUYabI6CyEZu
	 AVJHkReJA3bZKP2O1zo7d/Zdc4azI6ZHX46RapkHLOy/Py/XZa8Z12hlfy4S5XhlUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MG0WZP6m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBA0606A31D;
	Wed, 16 Dec 2026 16:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MG0WZP6m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C86C1F00936;
	Wed, 16 Dec 2026 16:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439559;
	bh=9/Nq0S6mEfpl6IJhuxeYu2mo92FiDyFzJ99bMoL2yio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MG0WZP6mIy2o05CCjoIi6V/SY2rvV/FKw/CRS1lBetqIXSEuM6STsP/ejNxIDRWzf
	 r3sRCmH3g8tyO7+i1Dn/I5h2nWcZI4ejMeb6ddBox1A9DV0M7SzI5xONFXzZ3PK/op
	 lUSOA2UWAg66tbKvHIuCJsqQIR5r4uWsnVjYQZSs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 740/986] Input: mt6779-keypad - enable keypad clock before programming registers
Date: Wed, 16 Dec 2026 15:49:59 +0100
Message-ID: <20261216145346.651448581@linuxfoundation.org>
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


