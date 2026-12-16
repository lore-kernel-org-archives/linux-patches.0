Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435921;
	b=HUSDuR5kq6toYWrPRpKoyf6hyGKIBAG/mkoShp3wwK/Qh71qphVvW9SJbULKJNB2rNxr
	 HbqeM+YJ2Ag81e2JWliMX0LjLjotQiYfQGuetyipLs7WoRTCdhQt6M2bcsyWqDeeCXGVp
	 GiZ/wvLrWy9KM5azBiAu+gtnekGh734cGIY18w4sqnKTO9Ul0AogrSL77XC0uYENydzvM
	 e+N7Spn5Pf+E4uZMTk3NR0oennj9m7l4EbHghcFi+X1BGuAgBozRI15qKbHEUlm6ANkuq
	 kd5x8h8J0u9JEs0IdLGBiTw6H1aN6BgQ2I3xu1ROmHjKbudgi+NTQZyyPQe3dtuqoFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SWLVs/bcjfsg9lBlull6tTpHZoWTprcYpbks5g2PVF8=;
	b=j44nTElMl3SyHf+Tvf+6G5MzhbpcYGRN96Hi+hs8kiY3p3QgrBPCPjDmwC3+JC3StT73
	 jgTo684G2x3t8fWZF2yesJR754a0i24k647/esWtMtvaeGYIXPRcVWFLpDynlNbY9aneF
	 orRsOFtjz3NaPeU9zgmsfrXUdT0ZQsNSqXbqQtPPdhlIEVVAte76Yd9Nu36YSQlkpnfcG
	 RGe0fREp7HJ/NMoljdLeOe7mP0/kBb8vifyZT4aPpwc9tb46EsDANaf4QZXIyUeiZfudU
	 kJHK9/n8v8tKfeMlBwI38pNWYk1GOXxT3W97Of8thVu73ytY/fMlSK8q78SN1IL4ZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Y3cm/DJ0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D17606A331;
	Wed, 16 Dec 2026 15:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y3cm/DJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425FB1F01565;
	Wed, 16 Dec 2026 15:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435920;
	bh=SWLVs/bcjfsg9lBlull6tTpHZoWTprcYpbks5g2PVF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y3cm/DJ0X7tKmIqN8J4veab3wtcjRYses1wJtLTcYyu3WegsK4BPgAKP5e6xFU+Ot
	 OBykVWxFTI3DX3+9NkUREbk4aJshBwTipQ/Rf9J4Ef5WFTCtkHDffaLMImh4Dvra3a
	 arNPnEloSymAkRR7eOxmYm+FfK8qtfbZMiH0U62Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0872/1124] Input: ili210x - widen the firmware address types
Date: Wed, 16 Dec 2026 15:50:13 +0100
Message-ID: <20261216145404.670176793@linuxfoundation.org>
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

From: Aibing Chen <chenaibing@cmss.chinamobile.com>

commit 08de403f0d57428e749f04ccaf08aa4c1ad8ffbf upstream.

The firmware write command carries a 3-byte address, but the address
variables are all u16, so an address of 0x10000 is truncated to 0.  The
firmware blob validation explicitly allows the last block to end at
SZ_64K, so df_end can reach 0x10000 and the dataflash area is then never
written.

Widen end, start, fw_addr, ac_end and df_end to u32, from the ihex parser
down to ili210x_firmware_update(), so that the full 3-byte address range
reaches the command.  Use put_unaligned_be24() for the address and for
the CRC instead of the open-coded byte shifts; the CRC is 16 bit, so its
upper byte is the constant zero.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/all/202112071130.VjoibOrG-lkp@intel.com/
Fixes: c6ac8f0b4ca9 ("Input: ili210x - add ili251x firmware update support")
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261201035212.105-1-chenaibing@cmss.chinamobile.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/ili210x.c |   17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -595,7 +595,7 @@ static ssize_t ili210x_calibrate(struct
 static DEVICE_ATTR(calibrate, S_IWUSR, NULL, ili210x_calibrate);
 
 static const u8 *ili251x_firmware_to_buffer(const struct firmware *fw,
-					    u16 *ac_end, u16 *df_end)
+					    u32 *ac_end, u32 *df_end)
 {
 	const struct ihex_binrec *rec;
 	u32 fw_addr, fw_last_addr = 0;
@@ -696,14 +696,14 @@ static int ili251x_firmware_busy(struct
 }
 
 static int ili251x_firmware_write_to_ic(struct device *dev, const u8 *fwbuf,
-					u16 start, u16 end, u8 dataflash)
+					u32 start, u32 end, u8 dataflash)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct ili210x *priv = i2c_get_clientdata(client);
 	u8 cmd_crc = REG_READ_DATA_CRC;
 	u8 crcrb[4] = { 0 };
 	u8 fw_data[33];
-	u16 fw_addr;
+	u32 fw_addr;
 	int error;
 
 	/*
@@ -716,10 +716,11 @@ static int ili251x_firmware_write_to_ic(
 	/* Unlock write to either AC (application) or DF (dataflash) area */
 	u8 cmd_wr[10] = {
 		REG_WRITE_ENABLE, 0x5a, 0xa5, dataflash,
-		(end >> 16) & 0xff, (end >> 8) & 0xff, end & 0xff,
-		(crc >> 16) & 0xff, (crc >> 8) & 0xff, crc & 0xff
 	};
 
+	put_unaligned_be24(end, &cmd_wr[4]);
+	put_unaligned_be24(crc, &cmd_wr[7]);
+
 	error = i2c_master_send(client, cmd_wr, sizeof(cmd_wr));
 	if (error != sizeof(cmd_wr))
 		return -EINVAL;
@@ -781,7 +782,7 @@ static void ili210x_hardware_reset(struc
 }
 
 static int ili210x_do_firmware_update(struct ili210x *priv,
-				      const u8 *fwbuf, u16 ac_end, u16 df_end)
+				      const u8 *fwbuf, u32 ac_end, u32 df_end)
 {
 	struct i2c_client *client = priv->client;
 	struct device *dev = &client->dev;
@@ -842,7 +843,7 @@ static int ili210x_do_firmware_update(st
 }
 
 static ssize_t ili210x_firmware_update(struct device *dev, const u8 *fwbuf,
-				       u16 ac_end, u16 df_end)
+				       u32 ac_end, u32 df_end)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct ili210x *priv = i2c_get_clientdata(client);
@@ -868,7 +869,7 @@ static ssize_t ili210x_firmware_update_s
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	const char *fwname = ILI251X_FW_FILENAME;
-	u16 ac_end, df_end;
+	u32 ac_end, df_end;
 	int error;
 
 	const struct firmware *fw __free(firmware) = NULL;


