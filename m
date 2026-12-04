Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380005;
	b=fuh8H6cz52o6dotp0AGGp0U7eJjBrje7QO9jQH7XKLyJbfHr7D5sjo0nULvtApV7eq3K
	 hp1+TXL9LhWluFRZHXRjjNgvFi6L93IbGp55c1KH6lSa7V+udmNbpcQSq+suPrWyuIw2U
	 DwPUbWkZObJ5nWqFPL4WpHSTmBI6rlKHCz6GIX1n3aRhEEdD0XUtC8OjosgZwEoMqhhcK
	 xaw95ohtSr3UPOazR6HG7oounRb9BaC/GUKIyoCPIlxxxQdVyttp83zdnIezFSMGJWk++
	 q45X3bkbVM82x3+uP5cGnTInOuChUs4wplenk9SP2K7q/7/bIZQJ/kCSQGwIVvGDWow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CST0On1JLvDfyqoEgREjGbV9N5ccztwLaLIbjOc2Rxw=;
	b=gsOES8t+lXFSRHXYhwZ8hkgdtFmrsUQSdZ8z6nmY9xFcSzFJratu4iQsfWfhN6XDWZuK
	 l+IcZxafbKm4l9FIfJN6RjTw7Gkmyhd9DEE38HYe9i1XZUDHiuzQclMlsnGEF57uuD/PD
	 N8bYV2EhIzGa5sBNHFg1J8YBGZiTyJ3/SLycd9x9PMpTaUVMqSJNQwkCVj9YremM4ktCF
	 RilEYlriPqFxbPV3dv1SQd7FOXRntn9JIFagejD5DRIlrMmR4Kb0SPqUs8lUpm6n9U5tc
	 +6YWqaGcIUs9e5xnRuAr4/gDIqciwZpyMU6aUWOc4HUXQXj3LTW2c1HlqGCbzKg4niA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eVorYevy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3088F606A322;
	Fri,  4 Dec 2026 10:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eVorYevy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5C01F000C2;
	Fri,  4 Dec 2026 10:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380005;
	bh=CST0On1JLvDfyqoEgREjGbV9N5ccztwLaLIbjOc2Rxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eVorYevyUpY2oS4ORrX4yxhTXtni1QgaNEnRxwq2vLFX+YK21KhowxiU7YP0pryJ+
	 N+KbwmWA+dMExJI7zozeGee47uMVKSZI7PHcBVEdLNAJjOdF/vH3TauFmrJaMMOABd
	 +NR/X8okOG3CnztP7a8HX24qF7/e0BekEMxKVYTE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 085/742] phy: PHY_GOOGLE_USB should depend on ARCH_GOOGLE
Date: Fri,  4 Dec 2026 18:59:09 +0900
Message-ID: <20261204100637.366988730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

[ Upstream commit 518d5bc7a636696969e3f4a7f9c66483e4f35e1e ]

The Google Tensor SoC USB PHY is only present on Google Tensor G5
(Laguna) SoCs.  Hence add a dependency on ARCH_GOOGLE, to prevent asking
the user about this driver when configuring a kernel without Google
Tensor SoC support.

Fixes: cbce66669c82ee9a ("phy: Add Google Tensor SoC USB PHY driver")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/90a172c2980073a09b4f01c21a251c3d0d2d6fe5.1792499240.git.geert+renesas@glider.be
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/Kconfig b/drivers/phy/Kconfig
index 19f3b7d12b7d4..d142e16bb1562 100644
--- a/drivers/phy/Kconfig
+++ b/drivers/phy/Kconfig
@@ -93,6 +93,7 @@ config PHY_ECONET_PCIE
 
 config PHY_GOOGLE_USB
 	tristate "Google Tensor SoC USB PHY driver"
+	depends on ARCH_GOOGLE || COMPILE_TEST
 	select GENERIC_PHY
 	depends on TYPEC
 	help
-- 
2.53.0



