Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440847;
	b=n9b/OL4UZaY7Sv5NnMruFprOlafjSAq78Yu+p41HkvxS+g04xLEc2xYsHEpdfhxUcOXr
	 WyUak02VMHVwLnSkeIh4g7fBxhGuGXvLzkTDxdv6VXlE1HbxFYB1XBCq865Scl2TXyBaF
	 PmCsGT4dxTDpsY3vFkn6DyJ/jf7CieoudGoxjUoiKcRstc2yKP/WksZyoJPQI+cBeDMgy
	 v7riID7+whVdtmloyVqqCkSRCvYcUlfCFPPNUBtlCB9hHrLpcqpRIj/I27Of2hcY/FnQ+
	 gGnJtdbM4zPOWCwbGCG8f4zXiPRANjeChqWeb/lRh0Ijuui2eLecbEDD3tSnlj2lX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cvl/gp1diZmstiRYPsIL0HupyPTswz/grV9cofopn6g=;
	b=hE1COW1xRLlv25/7J6t8Pn/KIHWR4U8Hn7x+9IuvbbRRSktAvTyd8mosn+nl6+WSKIdF
	 ua9Ek06remWNDZe9++feY8xj0w+aJszh0Yjcbb8DtHAs7U8pcT8Je3tZPRbx5gx1Eim9h
	 QUEbNeREf2lzG6tRplUuXmrYheEiPJnokr9oaeLtQsWfmtwi8bxqQd+ixvd7HSt8Pgryg
	 U4DRMIdeCEu6iSoe2IoDTVoDkOKe8eC5sk7VsZprldHNPIzU9vIsM39c6ahpUPjrUEXwr
	 uahZLJhDlBkCeTkZ9nsCkVSlyG6aJbbTwPJraqn/a4VXbD04zgUXoGHkWZsiREstS7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oK72huqm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBDE606A320;
	Wed, 16 Dec 2026 17:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oK72huqm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21B51F00936;
	Wed, 16 Dec 2026 17:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440847;
	bh=Cvl/gp1diZmstiRYPsIL0HupyPTswz/grV9cofopn6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oK72huqmRAjMFX3WUSUkFtRME+rIy8xiH0+I+iF7ZspSLxIENDlS8mDr31XOREkk2
	 Epni+B3DTuiAjRqUvdZ2EkrqF1EZlfAmwJmHR8ed7F4YQQrfcKoHVBiJrd6mn1VaEi
	 O3Fs85TWsR3Cap9QvkowjF/f21qtIiMvGV5JCQzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saad Anjum <saadanjum239@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 213/747] pinctrl: mediatek: common-v2: Fix of_iomap() error check
Date: Wed, 16 Dec 2026 15:44:43 +0100
Message-ID: <20261216145311.567901643@linuxfoundation.org>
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
index 882733516b45e..c94c567f9bc81 100644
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



