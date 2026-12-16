Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445291;
	b=OeD/yLx17dDqzpPRlMp7+PdgDBuxprUgucu6Mkpx1f1JZ/4SFsKyFJFw70v7ueLuTEgg
	 P+YUXGSTzzF0LZl+24zVMS3yLcYn7J3W5WZgn4/yvYHK2ScNI6Bpg9CPVD9Pnt/gL952b
	 5iDjlo29MJtfawubj7rxTQYMuNAinS3fGVrXdEyAb1bIOtsSGUzEX4MV/LVdh+S3iVCiy
	 cV8F8gqDPClvwUC0dzO86Q8kW3MkgZZ1rcuZ9vEz6jnuO1Lvo1DrWuok/fzFs2Ak4HAM7
	 yB0NsTdQDGkeI8QYTm0LJI+v9qxIM+v7hiuxtrXFNJG9IVE+o1/BTuze/TDucfn2UEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+yTfoGNvY3a+UnbTusNNmL2V/42iv8pleFoEqQ1PRI=;
	b=WmepfTm+FjulWV2ZCCW12Zs+D5Me2fDXKR3Y6XQTbVXgaGVcYjMqlJwhbeplp6NThobz
	 9JBvgx4jaPHt8sZia2xszq0vyjfFOj/MaS8QbvhwkoCr/l9QhCKZlVPWdOD+80Zj32fXn
	 V2Ts7fXQCfspgklDoD39VRTlCg2ArBzTPZHd5JdEeZEYWAYeEIv+2obFx/0MauQ8fevGm
	 Zwhq+ZMLjhU+a7U/wcJYRmcYaK8S2+5ZBTPS1bUGIX3YASWM64QJUo3eaCJPRng3U+zMo
	 44Kqov8JW2TJolPKqzWQmQmzA2qbFuj9wsgqnqtzjXDrlYxhYaf2ofhXikFTQ5LDtTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="v/RBDHJO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C89606A31D;
	Wed, 16 Dec 2026 18:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v/RBDHJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5EE1F0156A;
	Wed, 16 Dec 2026 18:21:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445291;
	bh=O+yTfoGNvY3a+UnbTusNNmL2V/42iv8pleFoEqQ1PRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v/RBDHJO5vhaCWQppcZh5vOy3CZW88XOuqqsz7mYZLqDen9uBQeSQf24BtTj3PuLl
	 DQ4+IwG7VMNbSRSislbn7nEs8S/qzyr8SgKwkmeeUhi9gBVWQs3lGLFUoaHLyFwmSv
	 2wU92gTTdkHpoJvcYQrbtR8NdD7T1tMoOHpWaslg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 360/540] gpio: mxc: Register syscore callbacks after the platform driver
Date: Wed, 16 Dec 2026 15:50:17 +0100
Message-ID: <20261216145256.261040942@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Retained the older register_syscore_ops() API. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mxc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mxc.c b/drivers/gpio/gpio-mxc.c
index 97186bce32bba..ebd8f7bf06e46 100644
--- a/drivers/gpio/gpio-mxc.c
+++ b/drivers/gpio/gpio-mxc.c
@@ -649,9 +649,14 @@ static struct platform_driver mxc_gpio_driver = {
 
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



