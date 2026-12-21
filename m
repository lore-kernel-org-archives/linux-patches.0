Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869608;
	b=o3bcx5QNiEuMpV8eGka949DfSbhqrN2CufWeaZ1tFNxyZxeXquDp35YSxJQsh4Ep+INS
	 n5aM4rTxMpQrP/KwpwU7oUGtui60au3VulHMBLHnZV8UnhIFOgAfOZDQn8Trn9Uk6SZyw
	 3oIWsv1qys3l5XBq3YMqoihqToE6vsZSzcjIjV8GhugRbLDNbzdmrbL6L5AfuB0H7se6o
	 zxhhXILacLOBZhVwIEXp4opm78WDeHLGW+EX2bKnMz3yjmgD4i7dkHJ1kHUrt31l42kqi
	 LyWxzEi6I0SzRbKi1h4k/YX6JxJoHr8xY5lSJSvmCOF1wyeVFgmVEuPYC3wCjSBiGwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HTiZ0KlB7vguqlhikiI7HZt2Bm7JR38DkYG2DkqiBuA=;
	b=4GqlXNpcOwY4l9RpAilTj9e+ng2vzP9FZDhjMicq6WR+YjkHerQM444oE0khcMcY6HkC
	 9GB0SkFnUN/+ygXuUlFtfmb35aJqTeoYtadqOHl6gg6ELFgeHEHn1fYeOSEMA6Jg4DUBG
	 HzCDxJv4SNeF8oi8iuW1af5aK8vnAiWTzzFxYX4NrVzvLkcxIPd/Nwp6Ka9eTzfU9Ecek
	 o3WQzzo8U6QCMzdz9B4c42RMK5n2AypfwtLyv4QGkuP3GiWrRr8rfgwR5A34JzJN9OPtc
	 le143ZIVQXNXsJhCySjoPSlP89JzBSm17t3glAhgcM8nZeVJIiG1RkX2Kfnr+A5Wx9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gK7n51an;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43628606A31A;
	Mon, 21 Dec 2026 16:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gK7n51an
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55E41F000D9;
	Mon, 21 Dec 2026 16:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869608;
	bh=HTiZ0KlB7vguqlhikiI7HZt2Bm7JR38DkYG2DkqiBuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gK7n51annZE1IaIF6rRsDU6yhaPZsEHjpxHSwSVSJjshhJHC3Doz2B/drxvZ0TeQ6
	 tQrfrS/TWF7x9mSkX8RyDK2FBr/XKBTHlbo0YbgPVoaitZvTHIFxnf2to0rtany6aN
	 hON6O/G0OWdEnCJQjTyt5mEchdKqObE/nA/XKaok=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 104/336] Input: goodix - sync the irq controller while starting firmware
Date: Mon, 21 Dec 2026 16:50:45 +0100
Message-ID: <20261221155105.752200401@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Luca Leonardo Scorcia <l.scorcia@gmail.com>

[ Upstream commit a74c1c7406d06839d0eb15b69bca344e62e729fc ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/goodix_fwupload.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/input/touchscreen/goodix_fwupload.c b/drivers/input/touchscreen/goodix_fwupload.c
index 888da7538c065..642a632d363c5 100644
--- a/drivers/input/touchscreen/goodix_fwupload.c
+++ b/drivers/input/touchscreen/goodix_fwupload.c
@@ -153,8 +153,9 @@ static int goodix_enter_upload_mode(struct i2c_client *client)
 	return 0;
 }
 
-static int goodix_start_firmware(struct i2c_client *client)
+static int goodix_start_firmware(struct goodix_ts_data *ts)
 {
+	struct i2c_client *client = ts->client;
 	int error;
 	u8 val;
 
@@ -168,6 +169,10 @@ static int goodix_start_firmware(struct i2c_client *client)
 	if (error)
 		return error;
 
+	error = goodix_int_sync(ts);
+	if (error)
+		return error;
+
 	error = goodix_i2c_read(client, GOODIX_REG_SW_WDT, &val, 1);
 	if (error)
 		return error;
@@ -249,11 +254,7 @@ static int goodix_firmware_upload(struct goodix_ts_data *ts)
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
 
-- 
2.53.0



