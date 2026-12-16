Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442907;
	b=Y/jeEEnc2u1ZZFxf+inpLt2nTr6AJ9ZaZvpz9xADop66iqMlEk4PlufbJB2WuqXAtXdG
	 yA61l1sV+qgNhh8mLv2uEfdvjudvqtQT9VZ1ujCMLEluaajUItuwxvU3AjOvWfNNL5qTM
	 9EuF+gvyiBcSX+qydkhXI15eW/TR+P7SkPwH4mCTe62aM5UsfhezI6a9QsXWsIxUNiYka
	 PKBUKYfGBHl0xeEdWHq+NJ45BKAEGNZNJxyc8gSVmFpEd8KfLIYV1VMSctOIlWHk4Y1vm
	 EiB5CybB6sJ3831dApsx6CMJO8WLn/ii4n4ixJZXsYiJ6AzEliUgwXs00z1rNZVPftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NAzDUjLi9/KIzZDoyfiQ6Pwz+Yi1FMYeZ4Q5UGClJn8=;
	b=UosKmjy00F3SWf7hG7MZ+1SCsNXirf9bQzDIv+h4Pwy83Gv+FIu6S1FUoY1+ip4FuY80
	 fepnYPZzujSqupLD7jouVjkP1VJrX5rZPAWSYF65wIlw3WWi0rsd6IuRUwyFpTHtvkIj/
	 hd96j93g9cmaoauZR8q2zNID09jfEAcduuckWJk0m2Zaa0euPcRT63Ah0suUq/19ZOB2r
	 0EcHMD99Gi88Jlhe7+xUXrhC7Ri45wvTciXm0Pjrm2iNaBe2IySw8KOQDStocBCRLfWeM
	 keev4UFkeVFYLlN5d2qrqeIsZM/G4xAcW2p9IOKYKC4v5qX7MqCKkvrzJjgfq+rlGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HIC/6EUb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF466606A331;
	Wed, 16 Dec 2026 17:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HIC/6EUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CCBB1F01562;
	Wed, 16 Dec 2026 17:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442906;
	bh=NAzDUjLi9/KIzZDoyfiQ6Pwz+Yi1FMYeZ4Q5UGClJn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HIC/6EUbDYj/s2OjQ1hqc42hZlHzmUXwvr2voOdUlvXrN0U4ABj3OAVHbbyMu0HeL
	 SVsKMOsAH+m/O5kg24mBvoQVkNft0EWOh2yDr/M24NJNlYIOOkg1fVTmGeq2/Vqurt
	 bzCU/3eq/XmGQ9mqOkn061xzaopOvP1wqccztE+M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saad Anjum <saadanjum239@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 165/631] pinctrl: mediatek: common-v2: Fix of_iomap() error check
Date: Wed, 16 Dec 2026 15:45:41 +0100
Message-ID: <20261216145258.525712938@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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



