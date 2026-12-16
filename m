Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443893;
	b=j/OWLB8sUhnbbA7uJTPpu00lh924W6l4GMjMaNUXqJXQ+omcL3mU2ryHtO16l0TTaytw
	 bShJd4LyP5vx7c9N6Ywnzttc9fIkMzQSeoXPaJYLKduFybY/zqalRoM+QPKQmOoYkE/bb
	 wZqnRILoWW+88iKF6fvZoJTtvNwDvm+4jbNhh7sQ3TGNX3434TBJTTSj/O7GO84Zxrzan
	 Wd+CIvmD/BcMiFsXconbxEtMo/41AlnvpcZRIqcV2GpJCliV0WBL+/0zcHZ9rXNMjvCzX
	 VA/OOgRQYHR1Q1yGpcVggG7cTEYVbsCXhvXP9KYORw6DlX5YbVc/rjubXd9Iymhavyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vRPOECrBMPt7yzTyjJciTwc0tNFLM+87IIDnATq0g20=;
	b=YQe28A8yOUb4p8irZ2vCMb/PfeBYPHqWU9bi6aKtv6GGZV/EC6dKgLjJb4s5xky/S44r
	 cj3ZnmKIskMz/6yQuyx/m6knu8WciSrmOZYh9jp9vaKk0lv4OAZG8RR5dIfn2Zr03LAvz
	 LnqfmaY+HpV/jJftZ+iUq8X/J78JQRg7+z3TM3Tsyx1kPyRq+mOLYRMOcUXj0Y65tWPsf
	 UYNxiBRHJVsWH7l3kr0UJdWkjuTClJ5HvnPyAuOm2SK6AXFDYyLvyZGoQXSkkfCy9xJkJ
	 /z4+NOGBf0GddeXEe9bwIWdNMOSst9cl3Ji06Mg13Za0aoSIV3G3dCsvRKkYBBcYgbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2uEJr1aK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EBC606A33A;
	Wed, 16 Dec 2026 17:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2uEJr1aK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D3E1F01562;
	Wed, 16 Dec 2026 17:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443893;
	bh=vRPOECrBMPt7yzTyjJciTwc0tNFLM+87IIDnATq0g20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2uEJr1aKd9zIk0qpRAD2R6UGyoaQvfnQZJAYcOQwvVKKvhOz/bes9WZ64V6JFSx13
	 oIUlA4IAxV2y4GRKBQPe77lP41lwPcStHoSfNmuOeKYMOW90B8gDD67mp9T0IBuWrD
	 gkCWXQ74J9/DeJcm7nGVARL7S+i7bDsKR95t3JD4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Muhammad Bilal <meatuni001@gmail.com>,
	Pooyan Azad <pooyan.azadparvar@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 548/631] Input: raydium_i2c_ts - validate report parameters
Date: Wed, 16 Dec 2026 15:52:04 +0100
Message-ID: <20261216145308.764819024@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


