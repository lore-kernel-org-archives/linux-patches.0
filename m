Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912217;
	b=I0on9dd8WRdUZNTLAFk+fQgpiys7uSwEopu+gprNNilz9rg5z2r8BNBTvF+3VxvKmvaU
	 1cfnJKL5NBRiNQdNAsvoTygNNHrutG9Rfz8uyq1LrVpXcuvhsNDVkNuMErxGxTQY++3Op
	 EvqQfgWi+OZEcSfszVbO+rVRrLJcBWQVe+J6a6qcy2XyZ0gB34zYIWi+gDUU+ENWQ0AzD
	 2ovGa3qVwn5rzBdL15z/glzGmpBVAEPh3emHj4s2EugfH1r9Zl0SZtWddhVDCpcjuy9S8
	 yycCKniqvDA0ptMfCnDbovgEDCOAp7dyz9YYkcBk8Heo9DsVC5wW0nlNzQY6Wnv4R2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hmkuS7rBXWtSaMp8rTYXtDG29Tpd0jSwmtIGy5O7MzI=;
	b=w4HjEwdkXEpdu5FGoKVrYYzzc0Cnr9q0mwpCk4hmJM6PaPONvMWl3ge98NaK+Rt70pO8
	 iWECyVaFs5U85pB3ERg7UsG0YPfKJkdraaobMMHlEgmjhMP5aDqXpaBD0Fyyf+6Imr3fw
	 kPPqTsaGCKhoiZXT9RkI96xbWLZ53gxo2ITl8mTAZ2obhXXQOs72hDrwl/aoPUG82amQD
	 SvzCOzdY4jX/Jbw/xnB9ahaTe9S8yJmxjVZJZzHLDXIkea+peYNUH4AQzRgC4+BT+a1OW
	 bQxt01nGoGn6vnuMm30tSvfXhBvXZVmOthrWoUP3e/rNKMvsOEBKUtOAobYRsNmE93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xzk11yOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DA8606A31A;
	Thu, 10 Dec 2026 14:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xzk11yOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93711F0092B;
	Thu, 10 Dec 2026 14:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912217;
	bh=hmkuS7rBXWtSaMp8rTYXtDG29Tpd0jSwmtIGy5O7MzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xzk11yOPXL2bnrGPUtzdbK9ZKDAxWIfJesEGwbVLQlYIaRb/LccYbH1+xTZrOiZte
	 EwSV5vISt/P6TVP7LWC1Va5syH+fTyxCh3Wx5kny9nUtrpTQ6auLzDE0hsifIE2TDT
	 QmzSl1PcoNSGhddahBeduUHYJwdIao5WCmq2uT2k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 237/588] gpio: xlp: Unregister the GPIO chip on unbind
Date: Thu, 10 Dec 2026 14:35:09 +0100
Message-ID: <20261210134038.176041550@linuxfoundation.org>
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

[ Upstream commit 00d1323b10c6d34d7b47fd9a9da8026c6f43214c ]

The XLP driver registers its GPIO chip without removing it on unbind.
The GPIO chip and its IRQ parent array are both managed allocations.

Use managed GPIO registration so the chip is removed before its
backing storage is freed.

Fixes: ff7188000679 ("gpio: xlp: GPIO controller for Netlogic XLP SoCs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261128110229.875394-3-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-xlp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-xlp.c b/drivers/gpio/gpio-xlp.c
index aede6324387f4..9921869ef015a 100644
--- a/drivers/gpio/gpio-xlp.c
+++ b/drivers/gpio/gpio-xlp.c
@@ -293,7 +293,7 @@ static int xlp_gpio_probe(struct platform_device *pdev)
 	girq->default_type = IRQ_TYPE_NONE;
 	girq->handler = handle_level_irq;
 
-	err = gpiochip_add_data(gc, priv);
+	err = devm_gpiochip_add_data(&pdev->dev, gc, priv);
 	if (err < 0)
 		return err;
 
-- 
2.53.0



