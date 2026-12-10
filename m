Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914343;
	b=EPx6cZ4fmQTi84u2wjCk+q2SgCjPklYw8oeZKJZ6bFTZUw8I7sh3YonC4+s1KHezVPvC
	 jQ3VMdY2buNmBpHd0NAXkp9m96QlSNgBuUCQmU6MkDX/EOFuTaFrd3rrOKQzqDV7A7/B4
	 c29SgLZGul/K9HNo5rv87yGeuz9kW6he5zY1QSGx8NJEpCnAN2XC140Dm6ysy79cZ7Drj
	 Wi/4jMAC8MA4dTQFJecfgTr2OSkO8EBthkXdzjSVK0tnzUMLvsDWtG/tV8n2FWcn6wHDE
	 AhrlA7vTTdAmzf2z/yOwJ/K9YP1NuVXNLgUkhqbgJoyfK5H1iryPQM9m5/TAlZbZIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=94DVXMfO6Xs3IhQ5sxi6Z3+wstotkljEeg0fNvAkOJg=;
	b=k7f6IBegz9jGiPepzKSAJe9Jp0zEF3fQlSC6Jv7CTiKmW3jBYdS5rWhnetCYajyh0oFA
	 mZMM8Z/d1/x5nPUQyB2GX3vPrBtPLDsHO8gRsNi3heoT/bIj0XtET9mpl2ywfvf4RcM1Z
	 leBMYRCEiCHgeBeI9vRKFhSTh352dA8NBsAUAYirL8c/1TaIHmw0WZC9j7vFgheDPTJBy
	 7EFSKdUSLjWMedMZ3grkN3PGFQ0PyeMdKuqSZumtkL4QOCxnn6bdnnhqJpwzrZze/KqSy
	 +FfPOewh3p0/Xu+4cyZ8kTqIsHrH945FHjvOSyHhJB+Rq1jq4m1Bj6wWN54GVjx2zHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B3BGg9OI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C33C606A31A;
	Thu, 10 Dec 2026 14:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B3BGg9OI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0F41F0092B;
	Thu, 10 Dec 2026 14:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914342;
	bh=94DVXMfO6Xs3IhQ5sxi6Z3+wstotkljEeg0fNvAkOJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B3BGg9OIPmvuAavLSDA6MxJHbPV3+1VUEibtjv/8u3+RKG5r8TZNWJJ+NN/0eeUmB
	 lKVvTv/MD6ccpLnMS/IznL3QHnyla3IKeS1MGx1sFVQovdnLY5wxc3O1b0WtRUxZBu
	 3l/a4/HRgvK+PUSh1t5seTUL6UJZO59f4pUU06OY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 235/592] gpio: mxc: Register syscore callbacks after the platform driver
Date: Thu, 10 Dec 2026 14:35:06 +0100
Message-ID: <20261210134038.436892099@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 30e03acbe8596..edfe53854033d 100644
--- a/drivers/gpio/gpio-mxc.c
+++ b/drivers/gpio/gpio-mxc.c
@@ -719,9 +719,14 @@ static struct platform_driver mxc_gpio_driver = {
 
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



