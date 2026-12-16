Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438029;
	b=M85tGIT3FSs6HafQ/XGxMREOIkBETgUNgiD8R9X0M3UKIK0YFYZirWHLXyg/Yu5qZC+q
	 cpoRiWBMW9/F9e2n4Vo0TQhTAUnBzci2xJ1iONnvlH7EryDs+Z3WFElq3KFaBVS1aN9PA
	 6R18MT2GM2K1Pde3/D1FHTUHjVILdSlJFRaszVxMXFkRaQ5Qwuy9ClK0gCbdyTKmm2fA9
	 3EgDcwGMe0w4fGubLy9pmhd2QG9+uF4Txy/pmX/UjTcxs9m/Xu9n3ivvomYtCYCujTNN/
	 3H0nC6beMkPsth3sGktLSyyamVQVPUURSiiDeEeid2Me2aIuTePUJtzhfK7ZfzH6znw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2BJSayrSr7AjXeuuotknyL+6FpZ0NaevkiM2CH1nMM=;
	b=qEFH11mmkV8mCLR2L8QN2AvZA8kIOG7nWXLtiQdhO6g3IyPTGkSTR0e0ktmv0Le8XCGR
	 DTHjZ20FvbDMlxiDxkeInbraUwiDfC3GatHaVygLSb8ZpnSa1hMx+3+08+4iO6L+2xREX
	 DiW/zvzr4SLcZXRo6+X+jW7G5RfLed0CWumJIeQxbXxaeKWxUG4TxIdplpTj2Y6PSlQmS
	 q+arw/b+x+/Cas9LtFUYApwe1f7836lfJBovn1GNv7r12IfCI1gOgcbstdBs98FN4przi
	 J7ZYEDZKWTVGuIkuZHHPIAzkCQnIZEuAHej5ssX66419HHd1KDDyNhogLlM3TbVhqAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKGJgrI3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0600A606A321;
	Wed, 16 Dec 2026 16:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKGJgrI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24AC51F00936;
	Wed, 16 Dec 2026 16:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438028;
	bh=H2BJSayrSr7AjXeuuotknyL+6FpZ0NaevkiM2CH1nMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tKGJgrI3/rM242fj4R0zHCIBvAIYziseQRzLMPDZIzkQa4U3BwnXH+bq2nTPFoOuL
	 6eC1CSjA1C7MzaOQBhBdFGl2shnmaSLf0/m4h66nJm3gstTfGGq0U8D4wQplVU4t8O
	 e5kgcGii+ljGzjT5Spwx76Bk7u7ipDFj/K0/9bWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saad Anjum <saadanjum239@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 197/986] pinctrl: mediatek: common-v2: Fix of_iomap() error check
Date: Wed, 16 Dec 2026 15:40:56 +0100
Message-ID: <20261216145334.206270084@linuxfoundation.org>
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

From: Saad Anjum <saadanjum239@gmail.com>

[ Upstream commit 784118478160751016b3bc437d009890fa20f3f7 ]

of_iomap() returns NULL on failure, never an error pointer, so the
IS_ERR() check in mtk_build_eint() can never be true. The check was
carried over from the previous devm_platform_ioremap_resource_byname()
call, which does return an error pointer, when the EINT registers were
switched to being mapped with of_iomap() to support multiple bases.

If mapping one of the EINT register ranges fails, for example because
the device tree node lists more "reg-names" than "reg" entries so that
of_address_to_resource() fails, or because ioremap() itself fails, the
NULL pointer is stored in hw->eint->base[] and probing continues.
mtk_eint_do_init() then calls mtk_eint_hw_init(), which writes to
eint->base[i] + regs->dom_en, causing a NULL pointer dereference
instead of a clean probe failure.

Check for NULL and return -ENOMEM instead. The existing error path
already skips NULL entries when unmapping, so any ranges mapped before
the failure are still released.

Fixes: 3ef9f710efcb ("pinctrl: mediatek: Add EINT support for multiple addresses")
Signed-off-by: Saad Anjum <saadanjum239@gmail.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c b/drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c
index 4918d38abfc29..31505d2e882db 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c
@@ -397,8 +397,8 @@ int mtk_build_eint(struct mtk_pinctrl *hw, struct platform_device *pdev)
 
 	for (i = hw->soc->nbase_names, j = 0; i < count_reg_names; i++, j++) {
 		hw->eint->base[j] = of_iomap(np, i);
-		if (IS_ERR(hw->eint->base[j])) {
-			ret = PTR_ERR(hw->eint->base[j]);
+		if (!hw->eint->base[j]) {
+			ret = -ENOMEM;
 			goto err_free_eint;
 		}
 	}
-- 
2.53.0



