Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382470;
	b=SCgYYYDazQpvl7m2LFDY/nWwwY7BG87Y/GNlj2n7IknkCt3NjP4sMTvK/ofRHcGJYwwZ
	 0rG/7dUdPDs/ff9d6bisPaGGtwZD4c3SMy9pESG8Vyv4kRBtpuD9oQicK8PmMW5QbmwR5
	 K6Wsr0vDGmUe2RLpQbD7qmGECl8HkSddURGyOfdDrfHdoeJppCe6l6P4J3OAotvWwY+Mf
	 QKFRXp98GLn8TUHvOvj4yiiv/R6SMADB12PZsbRPRQldM1GCBzFMIbnCXq0xRwVZv9eCr
	 et4sWXtHRX9R/vacTP9t1ZOVcXvsMYNFJt/IMoiL/gC/m/2Mk/gy8I4KEkFZpKAKPzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wm1M6YY6Z1S5ggTpr8Jg2BYnBVHCizdB6WD/D9aZiiU=;
	b=n1A8VvpTxpD6sb1nCzhjWjcS0masbzhGJBCAXid+2/RHWFXOngoh/14pKeV8r/yovay+
	 vAqYThHVPPI7UtIEPM5yOMq7xxG857oS19APzmPlwlzuUphOCYFo4Fmh8VDq7yHwSSg2f
	 CuwqJOUq8HRfQqbpebQt+3rBtauWzyXuKdEDZlMurjnamkL2CnWacvFMVy3DXJVxUYxcV
	 TsLhQ35WJM3Z+7xEsEHY+Midl8UX586vkkJNFDR4Bjz2tCEa5Xa43RV0dalWH4t0RunWz
	 KvmFp78Ev4+xJbSz2aSgf02Ek9rahI/bPZ2VykYfBqi4YspVwUMjkeqY4ZxUTK7gfLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Sh/F1P2P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A102606A692;
	Fri,  4 Dec 2026 11:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sh/F1P2P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0231F00897;
	Fri,  4 Dec 2026 11:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382470;
	bh=Wm1M6YY6Z1S5ggTpr8Jg2BYnBVHCizdB6WD/D9aZiiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sh/F1P2Pn8/uZ5ae5GElMkXfhFZZ+dNBapUkrUWTwMqh9dgBQtPbe0oFB8Cm94XYD
	 WNLIgqx5IjuSGWyzTk1NXZDYNq1qpJHgWINlc/YFSvR+cl8NPR+oNgUgYjJppgOiks
	 1/i2IhW+VtL13CscVZXlTePs6GPb0aKtDj6fC324=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 451/703] hwmon: (nct6775) Fix swapped temperature tolerance register writes
Date: Fri,  4 Dec 2026 19:05:50 +0900
Message-ID: <20261204100639.788717038@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


