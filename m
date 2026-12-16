Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435945;
	b=cih6Z1rHsjdy4awpJ5y+tOWxraA70+nzppfk3V9XUjqWaaeBGcDZ1gEbSMGqxmZw8dvg
	 v1zkMeltQa9XVcOE2KcCN7NtBASH6CL7jDmUVBpp+QVwGYMq4mmcDpjEfw21Q8A8VkrAL
	 ZmhO95aSSh5yc2x7nZMDB4IwY66793Xq+R0vmU/FU4NT79BKsJLQ+sJIQGLz0qgi85sGp
	 CM2eQ5EjIwWuyhFIGV5PhkoIAWCV7ij4z7mS1caee0MVuMvSZmqBqxHQsG4Pivzmp0nvc
	 P3MKFw7SW+zPp+QpxSDBmOFO9g8zLNjQWQj3eN6DK1e5v4Mau7vVKA0Cv3Y6ki8hw8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4TK2TTt/8e9gooreP+PjKA5ivoGCbyA97zj/SnAXkbc=;
	b=FLZzIWeP5JdTmcWn8Oam289sxY/FrmPHlXWRC79UI30a9FVVB3aDIVLOGSyUdJhYzFO5
	 Qm8jMOAvvmMVSaGnG9Hp7fxVY523Id2ItAwgKCuP0j2ZpHNyuOfhYcARrxV7KyfzEWJm3
	 o9lTqNw/gZYzW/U4pCy1xVrHWYj7ldf8m2+zDOE/sdcxOIW+XuuG1tDRolqiUw+gSJoOT
	 BwIy+J+8NIqEIjHPjWVVSl8Cdc/oJw1UkMOExNhEt9q2hINWSeagt1VepxRbNIT0euIsF
	 9jqOHAsnHFLT8+/2WD2ltHFRRw6o4SbyYnGjcKz9QgOSq+VOx16UpBJYpl54xFtLzrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JgBCvCnj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8214606A31D;
	Wed, 16 Dec 2026 15:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JgBCvCnj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB8E1F01562;
	Wed, 16 Dec 2026 15:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435945;
	bh=4TK2TTt/8e9gooreP+PjKA5ivoGCbyA97zj/SnAXkbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JgBCvCnjtDLEtRM3LjZx0opvGRuzr5NA5amhSgiRFsBWjf4Z0WYJljUMhUVVg9RNp
	 9GvlkjhUQ2tAuQrON0mUuRs9gfmUR32AYHc2VC8Uv6F4sSoUXD71puge+Q6YBL1jIR
	 gxQgTzgNGbYzjdcTQ/Ra5O5Ve16mAPxZGCfMJu8s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fil Dunsky <filipp.dunsky@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0880/1124] Input: sx8654 - check SX8650 status read errors
Date: Wed, 16 Dec 2026 15:50:21 +0100
Message-ID: <20261216145404.853189043@linuxfoundation.org>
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
@@ -128,8 +128,7 @@ static irqreturn_t sx8650_irq(int irq, v
 {
 	struct sx8654 *ts = handle;
 	struct device *dev = &ts->client->dev;
-	int len, i;
-	u8 stat;
+	int len, i, stat;
 	u16 x, y;
 	u16 ch;
 	u16 chdata;
@@ -140,6 +139,9 @@ static irqreturn_t sx8650_irq(int irq, v
 	stat = i2c_smbus_read_byte_data(ts->client, CMD_READ_REGISTER
 						    | I2C_REG_SX8650_STAT);
 
+	if (stat < 0)
+		return IRQ_HANDLED;
+
 	if (!(stat & SX8650_STAT_CONVIRQ)) {
 		dev_dbg(dev, "%s ignore stat [0x%02x]", __func__, stat);
 		return IRQ_HANDLED;


