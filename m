Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386629;
	b=hF+H70jCYaKi/sEERCoXPwL3TkOSDipizGWdFsCEpqofzbRL1sWTrfhqUMx2/rXa7h+Z
	 kkEK//AE7Pw3pr4cpv/Z+YYPCGGd+07MoDVl1aUm0Sj4aXebk1OcUtkCCA+4o2l2Ikqf6
	 vuorScLBwpZ8SaOMM44QvPilmc2lCnFppPcc1R57f99pxj0puliq+scI9CoTQxKfPbnVs
	 dwPZ5oI2BWt1mNJMLAt9wmdsx68oNRnauId4b+vkgVQ7WeieOfumEiKEc91m6ltgEVe3r
	 gATRqyB/ylwMkuvYdYWCg+Utj8ka9P+JqMpyLNUOD5Fmh2gCt3PEanyhSqKbS6Te3KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2efolkxg2x3IvmDcIIc4xZUkH0B7fiQ5FbG1YauoZtI=;
	b=2vny58ii1ZP8aTe5rI1i05ljR+JadO4jbUdLkLiK1SdutOMiu1OotAa3egB0lAFyIOE2
	 KK7K9o3sQI44XBzo6VFk3v0vda0ylxgtqxp3TGDpqRKxY7kM2ryMw7cpXS0vwSGJKMCrk
	 TLJLwSC0/zF4MCYBhVvd+/CsuAzQDKk3FXrlDtA99Z/yYz9uW59MmF679T5JPYGaM3QNd
	 Huqc0qiQD+0QHlLA8MmL+13G0JzL6C93xoBLaN/pmtJp2La4qO+3i8kHFUphsmTBUM/I4
	 MlxM7Dmxh/72EdYCEJJJ1dA9Gj3JBeHyTYdN4TDprj+j10BysNkMIzvzc/jp1w4809Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KDDf4pYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74103606A322;
	Fri,  4 Dec 2026 12:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KDDf4pYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0E971F0092C;
	Fri,  4 Dec 2026 12:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386629;
	bh=2efolkxg2x3IvmDcIIc4xZUkH0B7fiQ5FbG1YauoZtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDDf4pYP2MceJN4TWu39XhH75x6AcCawG3cj5TkYrzfSXz2iSRRB6xGbCvBzefVfm
	 SXOEueHQahJLDo6w8H7F3AJUZN7W83iXoIcv9aBIBCuGLwyyCwpOtwJES5Xz4xp43u
	 QUD515CO83D/1WXOA6tRHyfMVgJYtdH/olwxGyEM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 1045/1167] hwmon: (nct6775) Fix swapped temperature tolerance register writes
Date: Fri,  4 Dec 2026 19:07:52 +0900
Message-ID: <20261204100729.419435657@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

commit 3cc60eb1b9aa07da81593f8f027efefb67185144 upstream.

sensor_dev_template_pwm_temp_tolerance uses index 0 (backed by
REG_FAN_MODE via pwm_update_registers()) while
sensor_dev_template_pwm_crit_temp_tolerance uses index 1 (backed by
REG_CRITICAL_TEMP_TOLERANCE). However, store_temp_tolerance() checks
if (index) with inverted branches.

As a result, writing to pwm*_temp_tolerance writes the new tolerance to
REG_CRITICAL_TEMP_TOLERANCE instead of REG_FAN_MODE, while writing to
pwm*_crit_temp_tolerance updates REG_FAN_MODE with temp_tolerance[0] and
leaves REG_CRITICAL_TEMP_TOLERANCE unchanged.

Invert the index check in store_temp_tolerance() so index 0 updates fan
mode registers via pwm_update_registers() and index 1 writes to
REG_CRITICAL_TEMP_TOLERANCE.

Fixes: cdcaeceb74ff ("hwmon: (nct6775) Add support for automatic fan control")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/nct6775-core.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -2958,7 +2958,7 @@ store_temp_tolerance(struct device *dev,
 
 	mutex_lock(&data->update_lock);
 	data->temp_tolerance[index][nr] = val;
-	if (index)
+	if (!index)
 		err = pwm_update_registers(data, nr);
 	else
 		err = nct6775_write_value(data, data->REG_CRITICAL_TEMP_TOLERANCE[nr], val);


