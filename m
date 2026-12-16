Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435948;
	b=QHaoK/fnavCuYtg0yVd/SFeKcigiLFDtzZcTCIEflhxHWMkd5FJ7gAoBLvfcauLTdfYi
	 nh+9iaQZfO0twl0CAmXY1dFWtsBCWS08tvVc54Za2L/jmPsV6fCMyefO9EQH8wUCQ3ktd
	 6jq6Y18IBNeRwagEYUbB1Tp3aBdRV32L2lhgkO3ydPprJ+PeWa3tv70s6U0LYw9EgTRMY
	 GTBWJ4qstQ9q1Yjlhq1uL3ybkZXCs9ml96ET5ZeRNDmS9zwChY6FI7xseMkCkhFYv+hc3
	 TYIayTQciOF/RZOTw/YfXjXCfoJHbJrKvyRuYOAsriywuePkXRm+XIbCjIA+lrz634Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xd22NHxfQH1ssuBISKk+E5qevswzhCVy0YxDyhYDx8o=;
	b=bpyuFePFGaC5URieesgwzVkqlIWnE+GOa2+fSdIsd/fBSIeOGN+RaE7lFFFdy4lQQ9UO
	 YXK/iL6LRekd2QcV6+tj/XLEScmpBqdYEaacq2mk/7e14reTL92EUAz5SGSrJcw7QqC7C
	 4Oq/MUNyh9PtKiwgkurpQfEfnMaJi33l8WvELK9Ys0F5eXmdbh7z6ny9jqKaAZeVaholL
	 n6Z4jbQFTTCRJeaIVN9ub1P7oY9XcHi2ruRk+2ruv9t5QOjBSUFJ5T+0FI5sZqJghVoNZ
	 lnC0B1Huvih5Mbj2ArBMkaCD8/lSJiFdTb6AM70Sb1Ovrj6RxJLEFBZXxdEMec30QIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1gcYMj+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B35606A320;
	Wed, 16 Dec 2026 15:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1gcYMj+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F8D1F00936;
	Wed, 16 Dec 2026 15:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435948;
	bh=Xd22NHxfQH1ssuBISKk+E5qevswzhCVy0YxDyhYDx8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1gcYMj+hp4MFgeSpn9tQDMJMyFFoqxp7o20jwa+m/k93lQ24vhqifQ1MZBMT6N6bg
	 drUiZuwY+zzWKQzlPZat155OzVgnqAmNm8ja0bAGG6BhEQWz950B36541ko6RhmOZU
	 B4OZjXgUIrucqTGhphIKPW6wmGeAHMBi18im2nWI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fil Dunsky <filipp.dunsky@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0881/1124] Input: sx8654 - use the SX8650 soft-reset register
Date: Wed, 16 Dec 2026 15:50:22 +0100
Message-ID: <20261216145404.876022664@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Fil Dunsky <filipp.dunsky@gmail.com>

commit 13e10d228c7122566fdac340b0e2dbf6530373a2 upstream.

The SX8650 register map uses five address bits and places soft reset at
0x1f. Sending the SX8654 address 0x3f also changes the command bits, so
it does not reset an SX8650.

Select the soft-reset register from the chip data, retaining 0x3f for
the SX8654/SX8655/SX8656 variants. Hardware reset through NRST is
unchanged.

On Almond+, programming CTRL2 to 5 and writing 0xde to 0x3f leaves CTRL2
at 5. Writing 0xde to 0x1f restores its reset value of 0. Both I2C
writes acknowledge, so checking only the write return value misses the
failure.

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")
Cc: stable@vger.kernel.org
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Link: https://patch.msgid.link/20261123-b4-sx8650-fixes-v1-1-b82a881b971d@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/sx8654.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -42,6 +42,7 @@
 #define I2C_REG_IRQMASK			0x22
 #define I2C_REG_IRQSRC			0x23
 #define I2C_REG_SOFTRESET		0x3f
+#define I2C_REG_SX8650_SOFTRESET		0x1f
 
 #define I2C_REG_SX8650_STAT		0x05
 #define SX8650_STAT_CONVIRQ		BIT(7)
@@ -86,6 +87,7 @@
 #define CH_Y				0x01
 
 struct sx865x_data {
+	u8 reg_softreset;
 	u8 cmd_manual;
 	u8 chan_mask;
 	bool has_irq_penrelease;
@@ -246,7 +248,8 @@ static int sx8654_reset(struct sx8654 *t
 		gpiod_set_value_cansleep(ts->gpio_reset, 0);
 	} else {
 		dev_dbg(&ts->client->dev, "NRST unavailable, try softreset\n");
-		err = i2c_smbus_write_byte_data(ts->client, I2C_REG_SOFTRESET,
+		err = i2c_smbus_write_byte_data(ts->client,
+						ts->data->reg_softreset,
 						SOFTRESET_VALUE);
 		if (err)
 			return err;
@@ -416,6 +419,7 @@ static int sx8654_probe(struct i2c_clien
 }
 
 static const struct sx865x_data sx8650_data = {
+	.reg_softreset		= I2C_REG_SX8650_SOFTRESET,
 	.cmd_manual		= 0xb0,
 	.has_irq_penrelease	= false,
 	.has_reg_irqmask	= false,
@@ -424,6 +428,7 @@ static const struct sx865x_data sx8650_d
 };
 
 static const struct sx865x_data sx8654_data = {
+	.reg_softreset		= I2C_REG_SOFTRESET,
 	.cmd_manual		= 0xc0,
 	.has_irq_penrelease	= true,
 	.has_reg_irqmask	= true,


