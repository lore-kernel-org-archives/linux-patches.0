Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442054;
	b=M1nOJ0vwXiu2hIQgW3M/SjLL+o9oyjS1oVt+L4HVMp00v8IwQVKuSOVK6K3tiBIpkZ3J
	 K/DXPEiehwCMryrUiFrguFn67pamfShygnOgjSkDC5GpjS1/rv4q5xtqaZONQjXNwpJSe
	 Jkuv+gMtYWQcQijSnnA0oczLJ0r/J8VlwnfCbrTTIZEIVhpVQVy0VVMPOl0sltNEUiYj6
	 YrreNFdq2wXA8H7gzJuB2QITZ7DN7uO8Gw4nEUM2+9e0dF2ccs6dr8uprRXhFH/uokc5w
	 tlLyYU0Rof+pPZfHh2JA8nDzRfEXIHSuqUJCRNS6u9HTSTZB7TMA0v6mFELpPODmKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=780Qaxc1bft6dHFiKzeC1YB8WD5OQKHb+1FFAaNaQtk=;
	b=t4I2/JDnzN2YWg05N56tLSm5AgtAy588DHZyiMQPpxDE4BGH6NVraOwazzpXPOTPDq9e
	 DhBbSC5r8F3/Vgo4uCUNq3yAdtneUsS9uSt1oVR3EPVknsd4+s6zIfF539dyqw9L15LzK
	 tGSSjKSnl2+1b684axVDtSlHjv00QH/pYjFJbzTPjaQqnwiQ2UnEGP2W8JdbHZIYkYwYp
	 UUEByXODhrCE5a3N/8Gxb2bFUZmoBY0b/GlDuDKaeQZZ+RSjVRtA2R7/NRvCvVHCENXuq
	 KbtAZld3Edkgj8W84kh08ZSvf2ZlJHfzLarLj9p8L2QtAbY33nQi23pgXhoM+wwloXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=asVn80A+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67AE606A31D;
	Wed, 16 Dec 2026 17:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=asVn80A+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061A21F00936;
	Wed, 16 Dec 2026 17:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442054;
	bh=780Qaxc1bft6dHFiKzeC1YB8WD5OQKHb+1FFAaNaQtk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=asVn80A+04NjHteUnbORMXns454Ov993cfpzwC5n5Dyx3ifuBJugBxIdOabCgMmH+
	 hfqWgACxI4XN3BjAuRtHuXmoP3kAECU8AkqMSACWRIe3NyBXwMGiqIHxdtaU06l2K/
	 g25FFSiN6y3HzWlWShAIXsUOaVscEJ+Lo6eTCGVg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fil Dunsky <filipp.dunsky@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 645/747] Input: sx8654 - use the SX8650 soft-reset register
Date: Wed, 16 Dec 2026 15:51:55 +0100
Message-ID: <20261216145322.866545935@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -247,7 +249,8 @@ static int sx8654_reset(struct sx8654 *t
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


