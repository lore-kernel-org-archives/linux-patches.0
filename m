Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914377;
	b=yapO2vwHL6G08+xIlyKfHf5wfsXR0Mq7O2VrRJeDPz1P02GLcG4EdbtLxeOrFJUzgpjw
	 Wcw1VFfDUtYoSX9f4Wm6tc22wxQqUafZ0B5K6PxVWwaDd+26eyeFijfDAI8pxoClL0K9j
	 hdgl2Spu5luPJa+5z/vvcVzJUtPsWcmZGODkEs1Lkl9nUFc/uGcvDXYysv7A2q6eQQopL
	 BSwWn8KWsFLu47Cy9PqCsM2LzL8KCFjXC/2ClWgzKWmxSTiMJauXFb71OD0WTTsMzzWbC
	 Rit0UwRRxUxdnwTt3oy6rr2ehMl9Be3DRjNXkTuAJkQHFxwodIp9pO131xJOnlySWmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E5QTR4jvPtSnGps9bNY9JtJIMUi2T4AwsdPsDm+82/0=;
	b=Yl/ZbQcgC1K5vfu668mT2A211ncM76pZAVcFTysqz4ue0i+uFm2BnYf1bta0oPs5k2lK
	 hpFpiaHuydLPM/hYtcUl2/9qhtqcoBhzlfmjT+by2gKXVujJkesE1e0G60Nm8kiUxgYW5
	 V15R7EUXbfSvENOZvXSrrO70VDeLi68dciqavY4kqdzSL5iOQSybVTnwbZNW0ds3oEKfT
	 +p0ePg7CEyHdFk45knK5TdPEiyQUbB8djAiwuZf9CfFnP4OMUB0BalXyNfJNpdxIzveCs
	 Gru9awHyIi045JchD+fFhwNFhS/blsnHchPCbd2Mo5W2182ym4DX9pzydqu7JBVlHkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p13rvhnq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4970606A31A;
	Thu, 10 Dec 2026 14:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p13rvhnq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415211F0092B;
	Thu, 10 Dec 2026 14:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914376;
	bh=E5QTR4jvPtSnGps9bNY9JtJIMUi2T4AwsdPsDm+82/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p13rvhnqjb4b567XnHBwn2rFsuoqUKs92zH1i7SbTePVDgInkDKRa4x9IYKJANh6Y
	 NQRjLaFM+y7un2y3NA9jki2Pm/ScSzibPaEt+Bxeia+lhNQIeyEa9q7GxFHLJ4Fpps
	 ZpdItBHyF5SDbKDvcVxyzuconcOj0P57q3JmBXuU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 246/592] gpio: xlp: Unregister the GPIO chip on unbind
Date: Thu, 10 Dec 2026 14:35:17 +0100
Message-ID: <20261210134038.727900884@linuxfoundation.org>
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
index b4b52213bcd95..a0a4db850dcbd 100644
--- a/drivers/gpio/gpio-xlp.c
+++ b/drivers/gpio/gpio-xlp.c
@@ -295,7 +295,7 @@ static int xlp_gpio_probe(struct platform_device *pdev)
 	girq->default_type = IRQ_TYPE_NONE;
 	girq->handler = handle_level_irq;
 
-	err = gpiochip_add_data(gc, priv);
+	err = devm_gpiochip_add_data(&pdev->dev, gc, priv);
 	if (err < 0)
 		return err;
 
-- 
2.53.0



