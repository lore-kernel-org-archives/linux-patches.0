Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917221;
	b=pYROxA0LaWvsoXeAJvO7KVpFbo9eh58q1/WwIeiFh7aOyyHJgzFr9jA0b9wiEg1+9HVZ
	 y5MA+At8QxVZ2IN2mqwIuql3B+Z1k/728U6+wZvaZTKR2nsQkPBG26wktX3UPHRt5bRti
	 HuIHf9lc61wvzlpDdvEM6/Ktj5VNUaKXN7UGLMRdaZzdeEY75litFwRA+P0pUu+/IBP99
	 s0B9aqQXQ01pwgVB1DgYdH/DWwF9QaKzF7JQUWTNa1Az5uqVugIyXxSrQT5x1+6tWCL8G
	 JOK5xgQAtASlg+mqthPxcTn2B7QHtzlsFih/iFsMJ3E04GUMgedt7doBf75X0kbozXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=94+ZQ8KlLOZlIQ5KEsPZwrjJACPbeJrUD47cV6vDJ5U=;
	b=wdWPnTuNUNV3i+b0PzTOc6fZW6lOuTve/3ntBpKCO1khudDWKPUXuXBE5f4gg/dRgO2V
	 SdL6TBxnsS33T0ICepn4aEoLI+FT7ltrcpgTCoHxmL8N8SRcIogJd+OXQPk0AXvE8iypA
	 csHTjTtvgrH9oE+TXETPMPUbc3flOMBU7QTR2slo/8kyFosiK+g/LWBJPZgqIRU/a04vw
	 IhWOZacSGknR9FuU3qpg0OXEXyPrxDv9M3iNe75yXpbSWUbivjGWjM7CNGt5Vr5384N0y
	 MVG+rTdGNXPSgXj1a9PWwXt8pIbhlBRCNFMZMYhI9VMvqy9qZOBbjsFDgHyBMMHjLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XYXEYpXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAE3606A68A;
	Thu, 10 Dec 2026 15:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XYXEYpXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473491F0092B;
	Thu, 10 Dec 2026 15:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917220;
	bh=94+ZQ8KlLOZlIQ5KEsPZwrjJACPbeJrUD47cV6vDJ5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XYXEYpXZ4wqoJGLPN/VDdg/h6iFYj2t77HJykB4USbBM4UTQ/dBCbx88x342Q0k2c
	 l6+N9/1XJ8CYVpVw9luZoEKMpywzNbC+uuZf1BQ7sJLLVewUaMzstiqlTDW4E1SRoB
	 UfyabG0oo5mbXaTC7VSbez2ZZ0Kffv5K4pshLCeg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 154/443] gpio: xlp: Unregister the GPIO chip on unbind
Date: Thu, 10 Dec 2026 14:35:57 +0100
Message-ID: <20261210134024.155855207@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 0199f545335fc..c0a89469d034f 100644
--- a/drivers/gpio/gpio-xlp.c
+++ b/drivers/gpio/gpio-xlp.c
@@ -285,7 +285,7 @@ static int xlp_gpio_probe(struct platform_device *pdev)
 	girq->default_type = IRQ_TYPE_NONE;
 	girq->handler = handle_level_irq;
 
-	err = gpiochip_add_data(gc, priv);
+	err = devm_gpiochip_add_data(&pdev->dev, gc, priv);
 	if (err < 0)
 		return err;
 
-- 
2.53.0



