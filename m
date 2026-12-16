Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433147;
	b=idnNb+wpninYxQu17nPw/VWlMnuNQnmMf0LvKGyZthx62zQ5XUP8rkzrVrvWaSCBMwLe
	 wHdFrgJKwLxze6whG2r8JOBg4pd7WAP/hDxCUyKpYkdv9PxxggPXiIteolbXBCFeefwsj
	 D21tnPFL8oISucZRj2cfZTw7E7D9weHgzREJJdFsP6zcZ9wf7SUQYlHlEpjk7LhGFTdKT
	 tx/d1NG/lOGWKpObn9fkEDvRbPS5db5hs0hDn7ahtX/H0TPki0IP0AQ5tKFj7sqhD/Fdy
	 Gr1m5w21SP0T09WY/u+J+UM+CBAw2DygtjJk+yNVxaO6ETDVKV8LuE3nqD4AMu2cPIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QGl7bsWqfwIXd3A1ZUeUcqsB0NotBWivONmFAbJZrNM=;
	b=JxoY+XVlbmPrMY9pxfKbgalRgsUquHSj4yH0sqIchx5l82oVNzn0LUlVo2x8wssNo+e0
	 IAfrzSBbCpbO6EgcYAA/drZ179mw0JZBfjUOABXXe0j2AbUe75FzEv5gORjkc79ToFCt8
	 kYOjJp2DOjslPa1bJxoYYnzpmEQXD6iQW/HPbx2gszbG4hNrzzY42J8nTjJjnvveeccfA
	 0o6LzCXijXySl4pEcCkAfsUWvmOT+E7NJViOKyibZuRLYApvEsAttT1/Wnb3Bl5Mjw1qt
	 Zhypw00ydWYvn9K30t5AX6YUKN0mUb0ju0cKpPutQSjAC3Cr+h9zvUHMANPimJ8oqBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dSZAZe27;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F955606A33E;
	Wed, 16 Dec 2026 14:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dSZAZe27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC8BF1F01568;
	Wed, 16 Dec 2026 14:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433147;
	bh=QGl7bsWqfwIXd3A1ZUeUcqsB0NotBWivONmFAbJZrNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSZAZe270wJNsdXkMiUIAwbFibUBilQJqvCLjkc3AbY5cQ+NmiRHmVLzvsdEPoESy
	 BCEB+D2VgsoM9uESu9dAQAaQwYNsFd+zvtuqkEwoaHZxNc6HwTpiQ3ccLjWwPJJaxt
	 6pF72QvVyHq2kKFuBZXEifpykEFPBK3gWyp6NV7w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0101/1124] gpio: mxs: Fix potential stale handler on probe failure
Date: Wed, 16 Dec 2026 15:37:22 +0100
Message-ID: <20261216145345.157289226@linuxfoundation.org>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit a128cbe5598c25039597e476aca8d35b067c6601 ]

The chained handler is installed before GPIO initialization and
registration can fail. Those failures release the port without clearing
the handler, leaving its handler data pointing to freed memory.

Install the handler after the last fallible initialization step.

Fixes: 8d7cf8370d5f ("gpio/mxs: Change gpio-mxs into an upstanding gpio driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261202125246.182994-1-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mxs.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mxs.c b/drivers/gpio/gpio-mxs.c
index 900315aba85ad..4a6d68b4efb98 100644
--- a/drivers/gpio/gpio-mxs.c
+++ b/drivers/gpio/gpio-mxs.c
@@ -317,10 +317,6 @@ static int mxs_gpio_probe(struct platform_device *pdev)
 	if (err < 0)
 		goto out_irqdomain_remove;
 
-	/* setup one handler for each entry */
-	irq_set_chained_handler_and_data(port->irq, mxs_gpio_irq_handler,
-					 port);
-
 	config = (struct gpio_generic_chip_config) {
 		.dev = &pdev->dev,
 		.sz = 4,
@@ -342,6 +338,10 @@ static int mxs_gpio_probe(struct platform_device *pdev)
 	if (err)
 		goto out_irqdomain_remove;
 
+	/* setup one handler for each entry */
+	irq_set_chained_handler_and_data(port->irq, mxs_gpio_irq_handler,
+					 port);
+
 	return 0;
 
 out_irqdomain_remove:
-- 
2.53.0



