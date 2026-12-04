Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382152;
	b=tszIuUQnEs5chQwIfCEpgOsKf+5tPKaAThzh+GfZk0PPAU8ovcc81dUMoB0awR8eWgu7
	 O8aTVY9R6X9l+a/XdQxwWEnqglyj3spgIRRSwFIDzBXRBIGgj8LB+lDE9LClavQ6PnmfW
	 +lRTb2kIoDLdc1YaaTyt+lq9F1Klxiv50rjxfdSI6QOwF7+mYetqkJgwj0xyOEaHeysWD
	 0pJNxwJTCZWIltDjzaDTGqHBmGopxaiXgfjBQr7ZuAW52votHXdUu+SE4SxEpO7/RbKLa
	 EzAVU8oOByLPPMsGLm+VHBJH1eagyLCKJ2mPomFBDHPoHduRy4cEYikbsoD1AtJjA5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QEMS40FpWOe4j3gwXMoMsXAjm3p9GYfvc1WaLTJ1IS8=;
	b=emgD3gkMJTvZEcTmt6iTw9BQTH2neNKN17NZO5AeVktNcVEN1hsZt7/euVqgqFnalsJG
	 cvj4+4VyCpROs+G38KFyKy57u3MZEx/NOuLf/mMq5grd3zcnIwRZ9Z1L1T78f5p4KlhB9
	 XnyTZxhGdJkOrA/3ROuQ5/UZQBYv1jQw6hYUHNBHPzTkxe0hG07cH/+/EWEBJWHghCICX
	 lZOLYLbRbhaIhvZuUJ9TNlkZ3cB94OmdmVUPEElspOLoQJ5Ksn+F+VeZJK3GsPqpPrVz4
	 LVKSZF6SNWM033enNhE3WZ6zqRYAnsrthG01VM394QyTqCjN3R96CTP5IXm++0sfJSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pVi/FgYK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB25606A32F;
	Fri,  4 Dec 2026 11:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pVi/FgYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A843A1F00931;
	Fri,  4 Dec 2026 11:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382152;
	bh=QEMS40FpWOe4j3gwXMoMsXAjm3p9GYfvc1WaLTJ1IS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pVi/FgYKlIuq8Uqu0jeQIOUqy//LYAkqBNL9tTcPqMB042FWERQEFPNfxzPRXO8Dp
	 qP809i24gIlksF+YVOOJ//57DYcuFSTbgSEyj1jQ6FeIgBd3wdJTYNyxVJeZ0XqS2Z
	 Kox+Ax6CuFSogb09xz3+4SwAEts/nXBLhgjitfNI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 332/703] gpio: mvebu: validate ngpios before use
Date: Fri,  4 Dec 2026 19:03:51 +0900
Message-ID: <20261204100636.618661618@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 7ad2b1fe95d5e..689eb0f7d397a 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1186,6 +1186,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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



