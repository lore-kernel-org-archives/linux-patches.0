Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389330;
	b=cH/BxYEmDSadF9LXdvPygwV88B5tC1TM3QbU6Qyc1kvsinL86VkCXe12dbmTg2Im6cui
	 oDvRDc6vC05LTDkwqnHDOB8mj6jKjmGzuDRodcPhMRGo/86cTKR5v7IGioUuk+3J1DVTN
	 mdqovaxzx5kqeSOmoO9uUOn2qRFS1t0bolTF0Q60nsvbErQOpAOFQr//WOOqU44Wfy+kC
	 6o4S/FJq6W39BAGkiRyyP9gHsXP54oW/LLQ4cvC1LEHBMeMTkS9GuQ6U1dIU0OCsquMRL
	 jQB7aSqiz8Kd0r/Xq1qbhgchTAzTNNBWrGi/b9OcWykylkCK6oGeBtlUJxjX8LbGUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKHEaeaqaWbAgDr7L/nBM67FIrfS3K+B+KxpvcO672Y=;
	b=ICTfL3+ntEWEi7CPlQyOrg8xKDe7FidIYidbcVWCww5Pp5P7m6ALgssgbJOPGTUbzxRH
	 GQ6ej4A0IjI8uEhJYo5bfKr81YxnuMhZmstWTfrMmkZ3JU6Ax0JHeWFVrf1+tqAd8X+L7
	 4UbdrMoAEtkEmzwO++s424hVpTxJmdssCv0YN5mki4apvB5LvjsENWPg5Wm+UqZTQJnRF
	 /FrGgiYuUb9i0kqkXEfc50pNZFZwOxOx1qAMlEoA3FyoUE3+MQxB+Ns2bECZEQOAIgB4Y
	 LUokSnx7t07atzuIBw1gaB9z8jcyXJ/ivOSrYsuDWVo5tDNeYo7UxH3ZD8z2YX1gQlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2F0WdJ9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F8E606A322;
	Fri,  4 Dec 2026 13:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2F0WdJ9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52EF71F00A0E;
	Fri,  4 Dec 2026 13:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389330;
	bh=KKHEaeaqaWbAgDr7L/nBM67FIrfS3K+B+KxpvcO672Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2F0WdJ9+uf1gnKtkTfpuad1r1uP17KJ7Lafuetd1lJUDO8T8verMgniNPodce4Io0
	 jjeW8KmSCDOnKqzLgMWtRumRpKgyXjnKYM6L8nhDlR1nQvOWsSYFvovJLP5PBjuSlM
	 4Vtj26by4+kC9cCt/aasPxKaBXxv+XlkUUn9x7zM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 0952/1059] Input: goodix - reject a bak_ref length that cannot hold the checksum
Date: Fri,  4 Dec 2026 19:08:03 +0900
Message-ID: <20261204100708.680287093@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Liu Chao <liuc63@xiaopeng.com>

commit b3249e446d47c65dc09611705ad4d0a7587405ac upstream.

driver_num and sensor_num are taken from the touchscreen config.  A
config with driver_num 1 and sensor_num 0 yields a bak_ref length of
0, for which devm_kzalloc() returns ZERO_SIZE_PTR.  That pointer
passes the !ts->bak_ref check and the subsequent
ts->bak_ref[ts->bak_ref_len - 1] = 1 writes before the allocation.

Reject a length that leaves no room for the trailing checksum before
allocating, and skip saving a bak_ref that was never allocated.
Without the second check a rejected length leaves bak_ref NULL while
bak_ref_len still holds the bogus value, and goodix_save_bak_ref()
then writes through the same index on suspend.

Fixes: 09182ed20c04 ("Input: goodix - add support for controllers without flash")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Link: https://patch.msgid.link/20261106075129.3106093-1-liuc63@xiaopeng.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/goodix_fwupload.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/input/touchscreen/goodix_fwupload.c
+++ b/drivers/input/touchscreen/goodix_fwupload.c
@@ -280,6 +280,8 @@ static int goodix_prepare_bak_ref(struct
 		driver_num, sensor_num, have_key);
 
 	ts->bak_ref_len = (driver_num * (sensor_num - 2) + 2) * 2;
+	if (ts->bak_ref_len < 2)
+		return -EINVAL;
 
 	ts->bak_ref = devm_kzalloc(&ts->client->dev,
 				   ts->bak_ref_len, GFP_KERNEL);
@@ -408,7 +410,7 @@ void goodix_save_bak_ref(struct goodix_t
 	int error;
 	u8 val;
 
-	if (!ts->firmware_name)
+	if (!ts->firmware_name || !ts->bak_ref)
 		return;
 
 	error = goodix_i2c_read(ts->client, GOODIX_REG_STATUS, &val, 1);


