Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389281;
	b=V3g1AGh3NGf+P53kgpL9jtj5mSVHdanMjrV0/FdnQRtPPiRhrUdlxfare0A1ede6eYvQ
	 NGvnNI/F3xm/ehyP5m0OuV2KTnVLDf/8K4sqGULbwmJzFDKpYz07G6hLEE0hGkLBv7Evi
	 XFVFKnorCp8ac9t8Npfdzg96SQVJIQgx+CuhIWJoBpJl9sfexj8Ey5lfjkFI5hCCDpirk
	 HGaTJY5DuhHFvY93NuuvRM7m8qbohbyHeQKklPaEHMRUB6DNakKyRE13skV/LvWEnUp7p
	 YAN2glXNPaeLMsRFlLJMr69kNnTvm6vGU6BwLDiqt1eEkzcEgCh8Fggb8qZoVldMxAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zMVSkzV/jb0DcmNdJfMx9epsZp0iBMma1zKyvDnXCTA=;
	b=OmUFSE0HAr75Bpn5/AewLraogOZJ5ytwHiO62cM9qZmcjS4+pfcJvD17ez7dz9Zxu5nc
	 TWTYKJDa9/eqhfofCxIYGPwAVc7L0FPz/aYG+IIsDgOrP9Uc1WqCbvz/z4N5RUcUlLo+u
	 Dayl9PI+y64B1gJhQtJXr/+9fkotBQ4ceuy6zf+bzXK4Qljia1NSWOEjKJ1JfQmot59Lz
	 pr6BjY8DxngDFDI5ECdp4YWoedyE0/WNsnfgs3qAo/0l3WI0GDbIQwfqLDxe1XGCWNYt1
	 Dhiu2dlYO2iXxDIMmsXaslpqqs095QkpPD1T0/W1g72Rwb12bIkKK9jtfmnJQfOeYVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jnFkMlqd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17909606A680;
	Fri,  4 Dec 2026 13:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jnFkMlqd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2A81F00A0A;
	Fri,  4 Dec 2026 13:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389280;
	bh=zMVSkzV/jb0DcmNdJfMx9epsZp0iBMma1zKyvDnXCTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jnFkMlqdFkVbmxosa/Pl87+ZRD6codVMb7GAVMjo4hlw8AnApq9pNU93zMVFAlHWL
	 XjBUBzYFDtlayZP+/egVfU+tQJDA3G133p9tw1Wb63/HOmOBlTuipZZAhm7RRFnXkn
	 QiKXFg7EyfEE15zqsPHEdkck8ygtDxHCS+irLUzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0893/1059] gpio: mvebu: validate ngpios before use
Date: Fri,  4 Dec 2026 19:07:04 +0900
Message-ID: <20261204100707.143284595@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 62a41997c1553b723a7a333c0246d0646ebd2c95 ]

If ngpios is read as 0 from device tree, it is passed via
irq_alloc_domain_generic_chips() as irqs_per_chip, which leads to a
division by zero in DIV_ROUND_UP(d->revmap_size, irqs_per_chip).
Reject ngpios == 0 early.

Also reject higher than 32, which is the limit.

Fixes: fefe7b0923459 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261126002650.603321-1-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 399eece49235e..f691702affffc 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1195,6 +1195,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
+	if (ngpios == 0 || ngpios > MVEBU_MAX_GPIO_PER_BANK)
+		return dev_err_probe(&pdev->dev, -EINVAL, "ngpios must be between 1 and 32\n");
+
 	id = of_alias_get_id(pdev->dev.of_node, "gpio");
 	if (id < 0) {
 		dev_err(&pdev->dev, "Couldn't get OF id\n");
-- 
2.53.0



