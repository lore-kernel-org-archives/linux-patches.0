Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868561;
	b=GZzOEF495531ZH2RzkxmM8lqC8PqsRRupULdlyOdJEDt5oIp//ANVEvmL/4KiSWzDiz0
	 NNYv7dUDxEcPPRKctnI6vbPWwcG/nEeikZxLxmdF8DI6IEXiR1R8VOenFgOO/Sivt5zMO
	 iLmPBypHS21PbF0HqTkjgT0Caby5G0RUgO6BMrIge0pH3LSAyBEk9LBcdUHouLhNWNiYj
	 2x/zVKKNhaF77jcgKAfq5TQzyYEJ6LBr5BjsuVWOc3pxa/fFQ9wqkr3Upo6IAmBcMg5lA
	 ks/RXacbFTtSnsiLTX6CUrBNd6+4VpkKHkFyDHv+huP8buub4glRi/FQmWUqPG/CytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GF6f8HOJ90vca4iaW3z9wOGJ+sxBWCyF8nkeiZDN/x4=;
	b=FLmh4+EczTrQuGBXR72vjSJxNARUtpfaji3GBmlL9v/CHP5COugPDNZiLFAsUszki0FP
	 1mD1CEEHRyM2CrMg+xB+B7LiAGm28T5PpRiKZCNZ63RyG9m99AlhKuFxVIQhP1oBj5Fl7
	 lUVB/dQ2L0YQq22iyNggit7NQXg7LOLju9WOghxy7qDFGIOxNyRdfsGmzwCaLsLyZ+eTi
	 G5zi9PT9fAOF8fvXSviaVZzzon1AUeVW/OQRjc1R8fZpNbXaWwK0RmrC9IxAkj4zKKgdB
	 mKqOWKY+1NNaaR6NfHQwl9biAMYuKAp9kM+ZYPsVpovjHFDaBwZRHZZTVwnM9cd+3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b6COE8Pi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E55606A31A;
	Mon, 21 Dec 2026 15:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b6COE8Pi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00AB51F000D9;
	Mon, 21 Dec 2026 15:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868561;
	bh=GF6f8HOJ90vca4iaW3z9wOGJ+sxBWCyF8nkeiZDN/x4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b6COE8Pi8ptgQIZjICVKF5NFu+jbUqjb2YOIozSFvjjnd1zzCl8DLO6bNIXys8hrT
	 e2FxoFDMtkcn+pMvSf3eHDwVHmr+1cYBekdXkb18EOqF6PM9ZOa+mUrQEp2vzZTLz/
	 rFMgr/WjU1+jAM/fyJ15tH+y29b1GzeCLmgtev74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Syh-Xiong <1850029304@qq.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 046/359] hwmon: (adt7462) Handle TOCTOU in fan_show()
Date: Mon, 21 Dec 2026 16:49:06 +0100
Message-ID: <20261221155107.084219396@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Syh-Xiong <1850029304@qq.com>

commit 4e0acf8baf5f42b29bdbe4ef6fbc95b3a8cdb7fc upstream.

fan_show() checks data->fan[attr->index] with FAN_DATA_VALID() and then
reads it again in FAN_PERIOD_TO_RPM(). Since adt7462_update_device()
releases data->lock before returning, a concurrent refresh can change
the value in between. If it becomes 0 after the check, the division in
FAN_PERIOD_TO_RPM() causes a divide error.

Copying the value into a plain local variable is not sufficient: the
compiler may still reload data->fan[attr->index], and the unsynchronized
accesses to data->fan[] and data->fan_enabled remain KCSAN data races.

Use READ_ONCE() in fan_show() to take a single snapshot of
data->fan[attr->index] and use that snapshot for both validation and
conversion. Mark the corresponding updates to data->fan[] and
data->fan_enabled in adt7462_update_device() with WRITE_ONCE(), and use
READ_ONCE() in fan_enabled() to match the readers. This prevents the
compiler from reloading or tearing the shared values and addresses the
data races.

Fixes: c0b4e3ab0c76 ("adt7462: new hwmon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Syh-Xiong <1850029304@qq.com>
Link: https://patch.msgid.link/tencent_A3757CA1B21FE693C44DA1C45FAE727CC805@qq.com
[groeck: Alignment fix]
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/adt7462.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/drivers/hwmon/adt7462.c
+++ b/drivers/hwmon/adt7462.c
@@ -694,11 +694,9 @@ static struct adt7462_data *adt7462_upda
 	}
 
 	for (i = 0; i < ADT7462_FAN_COUNT; i++)
-		data->fan[i] = adt7462_read_word_data(client,
-						ADT7462_REG_FAN(i));
+		WRITE_ONCE(data->fan[i], adt7462_read_word_data(client, ADT7462_REG_FAN(i)));
 
-	data->fan_enabled = i2c_smbus_read_byte_data(client,
-					ADT7462_REG_FAN_ENABLE);
+	WRITE_ONCE(data->fan_enabled, i2c_smbus_read_byte_data(client, ADT7462_REG_FAN_ENABLE));
 
 	for (i = 0; i < ADT7462_PWM_COUNT; i++)
 		data->pwm[i] = i2c_smbus_read_byte_data(client,
@@ -988,7 +986,7 @@ static ssize_t alarm_show(struct device
 
 static int fan_enabled(struct adt7462_data *data, int fan)
 {
-	return data->fan_enabled & (1 << fan);
+	return READ_ONCE(data->fan_enabled) & (1 << fan);
 }
 
 static ssize_t fan_min_show(struct device *dev,
@@ -1040,13 +1038,15 @@ static ssize_t fan_show(struct device *d
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adt7462_data *data = adt7462_update_device(dev);
+	u16 fan;
 
+	fan = READ_ONCE(data->fan[attr->index]);
 	if (!fan_enabled(data, attr->index) ||
-	    !FAN_DATA_VALID(data->fan[attr->index]))
+	    !FAN_DATA_VALID(fan))
 		return sprintf(buf, "0\n");
 
 	return sprintf(buf, "%d\n",
-		       FAN_PERIOD_TO_RPM(data->fan[attr->index]));
+		       FAN_PERIOD_TO_RPM(fan));
 }
 
 static ssize_t force_pwm_max_show(struct device *dev,


