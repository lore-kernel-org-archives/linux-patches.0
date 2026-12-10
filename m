Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912268;
	b=wCswN5kLUEwuCsjjXP6Zoa9G1t/AEAymLKANSPkP92SsrCK1pdtd3sPNmq63OkJVS1gq
	 zJLIyv2XFEo4edAFkYwZ0dTjaJ4W2Q49a9kV60nBAKZMku5DUQiIFsayUQDZXjuVmeLUY
	 bA9U9gN+RA2FHgQiA0bjscL/eFXO/RJUSy9HWSGQAIdgTKfaWf1G80OI+PDsaaxVFE/Lg
	 miqYnjFz2i8Vz8lnbza+2lGd1+6UHNbYgowr0323yxli41N9OSjGO52bdTFtQ+2uWGGQB
	 yCU4uW9pN0aoe1ZnXS//xsi9oUYORGVXz03SuUjq+L/gqOuMzjlLBzWm8hdSlgbZ2Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XBlOtDCf8fJIul/5uI3r7hI2c2wkkbgvK9rLfq3xnn4=;
	b=ErIUdxnwRKB9jhyhX6jGtwYgOmksZFnAVCCWuML+kZ26vdXkIrps3hWtN+ecM0XyRANw
	 CLJNZFU8/Iwp8HAgJKRMy6Vas9vF0xAhHF7Ny+Am1t/MKUORRNl+orZVupUIDIODQ4Kbw
	 T4Gi7d5QwdxIkcL4FhteNmbSnxMt73mTCTssKiBy6bEmVp90ygvY0wFndyqGIQ7TTKgud
	 aSjDxnb7CKjccBlJFM5Q+66UlbDMOLf0nbVXWcqd/rGVaw1+1Z22tsX62pIMU8FWfqQpQ
	 W07Wv7xfxCfJD9Rbga9pe1lnCxo7yfXI7gsvdJLbtAa3toIx06wGETVUf61XS80Dg8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jbZbOHsV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E29606A31A;
	Thu, 10 Dec 2026 14:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jbZbOHsV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536071F00936;
	Thu, 10 Dec 2026 14:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912267;
	bh=XBlOtDCf8fJIul/5uI3r7hI2c2wkkbgvK9rLfq3xnn4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jbZbOHsV0xI7Mn0EyUg0jF4OI5czkP0pr/jeDFnijwvi7KmBC7J8b3IwLgSrOc+DB
	 wufRZ2T74PM3ZBUN24BjvaYhcKQ+Pfb8Imq/SEW/spuowVad7aSe06qzt3lGxHubfM
	 O4M31ezEydcBjMnpQYqmVivZjue1MMZ1h9Fwzl+g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 227/588] gpio: mxc: Register syscore callbacks after the platform driver
Date: Thu, 10 Dec 2026 14:34:59 +0100
Message-ID: <20261210134037.923716916@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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



