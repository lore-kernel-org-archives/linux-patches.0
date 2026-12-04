Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380962;
	b=QlIiUWDE0BeVXb8ZIALFcc8OeSPZQSzY6o7E+9qiYHt5GR2JBoMgbZ4B/OJiKpyoDavf
	 FIVwMHnGUeOOMJj4sDXzF88EOvPOGDvh0Y4nCjzI+4kpzQVo0Rj6bk+zcPTEpypvF7bO5
	 S4kXuQKnvrq+MW0nm2nK1U5rjdHldRAd9uzOsLL7dVFjrJ5shO8RxcRGohclaMjWnuXT3
	 pAsdq2iT1nhJc/jkGuwtIk+BwMumGhJf0PsBMcyiYw5bqGpsZbkWH3us4G2LqH9F6Q6hY
	 4ozsIr8UDTx+H2YiwvnkHiLmvTh91Yx+dQd6BUwPbiAmv9Dlg9h52fORZvV23CUL5bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380962;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EKT0PD1IHaNFHiiQCdRwJhdIFXtUhM6AFLPX15eJmlc=;
	b=gXUws8h0N+DgWBrF9lWefT6VKyXsSw8aSlNn1Yg0zxT3OlN9mPl0Ne6nldW2RngT4+JK
	 KOTYuDFzVp4/XLHo7M+EVxHHKhIWl1iurRbON/b6guxy3Z2FOs0Zlbpj4cA4tzTTGTq7u
	 G1QCbIG2gDbA5ibqlh/f3cbGu3cxgQI2QVGEY1WmN0ahQa77cs4WE2Qo3x1+iZne4QDDs
	 OKd9hjbiu9Bn4I1UsNKYuZCTyL3oTak0AtWVd459iUov0PNhn4xkDaCuEVKFRM6ic1KOu
	 QbWEKwIqtJMxgc77NrpTOz4Dkrz9OOLCsqVvYGwHEt2IoJp0EyQKfpMDUoowpskH4kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Iz9u3A6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16926606A33D;
	Fri,  4 Dec 2026 10:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Iz9u3A6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889BC1F000CE;
	Fri,  4 Dec 2026 10:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380961;
	bh=EKT0PD1IHaNFHiiQCdRwJhdIFXtUhM6AFLPX15eJmlc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2Iz9u3A6DOFlfHBXIyOr9DVotUx6pvjkzqiXzCZLAWRlnaf0LHt9wKVQISY0o5u7b
	 h11jUdS1mfAAVhbleVUhxJ+WjENegtJJIfiZqWj8QBOocmvsa4FQYIShk8FXJ+NA7J
	 4tpSox636fw9h1h7L8R265A+MQFIz3eam6ATB/Qc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 500/742] hwmon: (nct6775) Fix swapped temperature tolerance register writes
Date: Fri,  4 Dec 2026 19:06:04 +0900
Message-ID: <20261204100648.420722094@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -2960,7 +2960,7 @@ store_temp_tolerance(struct device *dev,
 
 	mutex_lock(&data->update_lock);
 	data->temp_tolerance[index][nr] = val;
-	if (index)
+	if (!index)
 		err = pwm_update_registers(data, nr);
 	else
 		err = nct6775_write_value(data, data->REG_CRITICAL_TEMP_TOLERANCE[nr], val);


