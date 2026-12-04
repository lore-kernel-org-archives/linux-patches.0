Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389310;
	b=4zXRGZVhztuWMoaV72ELi4S/EiIk08+C5dBoDiyBtkxGSiHE1/wpFCQYH+uMd1S/KKql
	 gXmiosr0N7WLf2JHUS0hkRxFk3CznQjfVEMRelh4lKRZxSdi8uxWyAARJij/yx2kuWF5m
	 sgdvf2CmFM5sLzwYImqTbON7tqdZcGqzaeZNuKXtD5lz3SA+1FFLYcZUVPBdk8Lluhyk5
	 rDv1HES3P5LckMVQnraQXEIGHbau8IdL2keh9ekqIrplYWS6bHS0/Hq2nnduFGMs+z1lF
	 nylpa1vSv8yJML1H7ImRoFSopwJNEWt/sI9fpNkZzNzLpbVsnwnNMLgx3b8Bxosd3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vbBLVypUWB3MZ9s4dTwBpeXn0RGErvI5sG+KgJQ1p6w=;
	b=kpi5GSDoVf6fbPOYaBWudD+zLGbJyZ7s+HvgX0Tg1Znfy8RQAaeO5ehW4U0yUWxuvJ8n
	 2g0rIiKdPBHCuE2sdDCJ1CuwrYQuGFPkKuQM7K5COKP+t2fKQxdl1Yx17YKbDRFwnz3pL
	 fkL2j+YPVXDfQGRvtHZ4JoTA/N21iLpJB1pzTIBy+2CdZJy6MlotvbkdWNfzhT9T18CP0
	 qG6bD+D/Sb73OvS6gzosE4dVreDvtgp04Of+lVzZwq4zfxdc00PuqXQYB7pBsBP8Go239
	 9t81OOy6oFLghPFkP6TvgV5tI2KMGwWc0dQ6iFS3totDtDyDlyY/IYLpMcr9UX5tOog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fV2sr7Dg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1BB606A322;
	Fri,  4 Dec 2026 13:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fV2sr7Dg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2B01F000C2;
	Fri,  4 Dec 2026 13:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389310;
	bh=vbBLVypUWB3MZ9s4dTwBpeXn0RGErvI5sG+KgJQ1p6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fV2sr7Dgb7NrcHMrMe8l+6SePMHnw7QrxXZm+VioIY7LdJIYs7M402/u7HwdS2bk7
	 hs/JPrwuT/T9hr/ltDwwVeD4n4YAgtIWTkLaHEY1+WV4mEEbfjhwKGpSKPLanlevyR
	 XHhHAJVt6NDudJL4H8MlU+N5W9UlGAnoS3qi91P8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 0945/1059] hwmon: (nct6775) Fix swapped temperature tolerance register writes
Date: Fri,  4 Dec 2026 19:07:56 +0900
Message-ID: <20261204100708.500951967@linuxfoundation.org>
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
@@ -2957,7 +2957,7 @@ store_temp_tolerance(struct device *dev,
 
 	mutex_lock(&data->update_lock);
 	data->temp_tolerance[index][nr] = val;
-	if (index)
+	if (!index)
 		err = pwm_update_registers(data, nr);
 	else
 		err = nct6775_write_value(data, data->REG_CRITICAL_TEMP_TOLERANCE[nr], val);


