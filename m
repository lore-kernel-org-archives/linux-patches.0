Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442037;
	b=fxHF5GxKjydfk9kCzLVYpbb7Ohji5hyCL7lrngvYTa89aQxItPZFcOY47l4pHV2XH1bZ
	 xY5snwiJSIm3Sst7hqFSWOuKi5UydX45s4sSl5Yy5Ybzl3iuIN8EA/gM13UrIdRGCEuep
	 Y/OfgxUQrni7icF72JOl4uqWh78dPqTH2eJQgsxZf8/jn/FwGzYV48mB+UpetSyfqdwuA
	 qkQZ/OfXDeQygDFihUCnNkltH+vHT3d2nli6rfbeYCkk3BPYGtOqgrJIQz/2JkXA1QJpZ
	 iP/j0eUlGgwCl87QYyGG4DAB+Oyyi1S1i4hqDNbAEXJa6fmaas3qZjM11CiKrotn9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1mdllN9UbDJY7nMxiD3Xtt8uIYN6Oz9iKdab/cnP8H0=;
	b=ely02VSLKOu4a2OU+DXr/7AfGW0ZkgiOQXaQVneH4AF4lTYBlZtUl2Or3qtVyDrmtTxY
	 j2DiCZc70BsT8p1PydGS8poGfcAfa3+/N1g5+kROu+Sv1AB3HV8zGUssI8RhD25EMw5na
	 Jv0acuXdNc749jq4+LDT0Lha1kCDgD6T3e7gWUL4uAaX2otWlNqq6L5Pb4C2+q/UIC7l/
	 seUW8RoA+7uqIi3xUSoq/tqJZ8aYjEVVxmgNdDeRi55q40XjBvNKy+3XrIfrx/G7T7d+8
	 WY+8htZ9pKKqm52El6eLi27f4tOyi/31iLaOgiGdb8CYHj09aAWQ12cZap5cdVt9h2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iU12jS7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD90B606A31D;
	Wed, 16 Dec 2026 17:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iU12jS7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CFF21F00936;
	Wed, 16 Dec 2026 17:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442037;
	bh=1mdllN9UbDJY7nMxiD3Xtt8uIYN6Oz9iKdab/cnP8H0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iU12jS7qymJiHAVbdIFLkvt5xivf8zSa3M7ERa9lghAYwiyOSbr6XwkQ1vL61//Uy
	 lKc5VUEJVkG3++39RuN6G28+TEUTllVsPrEQxxGSxqS1DmSryJ54Jqc27cJTlldwoo
	 OlJtOySJrErLkW9cJWZrUvsIIDgZFxUraHZQjiWA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 639/747] Input: cyapa - validate firmware image size in cyapa_pip_check_fw()
Date: Wed, 16 Dec 2026 15:51:49 +0100
Message-ID: <20261216145322.725405495@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 084816d2c8c16e45ce208a5a245355912deff644 upstream.

cyapa_pip_check_fw() parses the firmware header, the trailing
application integrity record, and the application rows without verifying
that the supplied firmware buffer is large enough to hold them.

A truncated firmware image smaller than struct cyapa_tsg_bin_image_head
causes an out-of-bounds read in cyapa_pip_fw_head_check() and can
underflow the unsigned size subtraction in
cyapa_get_image_record_data_num().  An image containing a valid header
but zero complete flash records causes image_records[flash_records_count
- 1] to read before the start of fw->data.  Finally, an image whose
metadata specifies an app_len exceeding the available application
records reads past the end of fw->data while computing app_crc.

Validate the header size, ensure at least one flash record is present,
and bound the application row count against the non-integrity record
count before dereferencing image_records.

Fixes: 5812d3067294 ("Input: cyapa - add gen5 trackpad firmware update support")
Closes: https://sashiko.dev/#/bug/linux-cc76de59-950f-4e64-b49e-7605164e02a9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-3-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/mouse/cyapa_gen5.c |   31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

--- a/drivers/input/mouse/cyapa_gen5.c
+++ b/drivers/input/mouse/cyapa_gen5.c
@@ -1206,7 +1206,7 @@ int cyapa_pip_bl_enter(struct cyapa *cya
 }
 
 static int cyapa_pip_fw_head_check(struct cyapa *cyapa,
-		struct cyapa_tsg_bin_image_head *image_head)
+				   const struct cyapa_tsg_bin_image_head *image_head)
 {
 	if (image_head->head_size != 0x0C && image_head->head_size != 0x12)
 		return -EINVAL;
@@ -1239,8 +1239,9 @@ static int cyapa_pip_fw_head_check(struc
 int cyapa_pip_check_fw(struct cyapa *cyapa, const struct firmware *fw)
 {
 	struct device *dev = &cyapa->client->dev;
-	struct cyapa_tsg_bin_image_data_record *image_records;
+	const struct cyapa_tsg_bin_image_data_record *image_records;
 	const struct cyapa_tsg_bin_image_data_record *app_integrity;
+	const struct cyapa_tsg_bin_image_head *image_head;
 	const struct tsg_bl_metadata_row_params *metadata;
 	int flash_records_count;
 	u32 fw_app_start, fw_upgrade_start;
@@ -1249,16 +1250,25 @@ int cyapa_pip_check_fw(struct cyapa *cya
 	u16 app_integrity_crc;
 	int i;
 
+	if (fw->size < sizeof(*image_head)) {
+		dev_err(dev, "%s: firmware image is too small.\n", __func__);
+		return -EINVAL;
+	}
+
+	image_head = (const void *)fw->data;
+
 	/* Verify the firmware image not miss-used for Gen5 and Gen6. */
-	if (cyapa_pip_fw_head_check(cyapa,
-		(struct cyapa_tsg_bin_image_head *)fw->data)) {
-		dev_err(dev, "%s: firmware image not match TP device.\n",
-			     __func__);
+	if (cyapa_pip_fw_head_check(cyapa, image_head)) {
+		dev_err(dev, "%s: firmware image not match TP device.\n", __func__);
 		return -EINVAL;
 	}
 
-	image_records =
-		cyapa_get_image_record_data_num(fw, &flash_records_count);
+	image_records = cyapa_get_image_record_data_num(fw, &flash_records_count);
+	if (flash_records_count <= 0) {
+		dev_err(dev, "%s: firmware image has no flash records.\n",
+			__func__);
+		return -EINVAL;
+	}
 
 	/*
 	 * APP_INTEGRITY row is always the last row block,
@@ -1295,6 +1305,11 @@ int cyapa_pip_check_fw(struct cyapa *cya
 		return -EINVAL;
 	}
 
+	if (fw_app_len / CYAPA_TSG_FW_ROW_SIZE > flash_records_count - 1) {
+		dev_err(dev, "%s: invalid firmware app length.\n", __func__);
+		return -EINVAL;
+	}
+
 	/* Verify application image CRC. */
 	app_crc = 0xffffU;
 	for (i = 0; i < fw_app_len / CYAPA_TSG_FW_ROW_SIZE; i++) {


