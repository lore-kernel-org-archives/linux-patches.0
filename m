Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436945;
	b=lJsvKU1nxdY2dac7QdBSxmRDGMigdPFBtvUiGw8n3LBloQQyQNw1QM6i4vMx5uNwQEhh
	 VbPwsEaUGyyizyl+5C1cdzvnYiaxEXA8s6oY7nvj8owO8TNFOuuCfwJFfpY3msHyrjDOq
	 BV5peGarnqqG16q/mI0jUkzi5P1jUecjATp6DPstB2DIMRyYNPHeplzgmsn0JIrojUxTY
	 ZbI2CT5AwmJBIUFP5oKc3PoZU3Haf/919ZRGq0AGENy2TMKiW2Ro8gfjZMLLJ8pj9+V8B
	 nDyg0AQwQ+wK7FZBrZrNJZTSLiSS7vwNiczopjdbh09f1zdNOSa99b3WfTnw9Jfod5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sYl3DbTI8AI6iMo9Uqq15ePskMAvhLTH+H29GVuDYCU=;
	b=bs2SdpSCIztc6mYju4eXcX822NxzjS+rAkf5rhitAVHWmEGMi6+b4CbWdhJ3hspnu99y
	 PHzSHW5VbDaiu1eiX3kKY9MS2/LgleiFTfV4MGqYm/MVfOkT42D/JdgfKwPluP51ian+y
	 8PAmgX2f6xXLp+Pt3oDxPv3nUc5U/X/GocrIB9dK7kUr21zyRWrqgINuOi5eHLB2EnPJs
	 6p658Ja0ogYXU2G8HIMqLgdKzLaXqtv5lxHJJmN5Fmdxq7O4nqKYsXc0x1yhFCKEPg7X3
	 lOH12GDKfxttRJ2EhlyhuUEW9FjVSD54vTuJatZna9ihHQQvltvmSzrYhgLIyLgkKfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cKoR7UPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E9F606A31D;
	Wed, 16 Dec 2026 16:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cKoR7UPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1AB1F00936;
	Wed, 16 Dec 2026 16:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436945;
	bh=sYl3DbTI8AI6iMo9Uqq15ePskMAvhLTH+H29GVuDYCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cKoR7UPUAM+PaMHddO0YTIxgGh35yYMTv37I9MSAKdpYdarQCcGERuVICistMofcq
	 rjpBxLwW69FZQg1ccq6nhAVM3IsBoKSOp7lm6o7Amyali1LO/84oHursVYMdf2N4aE
	 5X3Ag4Qh1+eCgZh2ZJqrNr879oeGzVb0VlEp0ONI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 115/986] gpio: mxs: Fix potential stale handler on probe failure
Date: Wed, 16 Dec 2026 15:39:34 +0100
Message-ID: <20261216145332.369250245@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 5635694bf9f44..070006efa171b 100644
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



