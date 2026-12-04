Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386496;
	b=sG6ZMpw40xxrmC4h2PzOz4wwQYLbx/W0yBzAQYuEGTq6v8WZTE1/NAFODjyidXDIl8Qr
	 uMAENbtLyACo5NoACQLmVLJYmVYiGlf4aiWBWq2Ig4wzt9T8QnvLOPkWqeYLjQ6wtNxWg
	 MOPxn1pZqV8ylzebk0fOaqy1tUlcyD7ZsL620jcYRn8DbTTpw6fwLm/AJcGBbzO6FjDcl
	 kB2RJY64QYUU9nQY2QEVzlWmlue7M+GpfTJmLTKuYAYR04crnRoo9UG1A5ZOLpbe+FYIe
	 6XZja7xTF1oOIovqFXtZobJDkKrVsLHCGhvOQflAzZlhwZu8pPXqbJe7xLs810HzFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YpgbbpuY604XGbQjrBow50hIDN387goxHYfojDZ3PRM=;
	b=keWxAXBx8V7SRt1MrCEfH6GjrdRkcG//CeYsca8R9nn7rzRmvSj78v1uz9dE2I2CxajH
	 8NaTXpL4UhPfxF7TciLJ9zJDsrytOWDPkG3TmofZv4pnQ9XCUh4+3VuRJkqW/TJ3QUrDS
	 ZPTapxRftjYZ4PUJGy/Qv/UNFvd5qNJoCrdB9WIINp/WtI19gorBdhGofQXm8hDV1mWad
	 S6evfm8P6xYZgzhUgj/XCePi5/r3b95NODoMT6W9zykwA/v1zylpLB6pKZOhby04sDY1g
	 tm/G66RXA+BEpScMRdeOWRbmRmZ+EwlZdiw4HEJyB4AIUe9piIK4UA48HQndgp2yw3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NXwFdXq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8CB606A338;
	Fri,  4 Dec 2026 12:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NXwFdXq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1023E1F000CE;
	Fri,  4 Dec 2026 12:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386496;
	bh=YpgbbpuY604XGbQjrBow50hIDN387goxHYfojDZ3PRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NXwFdXq1eomHM3WIIH41U3G1ZCEpIwxokM8CVWSbrMQ/4b0aiQuG4msnU3PakI6mc
	 b2kvH7YNn9cuWZHfInAqHKJB37VvdqVZhWIya0wEenLCwUGm3KafpVe76CNHDWa9e8
	 sPVizNTYEhgJe+7nNGhAXxRlLuof0EcW1gfqtpHE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0981/1167] gpio: mvebu: validate ngpios before use
Date: Fri,  4 Dec 2026 19:06:48 +0900
Message-ID: <20261204100727.753840135@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 4a90ef79cdca2..ede802d8a1c24 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1196,6 +1196,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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



