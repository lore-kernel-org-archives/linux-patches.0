Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386100;
	b=dK2j+g6ESZWDy3tM8MVGLoepaJoKfbM3pHBVkjpZ2RYQghyzRYZky1owvq2usKQcHpHe
	 fiTrAPUeRjxZpQRK5zRsDZ40Hv3xuqVk95q8PjjEGQXJSIHAYLTwEPU6woXFq/QUyqNgt
	 +8iEZYAtJ99+PYHb2qo6urcRrLSlsPh0tbVeizAWSnLRpVpWukTO0oY03Lfp6JW1eGDSQ
	 VxubHk+FvEEQ2mvHBfZp2+pDJFk6pNneY2x+41Y++Tyu9ZJEKlOgYhdPu9jIbya+qHPwC
	 J6V1YHORVtOQo9XAPVEbhc490KzV4vss+E3HFfDVQCFAICZexmIZs/G64Jqnc3nDGzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x/UfvSkPQW5Am1ZHVZxjwFKgmqgwWdwF7AHmLX6lWQ4=;
	b=sPMEabqNE22C23oXbEGcl5moFOMZ+Q8Ax+br1Hga2YqpWfNjwdtd9kBj5AO/qovLuOhC
	 IP6266LUHGp9Vil4sfWXJgU+91VqFNm/FTBg79o6V/2MeAI4bUGKnTdLV6j2o1TlUYuBu
	 L6Dp0DsaE33fKIekZr+Bx4m+3Jh6ZMF/iouhyvNCBcPSVd5DVjVNI4rNY8/gqhVp+Uzt3
	 4UuqMOjS9ng+6kexsfjmsFNvVmZ0u5DTfoKQHZj7MakFQ9VoRWmFT2bjZHtGjC2iTh5uO
	 gZylEd4I2hyv4yyRFvhUDkODaN2zqa1amYoIDYeR7fi4Zi/iStAtYExEmweJprcr0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Tlck/2aR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16952606A32C;
	Fri,  4 Dec 2026 12:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tlck/2aR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84AF61F000CE;
	Fri,  4 Dec 2026 12:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386099;
	bh=x/UfvSkPQW5Am1ZHVZxjwFKgmqgwWdwF7AHmLX6lWQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tlck/2aREyx54dktJrqfS9sjWz6SmOhgY7EN/yYWtq2H+lCL13DfQI5MuG5PiW9ON
	 jVCO3reBnb/WkVjf3kpa7cpQH1JKtT8uylMZH764b1zo+4i1XdLAFdLGDMLlPzhEJc
	 TZhtMVQX13N71hJiwyWskHynMaFRkYG2Fxnoehq8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christopher Hoover <ch@murgatroid.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0827/1167] iio: humidity: hid-sensor-humidity: Use per-instance callbacks
Date: Fri,  4 Dec 2026 19:04:14 +0900
Message-ID: <20261204100723.662505711@linuxfoundation.org>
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

From: Christopher Hoover <ch@murgatroid.com>

[ Upstream commit bbe4f3f668babc9443fc1f075695e43e17ca7976 ]

hid-sensor-humidity keeps a single static struct
hid_sensor_hub_callbacks for all instances and overwrites its pdev in
every probe, so with two humidity sensors, input reports for one are
delivered with the other's platform device, and a NULL dereference
follows once that device is removed.  The same bug was found in
hid-sensor-temperature, which shares this code.

Keep the callbacks in struct hid_humidity_state, as the other HID
sensor drivers (accel, gyro, als, ...) do.

Fixes: d7ed89d5aadf ("iio: hid: Add humidity sensor support")
Cc: stable@vger.kernel.org
Signed-off-by: Christopher Hoover <ch@murgatroid.com>
Reviewed-by: Joshua Crofts <joshua.crofts1@gmail.com>
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
[ sashal: Adapted the timestamp field from aligned_s64 to u64 __aligned(8), and fixed the whitespace in the sensor_hub_register_callback() argument alignment. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/humidity/hid-sensor-humidity.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/humidity/hid-sensor-humidity.c b/drivers/iio/humidity/hid-sensor-humidity.c
index fa0fe404a70a2..b13b20a36ddfd 100644
--- a/drivers/iio/humidity/hid-sensor-humidity.c
+++ b/drivers/iio/humidity/hid-sensor-humidity.c
@@ -16,6 +16,7 @@
 struct hid_humidity_state {
 	struct hid_sensor_common common_attributes;
 	struct hid_sensor_hub_attribute_info humidity_attr;
+	struct hid_sensor_hub_callbacks callbacks;
 	struct {
 		s32 humidity_data;
 		u64 timestamp __aligned(8);
@@ -184,11 +185,6 @@ static int humidity_parse_report(struct platform_device *pdev,
 	return ret;
 }
 
-static struct hid_sensor_hub_callbacks humidity_callbacks = {
-	.send_event = &humidity_proc_event,
-	.capture_sample = &humidity_capture_sample,
-};
-
 /* Function to initialize the processing for usage id */
 static int hid_humidity_probe(struct platform_device *pdev)
 {
@@ -240,9 +236,13 @@ static int hid_humidity_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, indio_dev);
 
-	humidity_callbacks.pdev = pdev;
+	humid_st->callbacks = (struct hid_sensor_hub_callbacks) {
+		.send_event = humidity_proc_event,
+		.capture_sample = humidity_capture_sample,
+		.pdev = pdev,
+	};
 	ret = sensor_hub_register_callback(hsdev, HID_USAGE_SENSOR_HUMIDITY,
-					&humidity_callbacks);
+					&humid_st->callbacks);
 	if (ret)
 		goto error_remove_trigger;
 
-- 
2.53.0



