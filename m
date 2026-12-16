Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435934;
	b=oUVNYw4gsjpbL7LPygIo02cudw+4alXjc+H56IaMwkzzkJuvt7EJLr8h/Os/RBnVPLkd
	 N0WjeFJHFiugbZFff99hnX5rH9HPNFizNt0krQCEpCfQCkZJrVaJdrp6VWZyO40lvZ0Dn
	 jux+BR7vjV1bRVxGEbDaBlCCECIf+00qzG39U/Tp6z2J+fAoRz/p6OjlabDBEy0duae1s
	 5RX3s/eu57e2DrDqvDcb/PD8pKMdOiSckQEXKt9kk5ifQ2aa2jD0DLBW/YL0M+N5MFZ7a
	 Lx80YQGsAMxCU6IIQmm0un2zb661pKl2mYiJBTBT0AiIqiuCSGbaXT34eqI4/a5mleg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UaqLIgjHeZXJsLl21NrDkG8TFt19lIMZefi6P7zXmWU=;
	b=1YIRAdcMCRXnIMYMkLMC5a2mtd7f96LHvA6oiAhSrqZQ0/cPGImwV8288XJ7d3wh8dBa
	 X8qFkaq2HFRhOnxpUijEgHhrioCMAVXUN7T3XJRftcM8s1ef14QDnhmmgrwzsxY5m/BtQ
	 TS3wY/fEbLHgA3wUjHAs+1UGx8qMElApLE0CrQQNyeV70FcfCyMJJ/hGezegDB0JDGkZ6
	 fMiVJhkgbc6ZMStkK87tn9CbtJ3RHlVd5lBtiGd2YA8nHfxs8rjL4ofnWf5zA9ivK1XOY
	 Oj7H3+LgUwa9Pm953b9rNWApfNHtdCfRuy0lO32N3T9DULXqMLK6rXn/ka2AQVoyINg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XAk7jHh+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF94606A321;
	Wed, 16 Dec 2026 15:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XAk7jHh+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FE681F00936;
	Wed, 16 Dec 2026 15:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435934;
	bh=UaqLIgjHeZXJsLl21NrDkG8TFt19lIMZefi6P7zXmWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XAk7jHh+CpWKRhpraOaoGCLG2TP/nrJ2TC4VqMKmFhJobwnuCZ5rk1Ezz6PIokyb4
	 dU5g/YjuZFGv47BNR9jmR91SuOubTw6kCj5Z96VDUndejh+UAEL+3GAfMF2J9zbt0R
	 z7maUy0O8A1b0rlGPqwjHwPzezWrEkw/Y7eRMhvI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Muhammad Bilal <meatuni001@gmail.com>,
	Pooyan Azad <pooyan.azadparvar@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0877/1124] Input: raydium_i2c_ts - validate report parameters
Date: Wed, 16 Dec 2026 15:50:18 +0100
Message-ID: <20261216145404.784282329@linuxfoundation.org>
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
@@ -332,6 +334,7 @@ static int raydium_i2c_query_ts_info(str
 	struct i2c_client *client = ts->client;
 	struct raydium_data_info data_info;
 	__le32 query_bank_addr;
+	u8 report_size;
 
 	int error, retry_cnt;
 
@@ -341,6 +344,17 @@ static int raydium_i2c_query_ts_info(str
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
@@ -352,7 +366,7 @@ static int raydium_i2c_query_ts_info(str
 				 ts->pkg_size, data_info.pkg_size);
 		} else {
 			ts->pkg_size = data_info.pkg_size;
-			ts->report_size = ts->pkg_size - RM_PACKET_CRC_SIZE;
+			ts->report_size = report_size;
 		}
 
 		ts->contact_size = data_info.tp_info_size;
@@ -428,7 +442,7 @@ static int raydium_i2c_initialize(struct
 	if (ts->boot_mode == RAYDIUM_TS_BLDR)
 		raydium_i2c_query_ts_bootloader_info(ts);
 	else
-		raydium_i2c_query_ts_info(ts);
+		error = raydium_i2c_query_ts_info(ts);
 
 	return error;
 }


