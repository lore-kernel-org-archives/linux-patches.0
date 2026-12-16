Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439916;
	b=dixW6GSnVgpuuO7XT4U81ZdHN3UxkXWFNb4nDA5qB9bqWqjGmVf72TgquxGgFVWmvZRv
	 UgqnyNMqclF/wyqMqIeLQZhFLmTPbiXzGm1gZWrt5afEA/HVaUyRc7GTm2hUOl974m14i
	 CgKKsDkS+S2L8+esq4K94TVGjH2l6PRV4J+HyVmx9W4MKfEpwjwymzmyry8ZTUV/C7jFD
	 7A3rA3QLv83BhkIBSTkcttHsAYedOGlT9QI/n6usNhT47HXbsvX6RhnQa12jG4L4t87GI
	 8qDSoyVCcKATIUvi+AEqJ/HVzQkb+hNv8qDqYWfj5wzVsx6yD5Q4D+yA6/lotosPAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SR1mq6yaO7MuyUAw2u9J+mIYC+5XYSNXAno3wJj46dQ=;
	b=ZR9nb/64ADd70xJXGM/4RrJo+b0A1J9qBTpmx2H2Zh3GcdLw6z1apV8GCLCdYCoUulBT
	 amyJ+xvJANUGh/Ff/BUFbA8ic/MmYE6mjDUTXbkRYnMWW0JJXmzdVQurwWEVE20L4ezBV
	 RaZuH6b1UdpGgV4Z9DewiPjvRbEyvEmVVL3oCkG2RjLk9pa6rIzD7dr2n986ldeuRqisC
	 +huc6g/6ZKUGz/nwV42AXBrzLR7KJ41APaVcwyNVhGgXZda3bI1XmEzg8WJ0WbyY0KoDf
	 cxkf5wLmvXtYfwlE/n5f/7qZnh8JJ8AZPK0qbuH9IpDWpDev1MqLiQf4a2DWDYx2SsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sp5lsZZw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAD7606A31D;
	Wed, 16 Dec 2026 16:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sp5lsZZw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2D651F01566;
	Wed, 16 Dec 2026 16:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439916;
	bh=SR1mq6yaO7MuyUAw2u9J+mIYC+5XYSNXAno3wJj46dQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sp5lsZZw1gF74AfzwqPWQsxxPB2hJnx/F57M2QASWg0i1jpePaMOXs6Ka/WNP2Vzw
	 6x+kdhlXJMWCerW388vS6/CBuoHeMSutchg2WJgdoJ11k+OTQaxW3m5cHf0CWWx2yk
	 oZSUx+E72ZjhJrLK5SyjN4jYiQqFW+mrzLn3D4FI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fil Dunsky <filipp.dunsky@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 867/986] Input: sx8654 - check SX8650 status read errors
Date: Wed, 16 Dec 2026 15:52:06 +0100
Message-ID: <20261216145349.705820373@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Fil Dunsky <filipp.dunsky@gmail.com>

commit 55909e337adf86980e616ee1f284751f50959663 upstream.

Keep the signed return value of i2c_smbus_read_byte_data and reject
errors before testing CONVIRQ. Truncating an errno to u8 can set the
conversion-pending bit; for example, -EIO becomes 0xfb and causes a
channel read and potentially a touch report after the failed status
read.

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")
Cc: stable@vger.kernel.org
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Link: https://patch.msgid.link/20261123-b4-sx8650-fixes-v1-2-b82a881b971d@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/sx8654.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -131,9 +131,8 @@ static irqreturn_t sx8650_irq(int irq, v
 {
 	struct sx8654 *ts = handle;
 	struct device *dev = &ts->client->dev;
-	int len, i;
+	int len, i, stat;
 	unsigned long flags;
-	u8 stat;
 	u16 x, y;
 	u16 ch;
 	u16 chdata;
@@ -144,6 +143,9 @@ static irqreturn_t sx8650_irq(int irq, v
 	stat = i2c_smbus_read_byte_data(ts->client, CMD_READ_REGISTER
 						    | I2C_REG_SX8650_STAT);
 
+	if (stat < 0)
+		return IRQ_HANDLED;
+
 	if (!(stat & SX8650_STAT_CONVIRQ)) {
 		dev_dbg(dev, "%s ignore stat [0x%02x]", __func__, stat);
 		return IRQ_HANDLED;


