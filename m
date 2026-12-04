Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383665;
	b=rMNiLUMAAiNW2QmqyYSbygU5IfCralrE34m3PDgbj0gQK948h7lRSg/qgXSoRM/2nZk0
	 ++1FrFw2TXh+mPo+AYmQrqiNryta7s2tIck0djhEUtp5T4MUIH1qNucO7mj5rLJcCv2Xi
	 eRm4lJZDkGauUuOdiHQSjdVdDElkom7S0Glj/21YV11/UMgG/mn7R7I1yc2zBafD4DrXi
	 qghc+Hqbc9Phh1o1UPjFwpFENnanWK4+NXB6U3hRLMgFiLaSiSY2AtxuKCnJclbpdy7m7
	 KZWBN5XTc6Jcvb332SGALP5/TmjlyVJnx2HWdEWVbXt7eC+N22WGQOhf/0GknHZzHSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rs3Ga1m6Sj/bnitLr10yl0lKuxqh6pfGDonk91KTar0=;
	b=Sm9Qt8UyB9vYsPU9ddrEhw4MQZpbRh6HOj+XYfr2T+iVWNXgFJsvTs7AetKBLjmf4IZ9
	 cEJ1d241G+/INVftX/kh9LrdAKbvIGnsymTY8NguhS3ShScEeY5li4cUvD6BtWxU2u9EL
	 kR0aUgdVHqYbSwT+4ouMW0hRfUxbC09xMPpcJJo5zEjL08S8ixNf0NWBUeYERTQtdy/Io
	 TQlruWTMQktde2g8B6RzeVBJOSRorNQokvkrB1afqa3gNwY1fBvOnBff0p5CEsRjWCAqQ
	 dmr4msTdpkK4hVUnJSDvaYRDKMGlevWlmj/pG3/ryAdGEL6Rk1uqFmDjIVzwEPdiBYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ybGHU3j8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDBE606A322;
	Fri,  4 Dec 2026 11:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ybGHU3j8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9A181F000CE;
	Fri,  4 Dec 2026 11:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383665;
	bh=Rs3Ga1m6Sj/bnitLr10yl0lKuxqh6pfGDonk91KTar0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ybGHU3j8AycbdT41ARN1Y5pHZ/qz4Ih12VudodqoDO5uHp3gu7a//iaSy85V/0HP8
	 jqQwUxRyJEfiAUHLM5OvJrJ0PmLDYxKAaNe8N2CvsVzVTOBVundSdYz66wksF7XkAA
	 j2oTrLzyHqbgoCZ2YZgYZcnpn8huqZV07GzFQ3X0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 318/555] gpio: mvebu: validate ngpios before use
Date: Fri,  4 Dec 2026 19:06:01 +0900
Message-ID: <20261204100621.678826859@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 4b482d116d04c..7a76f62a51ea6 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1191,6 +1191,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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



