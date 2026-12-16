Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435918;
	b=BWpeAWG/wu4mYGkWQeTellKOcnub0gfh9SEwx5Oxib/Cbp3MK1Wj0QMkTz0TruPWVl+i
	 VQ9TmBNUAXucHjBO7GqNYAF/Z+o8x++NGkDXgGJ/QhAq2dVtdlFnYZ0VjJX+NYknbFStp
	 BI26mFERfsv+8C6mWU23nTSdV1En3hVSD2FZrsQTPxaXIz+jeLGQXlWx+9XwT7yyfDtWQ
	 sA/1/Wh5te2ajfQoZctLVCYfic8gx3iaXpBo+hu93EXTYhul+nDuLZHKsybSA5mOlktJL
	 2bab5EYGzqvxUGfR2zn4cZcoFHlKAUjghqs+thQID2Qqyx5agz8bF5FgdByIVGhzOTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sP4uDqB8THJbGGnDtLiGSIi71UU5XPLtWO8NJxHEtvA=;
	b=ZOzsy0wUYJP/kI10MNxrmQ8MQnAYRioYwHQ3ng/Hh8ux7F5y9A/RqMhqTIQF/6L92nEB
	 yHSlHQncvB40LiLhCODbG++CSUipfH9YaYEO9m4v8DzyK1jzWcQXhMCVgBj369HMqwj/3
	 +sk1yHR+YaztDFzO/9Pe+OLzTd/vePDWiigyvHIp2q0RPTfFrFIl7OZLLjysu9mubw2cM
	 qFJbI6gf7kSR3M4ZDZ+nFst02pRRjlAe3W65K2hUVtEwxBrNSMBxeHQzH2QUGzojxhfpF
	 RgCDzcT0v0DFugiNWJP9wjHe2CRgvtpXmkFTL1rVxo0mLDexLduOJPWEww2u6muHknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E7BEzJuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0DC606A321;
	Wed, 16 Dec 2026 15:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E7BEzJuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789431F00936;
	Wed, 16 Dec 2026 15:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435918;
	bh=sP4uDqB8THJbGGnDtLiGSIi71UU5XPLtWO8NJxHEtvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E7BEzJuP/qMBpL+YMnv7svYElGo1iWLWJK7bZrTwxTN+/83wp/Dn0szN2bWOCpt/C
	 hiSkZiByRcuwJ+td3Emv6ITXPbHlqtb1wIPoVRfBU2952zLioRLYgwaHWa1w74zn46
	 fexVnxl7/uqUpnVKUXNyP3jno1cm/eKONOoycU40=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0871/1124] Input: goodix - sync the irq controller while starting firmware
Date: Wed, 16 Dec 2026 15:50:12 +0100
Message-ID: <20261216145404.646236222@linuxfoundation.org>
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

From: Luca Leonardo Scorcia <l.scorcia@gmail.com>

commit a74c1c7406d06839d0eb15b69bca344e62e729fc upstream.

On the Lenovo Tab E7 (TB-7104F), which has a Goodix GT-912 touch screen,
the touch screen fails to come online after loading firmware, printing
the error "Error reading 1 bytes from 0x8041: -6".

Comparing the upstream code with the Android stock sources, the existing
call to goodix_int_sync should be moved between the upload of the firmware
and the watchdog restart. With this change the touchscreen is correctly
detected and working.

Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Fixes: 09182ed20c04 ("Input: goodix - add support for controllers without flash")
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Link: https://patch.msgid.link/20261124085058.128173-1-l.scorcia@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/goodix_fwupload.c |   13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

--- a/drivers/input/touchscreen/goodix_fwupload.c
+++ b/drivers/input/touchscreen/goodix_fwupload.c
@@ -153,8 +153,9 @@ static int goodix_enter_upload_mode(stru
 	return 0;
 }
 
-static int goodix_start_firmware(struct i2c_client *client)
+static int goodix_start_firmware(struct goodix_ts_data *ts)
 {
+	struct i2c_client *client = ts->client;
 	int error;
 	u8 val;
 
@@ -168,6 +169,10 @@ static int goodix_start_firmware(struct
 	if (error)
 		return error;
 
+	error = goodix_int_sync(ts);
+	if (error)
+		return error;
+
 	error = goodix_i2c_read(client, GOODIX_REG_SW_WDT, &val, 1);
 	if (error)
 		return error;
@@ -249,11 +254,7 @@ static int goodix_firmware_upload(struct
 	if (error)
 		return error;
 
-	error = goodix_start_firmware(ts->client);
-	if (error)
-		return error;
-
-	error = goodix_int_sync(ts);
+	error = goodix_start_firmware(ts);
 	if (error)
 		return error;
 


