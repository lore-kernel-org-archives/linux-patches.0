Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912215;
	b=nnOumF8teZP+bVl+m+YKs4ern82djIDkkIIFbM0ACa9rGweV4ayLt9K0/F28kzK8StOY
	 rkPIbRCoBKznyZV83GDmuMs7rWW9TwMnIcvt+RnKwydvDwJIzbs8Tx82ANtnli/dKNp14
	 FVTTkauG1GrOwYB2GDMeZiImkBb1bUlF5pDsnnJavAxX/fC3lfY7r8AVdvE0PEvMQGTiM
	 LdtbLLarL83lWlrmmbqQP6vbRxjp1iNhDHOnxbq72ZqJ8dwY4UkDInRmhRXTSP6yiVtxt
	 hbevvNoO3Q+qQKGfjUxUCyCiYDwgefWkK7pb7I5UMwbIDKfrWxq+KOVgyRST0HlstvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3gwJeItd9JxW9o+WysGz6Ie0wtjbYGEiZsYYmb+oVsI=;
	b=qY6n/kOp+A9lpXP4JRtClB18dpPYNvDSzFsXwm826Ju8U0RYLiSrAnTwThGDlHXefPKb
	 zH35fWi8P4efL/qpwQInmicKdPQSbewREkVNF4b/shwRuxJJb+wgKYmS8tQs9AebkkHkm
	 0akrikxd4fgB9iBSzKIxQnewUX/37qam0aLZDpkcjZQ5L70EUnS5znD5KaMj1sdgJUyD1
	 GO4oMbZ1uilq1gOjtrvTXVWfw+d+7wDFtPVNo7Tywv+v88gNfeecpIiS7qwQFy5xf94+S
	 Q6p4g3ePX4jSPN/+YzgS6ZT3wl2U4bK4mQv2PA/Btr4KqHGFqC1o8d90sCaOfHTOBPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MxZnfmXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14376606A31D;
	Thu, 10 Dec 2026 14:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MxZnfmXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C10D1F0092B;
	Thu, 10 Dec 2026 14:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912214;
	bh=3gwJeItd9JxW9o+WysGz6Ie0wtjbYGEiZsYYmb+oVsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MxZnfmXYSARzDf+OBWKei6QOkC/r52Wzex51Nbir/LThrGvE5oMHk2IYPYzV/eM27
	 jBNV1W7pXEr594ryqcqNuCQY8gV/bJhgwWlD7l3+nib1TtivZUPK93fhgGtDP1j3P6
	 HE2QDISYMsSfUOeboj01OtkmKalEaDRwFbqgqSAA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 236/588] gpio: sifive: Unregister the GPIO chip on unbind
Date: Thu, 10 Dec 2026 14:35:08 +0100
Message-ID: <20261210134038.152450858@linuxfoundation.org>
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

[ Upstream commit 842e752b40bfd8c5becab4edef14e87194abc88b ]

The SiFive driver registers a GPIO chip embedded in managed storage.
The chip remains registered when the driver unbinds and that storage
is released.

Use devm_gpiochip_add_data() to unregister the chip on unbind.

Fixes: 96868dce644d ("gpio/sifive: Add GPIO driver for SiFive SoCs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261128110229.875394-2-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-sifive.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-sifive.c b/drivers/gpio/gpio-sifive.c
index e9a992cd4b9cd..731930abb4d6c 100644
--- a/drivers/gpio/gpio-sifive.c
+++ b/drivers/gpio/gpio-sifive.c
@@ -252,7 +252,7 @@ static int sifive_gpio_probe(struct platform_device *pdev)
 	girq->handler = handle_bad_irq;
 	girq->default_type = IRQ_TYPE_NONE;
 
-	return gpiochip_add_data(&chip->gen_gc.gc, chip);
+	return devm_gpiochip_add_data(dev, &chip->gen_gc.gc, chip);
 }
 
 static const struct of_device_id sifive_gpio_match[] = {
-- 
2.53.0



