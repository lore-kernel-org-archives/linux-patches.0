Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433546;
	b=WFI/D0WRC5ylqNAL/6NsWf+voNfRZywlmMLfBUPmFH78PmTTaYGq9+s7IlZe+yvYnRiV
	 hUbXvIVdaXrih5E1b0z7KUCGG4mr9DOuEAKQ39HDrZIfnDtE3E8N4EXFB19uK22OqerNg
	 cDR8GInRgaDpJ5LYYFBqX9hce8/k5L9L2Q1qlK7P1u7S4aw3DU9tHKSdDxnM3fWZiIJxu
	 xMpR2MRmgvxI0SP+Iib8Usavnti0vCJbuj4+3+TfZYLux5hUCooVImS93JziIJhHoRsfU
	 rmVgbmhAh48d/5UX2w2Tk7qUWk88YKNahLxLA0EPpwdRf2PgCBFd1dIhaqM9I1fhS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vndoJ9iPJn5u0/5+mc5QAb0GEoSMrtBDUwiyUNrhd4M=;
	b=SaVTuAxr66u/F2TcBHUXfnzMUiPTH+dhMf3+Zh6CLkKQO+kW058CMzcbsT6xxPj3EBUf
	 scLEKPrUqIVkkuc4c1VwoE2EjPkIcJFWrUEvKPUh/eMUiNmVXPUotXaibe/BzmsGtyvwX
	 2lxyubmNxcvTuNxmbDlz4HFCTO1NFaXDDtYgDtrXBJvSm3MoAScGmqK7AiakaDDIW/o+Y
	 rK5oRWi4YA3UBx0j6IisR8FE+NenVCdcvxZzSxxSkMlzaUNv2iNSdSEC3d5dj8cw2yP5O
	 wmaAR0efoT1pmuCEYABxiUawaP3uXkkeecnE+1ryNElRjZI5AF6sGemqHfxVc8082cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=spIAuaoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A0C606A31D;
	Wed, 16 Dec 2026 15:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=spIAuaoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690931F00936;
	Wed, 16 Dec 2026 15:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433545;
	bh=vndoJ9iPJn5u0/5+mc5QAb0GEoSMrtBDUwiyUNrhd4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=spIAuaoLdo2d9P553JNPuokueTjVeTIaxWXLu6+zEXiV8vrYhFVCSsmWdgG+ico1T
	 SLEPUEZSmpilyUDrlAUHXWnjSN+sCbDUvbfH0SE9icjvsbJwgwX4ABqJJ4sSgsV5ss
	 uEMYsZ6XXDqUshZN9mYVZVGuV/+h7Yo3hGl0uBL4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saad Anjum <saadanjum239@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0202/1124] pinctrl: mediatek: common-v2: Fix of_iomap() error check
Date: Wed, 16 Dec 2026 15:39:03 +0100
Message-ID: <20261216145347.589562554@linuxfoundation.org>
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
index faa6dbf0f6356..bf9d20b592133 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c
@@ -398,8 +398,8 @@ int mtk_build_eint(struct mtk_pinctrl *hw, struct platform_device *pdev)
 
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



