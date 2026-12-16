Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439518;
	b=yV12fEn0oc8gKq2LAuOsE8IfwRULp33qYgFfktMF8MM8EkIPr1vy7xLiv4XKjpBTNbFs
	 9ZKhgilvsZ5knWxTK4dpsrRVKyy0CgauuxH5JorVWsNkmR7tazt3x2q55lBIZ5BFu6emE
	 g+vTMQJ/bsAmMdBd/apdIHSf7EvBk2dUVtv6EvmthDrK/lvhywkoT2KbOmM5gck1i4IRA
	 BXS+9urpzRVndaP9KiCiXI4XMQZT8NQ3dVUSds1HncAYntVQ31wfGqO4lsrWkSMF2/h5b
	 3PCSGB/XJGoyRJ4MVb15ftbMAoUVyYnLydfZu1eTaWcwL0yfLIZyx8UpCOLjXgqeguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UcJhGN+iVXM9nTStTxHxxjVrJQx+yL8pjhDNmDN3Khs=;
	b=lOlFf+tMd4pS3c2IRDFaYPWDUQtWGTYLzfOJnLQQJxBf9KRziRTLbjVMgFz3L2zK0Nvs
	 AiByaiaaBG/yxWVbASWbtpzudT4hDnnZgXjbqduKthM5JPx2dk/hQM7U30FWMqJ5GSwPB
	 4tARoos/Cze4RSsVM//LlciCkBpAB8Ln5V57sbffROXsdNCmxnVbHsaBq18Fw9knLpMtu
	 qYL/9Jo2kMIxlyWo9fhrx+Gj9AXmkP6UAWnvlpb05gk3gLpGmaS7RBNUNDeduttOWKedL
	 P0AW7GCg5Ls+9oo595qQda+OtxWGAgmwM+6GN/rBuknxyLRnYWTazOL+ZBdhfP6e5pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="tXOa4/Wk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A445606A324;
	Wed, 16 Dec 2026 16:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tXOa4/Wk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D3A1F01566;
	Wed, 16 Dec 2026 16:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439517;
	bh=UcJhGN+iVXM9nTStTxHxxjVrJQx+yL8pjhDNmDN3Khs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tXOa4/Wk0hihgY3HTulq1W+L8G/Ne1Gbow4AE/kmBn75o73DEO5Dj4W76UjNgavoC
	 fx1YlCaSq0cup9xV8khsL+FNbAHcedsMen9TrRAEvakdZdiErK2KKVjLbJFE+Pwx7Z
	 2AJggPA15otbJ91o6loul4LibRKzCZFmZq4KJlpU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>,
	Lee Jones <lee@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 726/986] i2c: cgbc: Propagate hardware errors when polling read status
Date: Wed, 16 Dec 2026 15:49:45 +0100
Message-ID: <20261216145346.314028335@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 34a28b62732f62e33def8d056472b27e713be106 upstream.

In cgbc_i2c_xfer_msg(), read_poll_timeout() uses the same ret variable
to store the polled return value of cgbc_i2c_get_status() and the
timeout result of the macro itself.  When cgbc_i2c_get_status() returns
a negative error code (such as -EIO on an I2C NACK), the loop condition
ret != CGBC_I2C_STAT_BUSY evaluates to true and read_poll_timeout()
overwrites ret with 0.  The driver then issues CGBC_I2C_CMD_DATA, which
completes with CGBC_STATUS_CMD_READY without populating msg->buf,
leaving uninitialised heap memory in the caller's read buffer.

Store the polled status in a separate variable, verify that it equals
CGBC_I2C_STAT_DAT, and check that CGBC_I2C_CMD_DATA returns the expected
number of bytes.

Fixes: 6894f640b8f3 ("i2c: Congatec Board Controller i2c bus driver")
Closes: https://sashiko.dev/#/bug/linux-66cbf4b1-a219-4012-969d-236417bf419a
Cc: <stable@vger.kernel.org> # v6.13+
Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Tested-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261207-cgbc-i2c-storage-devices-support-v9-2-4fa27a0815d3@bootlin.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-cgbc.c |   27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

--- a/drivers/i2c/busses/i2c-cgbc.c
+++ b/drivers/i2c/busses/i2c-cgbc.c
@@ -205,9 +205,9 @@ static int cgbc_i2c_xfer_msg(struct i2c_
 	struct cgbc_device_data *cgbc = i2c->cgbc;
 	struct i2c_msg *msg = i2c->msg;
 	u8 cmd[CGBC_I2C_CMD_SIZE];
-	int ret, max_len, len, i;
+	int ret, status, max_len, len, i;
 	unsigned int cmd_len;
-	u8 cmd_data;
+	u8 cmd_data, data_len;
 
 	struct cgbc_i2c_transfer xfer = {
 		.bus_id = algo_data->bus_id,
@@ -282,17 +282,32 @@ static int cgbc_i2c_xfer_msg(struct i2c_
 		if (ret)
 			goto err;
 
-		ret = read_poll_timeout(cgbc_i2c_get_status, ret,
-					ret != CGBC_I2C_STAT_BUSY, 0,
+		ret = read_poll_timeout(cgbc_i2c_get_status, status,
+					status != CGBC_I2C_STAT_BUSY, 0,
 					2 * algo_data->read_maxtime_us, false, adap);
-		if (ret < 0)
+		if (ret)
+			goto err;
+
+		if (status < 0) {
+			ret = status;
+			goto err;
+		}
+
+		if (status != CGBC_I2C_STAT_DAT) {
+			ret = -EIO;
 			goto err;
+		}
 
 		cmd_data = CGBC_I2C_CMD_DATA | algo_data->bus_id;
 		ret = cgbc_command(cgbc, &cmd_data, sizeof(cmd_data),
-				   msg->buf + i2c->pos, len, NULL);
+				   msg->buf + i2c->pos, len, &data_len);
 		if (ret)
 			goto err;
+
+		if (data_len != len) {
+			ret = -EIO;
+			goto err;
+		}
 	}
 
 	if (len == (msg->len - i2c->pos)) {


