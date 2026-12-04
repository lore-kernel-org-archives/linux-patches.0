Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380538;
	b=IhjdMmihHsSKBNT8tKEwj/JSNzOghXBP1Kqp5tbHTNB53YE80Aavp2InNCmAwpMChqai
	 DEvbejbDkwTGj+Ql8BqxpYR9TMEa+JqPDqtwjTDK3f/LN5TFJp12VKJh+pa2FAKFyh4sf
	 i3wXS76yEAIKPm9oC/1Lykehh6bP0/NcE+yLXOcwYHtsgYNV0vBVse2ZlF/nJtxF1248h
	 nWNTqkLeloDnnlyz9HKpT9rV8IAt6rWRb0dQ9EWz6NmJtEdHl2wDV6rNqOsq5rOFZJfRc
	 bcDQnCNzScwS5HSAFqlFHuN0QktxlDMDmKMQt94EszlJGUu3WWwySedDwURkqewECGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ULTn5WPX0iXkdV3ZU9xkYXeHN/qqboSl1ijnRZh3ZR0=;
	b=2Eq1kidza4MdvmlclvIRgMATEFRasU8SIWuZR8pwu21FyBl50BsTutiigsB1FRClS5m1
	 w3+rCCeXvpz0A+PfdtCdAnFeJ5oLOxk7W5i6MaJspqmlU6SFdgYQlgOYGWyJIfZ3xBsPO
	 n2eJb9LWEwGAG1yYE7LHY7VvbcxhmxFf9Gv7aCloD4vjU8vQxwLzzxC5sWx59HsYbcEPQ
	 Iyj4E1ZBQarsPQhJGAOBAKkIakJA1dpRwa+29nrAZNHklJyiFZ8gMy01ggUN59dcbeIUq
	 0w912XFKp6MR/xzz6dVnqgx70RNaloz9FLMzmiBLdCuFoXChkDE5tbu2tthue/RO4wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bfWfaHFk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE290606A33B;
	Fri,  4 Dec 2026 10:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bfWfaHFk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFB381F000C2;
	Fri,  4 Dec 2026 10:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380538;
	bh=ULTn5WPX0iXkdV3ZU9xkYXeHN/qqboSl1ijnRZh3ZR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bfWfaHFkS5CO/FRzX3dZLwFhuNHsEC4CQRBdyoTyC6L6LHFYotG+iHaOOyS4JouYH
	 A/ionbYQatj5FIAOmCJF41a1KWuTcbOkf9aUXrzUQbd+UifFodZU5RgVptfPeDbQOF
	 f6YMuS9AvmxL5RgT71j97UwfjlNj9n3mx5WVF4wY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 318/742] gpio: mvebu: validate ngpios before use
Date: Fri,  4 Dec 2026 19:03:02 +0900
Message-ID: <20261204100643.474518749@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 92ce02441cc99..e16ba0204bff8 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1214,6 +1214,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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



