Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910823;
	b=Gel517LUr0LpaJvmh7dg+S3F3qEQ8p4QV6XHlq/1SR3LBxcdXOHr9DbTr3Uc/P/iqr3v
	 z7jzZqqSOdAP8mk7V/ccoOYhmdy2EXxBNzRQBLbT/tvqK+jk4CXxboNEWS/14XtWaahBR
	 QzqLM7GQwZFp98yFvIjCOydrEq715cL+0VGH3LHxhCWimT9IFaz44yx2KUgQBMoKXAFOC
	 sjuToL3DyKnLkn2rPJgptcBM7Ov4hHp50WISpyBKjahDQCSYnaT8Nh+bPOD+4/OneKQZd
	 /XpsbbEEWahhuJ7ax8sQBrvotEERfUniogJKl5a5ARffg3DIuWeFw8iNLhobtfqgv5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fm+4+gaxygL9/Ao22kOwcCF6qFmiAgOSuOJLdzYJ9Pw=;
	b=ZFYmDkfLAh6JH9LEXDn5rjmfBueK2d1x16p8yQ0mRxnvZuLH6YK5RdDhkzoqd1ITggfg
	 GRvRhVQxW9e1KQzgwDwGFF0gpTTBJlBmudWPKqFD0499kAx2CbJwoG2ewyA81nlUFQuX7
	 1I3TinNJ7xV4nmELmoqzLlp3qeXJepr2arbwzLcxo+ctXXG9GtuJU82CmdC4TWGq8uKj6
	 fqgD58trPQtaPZPqVUGijB4zF/JPdyx9300TsLo3z3UrRGEiVSS05Ye8DCr58RYvYvEhl
	 qpcqggBhxDiPrFZ2VQv32Mzf45LwPTDtTLhmb6RQT7F6TN43CIxSNVqqHKfco7TdkFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pt2nFUUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546CA606A335;
	Thu, 10 Dec 2026 13:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pt2nFUUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB311F00A06;
	Thu, 10 Dec 2026 13:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910823;
	bh=fm+4+gaxygL9/Ao22kOwcCF6qFmiAgOSuOJLdzYJ9Pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pt2nFUUDOJn5OUr+vBbMT7W/RI9nnISAumPjuNgwVcowNbqLxS4yGPgRaGHgrijbr
	 OouxYtXGF7jIBEumvf9Hc3IW6/zFXLPRrsMTNwcySS4WC+afX2MmeXrJ8lYiI9c6fF
	 Vbr8wLVMC1+J2zVv13JzGToDB99br0KtnBeMbW0w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 250/509] gpio: mxc: Register syscore callbacks after the platform driver
Date: Thu, 10 Dec 2026 14:36:37 +0100
Message-ID: <20261210134029.997838076@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mxc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mxc.c b/drivers/gpio/gpio-mxc.c
index 32ded7b548fb7..3ca07b981329c 100644
--- a/drivers/gpio/gpio-mxc.c
+++ b/drivers/gpio/gpio-mxc.c
@@ -738,9 +738,14 @@ static struct platform_driver mxc_gpio_driver = {
 
 static int __init gpio_mxc_init(void)
 {
-	register_syscore(&mxc_gpio_syscore);
+	int ret;
 
-	return platform_driver_register(&mxc_gpio_driver);
+	ret = platform_driver_register(&mxc_gpio_driver);
+	if (ret)
+		return ret;
+
+	register_syscore(&mxc_gpio_syscore);
+	return 0;
 }
 subsys_initcall(gpio_mxc_init);
 
-- 
2.53.0



