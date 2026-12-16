Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443441;
	b=CYzplkQNXSjmoyAeFCc5JCT93G5n97AtizhgtOqZG9f8zHIeaRi+L2m6/MZ5PpPcvitC
	 mOF6PIbEYzvHcG7tHOfFiXlIYONcdJvgYNQo/o9p+dFMLvG+uit2lK6tP14fF3BRxAGj0
	 3SFqcrLmKhFBLMYcWb4BWJ30mgpnIv9QkyY2ILEzlgQ1R1je5wXvv4f46/6xwDYr99fdb
	 i37VMqUXcy1D/Z/13w4zqtgnXDWYR5IpLyrRo5kzTZKYADPxfgkwnPRWEtcUgK7cHdmbW
	 mDIajVGOUvkJlMRhANk0sW/MGgrx5pQtjCEG74XSPh1NFqrlmKRpJOp9A6TjXHluHCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PnZzzvKDqi0qVT+px0qDjsmIbrTYguo8NetHej9qHlw=;
	b=oqvylAoXmK/3Ky+HUkBylzH3NjqdsQc4aA1f4MX/9N3U7UMRFJ29NBI4QC6jKNKRDKv5
	 qWxEgobqnb/YMYjLtPAW1WL5B9AVDD6SHkxYOBuNITHisZqgVTLq79HF50VckELSFL+OH
	 BFfL6DjWuu/cuOrWWf86bFO0hs+81je9bsGtuqoL9d8R0E/yje4v/c/jXbTT3jW1SH2GO
	 Kv38Dr5KKxehbal0AGx1Jmwbvi5dPGxl+3SFvJWlKt/BHSxS4Ylscxzj+ZH0d33FT4crM
	 Rt5Yo1CRzztIoEeJS4BtRlOYqHLSRGNC/6DcEs9k8Tp9lnQh0tEA6yCt8Q3FRPbc2+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XJDyWNgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70D4606A320;
	Wed, 16 Dec 2026 17:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XJDyWNgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314091F00936;
	Wed, 16 Dec 2026 17:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443441;
	bh=PnZzzvKDqi0qVT+px0qDjsmIbrTYguo8NetHej9qHlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XJDyWNgH/ezy7pAYD2UXl/c/WzwzEfrIaIHyQBZZS6asjXzThhXRw2R3jYYyoFVJw
	 3XWFwjjjAi87lxslhby3ZULp7yr//e8mZg9tK+iOYrfna9GxpWRbMmDlUX9XHkxKXa
	 JNy48NsEjuWm+G688mLiqNNQmdtZarGY2fCS2p1g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 387/631] gpio: mxc: Register syscore callbacks after the platform driver
Date: Wed, 16 Dec 2026 15:49:23 +0100
Message-ID: <20261216145304.324684752@linuxfoundation.org>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 409a09dd6990f2b97871045a86b2f0cf2ea29b7b ]

If platform driver registration fails, module initialization returns an
error with the syscore callbacks still registered. Register the
callbacks only after the driver has been registered successfully.

This issue was found by our static analysis tool under development.

Fixes: 1a5287a3dbc3 ("gpio: mxc: move gpio noirq suspend/resume to syscore phase")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Link: https://patch.msgid.link/20261127113331.390479-1-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Replaced register_syscore(&mxc_gpio_syscore) with register_syscore_ops(&mxc_gpio_syscore_ops). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mxc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mxc.c b/drivers/gpio/gpio-mxc.c
index 7290e78688961..1f6335404c117 100644
--- a/drivers/gpio/gpio-mxc.c
+++ b/drivers/gpio/gpio-mxc.c
@@ -715,9 +715,14 @@ static struct platform_driver mxc_gpio_driver = {
 
 static int __init gpio_mxc_init(void)
 {
-	register_syscore_ops(&mxc_gpio_syscore_ops);
+	int ret;
 
-	return platform_driver_register(&mxc_gpio_driver);
+	ret = platform_driver_register(&mxc_gpio_driver);
+	if (ret)
+		return ret;
+
+	register_syscore_ops(&mxc_gpio_syscore_ops);
+	return 0;
 }
 subsys_initcall(gpio_mxc_init);
 
-- 
2.53.0



