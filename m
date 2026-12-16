Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439568;
	b=2OeL89vvUNJW54YcJGuCdlXV7SnYZ5yh98E2kJcDWlrtVZju7JnKpr6fYQ0N/sCliY96
	 X/BQVBCjdNmHTqYQCnrRBmRCYeUdvkSANMHpSCojmRKbQF+fAU3NxPXHoCGJU5HwI6EAY
	 uzzIbj3Htgr/L04ds64GpJqU/gC3pKkCZiIdd47gn+/ZJtxM6CjeMYIP2qOsjBY7eWpu1
	 eFDObzPwra8lD1p/1VMlRJYhtNuxqRQVjcrX/M7Cq/OE/Bi+RVZUgOoxlL1CFam09scxs
	 bbSlR7kbUjStkwcVlEG2NkrTMQgwl+CPoPpT4CGJvYCZsJmJtec5xCnLoQ3igxXIuDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SK7RbN3qobiVQSweU9OKeZEgP6d6X9jLdc+5RyM8RrU=;
	b=oxegEJRlQm/7AC0R0KIOFtO+F+PrKZ8KOXpUHqawvRPk9a2o785yn26dS451EzSJF93b
	 WQS2IJjk/z552TGcKwz/P0FxuJytOaVzpR3a2HwJu8BMgQikyO0W0Y84b6O5tz/EQnIdV
	 r0PHpvSFCtoiT87SDlmgQrE+K06ULj/7bgKXiU2ZyQgzFry9Zcfnl0wQ+zOFVSCa3xBMB
	 AfBxW9IpcAQd3VAmgXeclXn+PIr4X2GzTU7SRIlVG5pxOJvt9oz7i68Z+idPfPtFHbrfm
	 8ep0x1f4s/EZUZF+ITg5Pi9cxcIiALW3FkluFf4l+Riemyj58HKUkmavsk5z4KWx6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cC/MJ6nv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2172F606A31D;
	Wed, 16 Dec 2026 16:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cC/MJ6nv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7561E1F00936;
	Wed, 16 Dec 2026 16:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439568;
	bh=SK7RbN3qobiVQSweU9OKeZEgP6d6X9jLdc+5RyM8RrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cC/MJ6nvu6v3FDHthKvrei6udx0pRg/DuYWxbqCMhAMEWWZuLXF5wJkoDBLPTvjiR
	 5lml3y4nIGLlUt7Bb9Yuvr4KpxWYHXWH/RJCsuuOHQ/1cjA/NQqywQgG/dx024kYW6
	 3Ekzdprnbn4ZHGTKAR5dqQIIJtN0xWKty6P1Cmrg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Muhammad Bilal <meatuni001@gmail.com>,
	Pooyan Azad <pooyan.azadparvar@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 743/986] Input: raydium_i2c_ts - validate report parameters
Date: Wed, 16 Dec 2026 15:50:02 +0100
Message-ID: <20261216145346.721275565@linuxfoundation.org>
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

From: Pooyan Azad <pooyan.azadparvar@gmail.com>

commit 47d15cbc6b0d602f237108e415f15e57640fb7c7 upstream.

The controller supplies packet and per-contact sizes used to allocate and
parse touch reports. The driver trusts these values without validation.

A packet size smaller than the two-byte checksum makes report_size wrap,
allowing the IRQ handler to read beyond the report buffer. A zero or
undersized contact size can cause a divide by zero or make the contact
parser read beyond a record.

Validate both sizes before publishing them, and reject reports that
describe more contacts than the input device has slots. Return main
firmware query errors from initialization as well; otherwise rejecting
invalid parameters would not stop probe or firmware update.

Fixes: 48a2b783483b ("Input: add Raydium I2C touchscreen driver")
Cc: stable@vger.kernel.org
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Pooyan Azad <pooyan.azadparvar@gmail.com>
Link: https://patch.msgid.link/26ac42dd18a98c4928cbe7f6b6adb4b396be4c8e.1790612085.git.pooyan.azadparvar@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/raydium_i2c_ts.c |   18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

--- a/drivers/input/touchscreen/raydium_i2c_ts.c
+++ b/drivers/input/touchscreen/raydium_i2c_ts.c
@@ -21,6 +21,7 @@
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/pm_wakeirq.h>
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
@@ -64,6 +65,7 @@
 #define RM_CONTACT_PRESSURE_POS	5
 #define RM_CONTACT_WIDTH_X_POS	6
 #define RM_CONTACT_WIDTH_Y_POS	7
+#define RM_MIN_CONTACT_SIZE	(RM_CONTACT_WIDTH_Y_POS + 1)
 
 /* Bootloader relative info */
 #define RM_BL_WRT_CMD_SIZE	3	/* bl flash wrt cmd size */
@@ -335,6 +337,7 @@ static int raydium_i2c_query_ts_info(str
 	struct i2c_client *client = ts->client;
 	struct raydium_data_info data_info;
 	__le32 query_bank_addr;
+	u8 report_size;
 
 	int error, retry_cnt;
 
@@ -344,6 +347,17 @@ static int raydium_i2c_query_ts_info(str
 		if (error)
 			continue;
 
+		if (check_sub_overflow(data_info.pkg_size, RM_PACKET_CRC_SIZE,
+				       &report_size) ||
+		    data_info.tp_info_size < RM_MIN_CONTACT_SIZE ||
+		    data_info.tp_info_size > report_size ||
+		    report_size / data_info.tp_info_size > RM_MAX_TOUCH_NUM) {
+			dev_err(&client->dev,
+				"invalid report sizes: packet=%u contact=%u\n",
+				data_info.pkg_size, data_info.tp_info_size);
+			return -EINVAL;
+		}
+
 		/*
 		 * Warn user if we already allocated memory for reports and
 		 * then the size changed (due to firmware update?) and keep
@@ -355,7 +369,7 @@ static int raydium_i2c_query_ts_info(str
 				 ts->pkg_size, data_info.pkg_size);
 		} else {
 			ts->pkg_size = data_info.pkg_size;
-			ts->report_size = ts->pkg_size - RM_PACKET_CRC_SIZE;
+			ts->report_size = report_size;
 		}
 
 		ts->contact_size = data_info.tp_info_size;
@@ -431,7 +445,7 @@ static int raydium_i2c_initialize(struct
 	if (ts->boot_mode == RAYDIUM_TS_BLDR)
 		raydium_i2c_query_ts_bootloader_info(ts);
 	else
-		raydium_i2c_query_ts_info(ts);
+		error = raydium_i2c_query_ts_info(ts);
 
 	return error;
 }


