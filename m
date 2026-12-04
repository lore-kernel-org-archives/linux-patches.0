Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381699;
	b=GZIzNx/SWnT52A1hMYxxidml/baPTTC4nUXtKso2oHOAvCkNVG2hAqQqZAJhd9TLZe3l
	 hmsSyA3R+QfAID0j8Nb6n5xdOmcthT4hjJLisVsbM4K+tYn6qI6ou6KXRsl2uXrcLwcMY
	 9uvHmi7ZUFZa+x9jYUc0XGx4QFWM/BfyYP/B/qJDPtxR2Iqfl6HDT/0QOd1AQcIn2cjtX
	 k1b6Tr028m0DpoTXiYSde2txJIs8Jt44uXQNvC4VJkLvnkofMOs3eutdCpnxl4w74WVAh
	 /SGCveRXTv9zrNWW367sNRWPcKkKHkbGJip4Fn89qtSBQbGqBvYDyNeYVKyqFCz51Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CKduvB+CNumhkymby/TepzVHDG5aeN7Gz4iYUzhJRaY=;
	b=qZokWGS3spQFzLwnTEl9SnQrqTDFSzTFhNid1YVn0blSwu9QxqPjzoZKRDek1dn0lFnM
	 2Qf2ZhFbCHFiscvA7u4CngL/YXZTtHWbYQqrtnfHNojfPzDP7YdvWs2nmixYsS5kw5ob6
	 K0pHO5COrvcMOKHlpMVrpKHiaV1AVTQjJ2r/xUIaaGGXRWr4thEvUb4xMv1qnRN9+iiKN
	 fqkbuYk5jUEJ6z2zB22kZEJBpT2LOfWH+08S2XeIM3+KWUz+UUc3xg/kGC9Gt2+gpHHX/
	 YYyKtDWW9gStMpzrv8tlyEKhef9nbU0bB4kXl6M3YfAPrpTtd1khO9c4Ax/q5IfM1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e5kyBP9F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F155D606A322;
	Fri,  4 Dec 2026 10:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e5kyBP9F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BFCB1F000CE;
	Fri,  4 Dec 2026 10:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381698;
	bh=CKduvB+CNumhkymby/TepzVHDG5aeN7Gz4iYUzhJRaY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e5kyBP9FxNRq6TMcScIBEmceCqTz4aCaOelUDjuzqhBBb3ZYhezsyy7N9SW22WY7S
	 SCOKkO6QetNysARv7Yb3W/ERfZTLmQc0jotXRixHV3BwZNjjZ6eAyQ1Zq52dzdJM/u
	 XCGhRrhXzloWmzLp/o5mNqB61A0DhqbvyTDrJJSQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christopher Hoover <ch@murgatroid.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 099/703] iio: humidity: hid-sensor-humidity: Use per-instance callbacks
Date: Fri,  4 Dec 2026 18:59:58 +0900
Message-ID: <20261204100630.413118995@linuxfoundation.org>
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
[ sashal: Context lines differed only in whitespace and offset, so the hunk was adjusted to match the existing continuation-line indentation; the change itself is otherwise identical to upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/humidity/hid-sensor-humidity.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/humidity/hid-sensor-humidity.c b/drivers/iio/humidity/hid-sensor-humidity.c
index be2338d5f4070..1286e6f5dba3f 100644
--- a/drivers/iio/humidity/hid-sensor-humidity.c
+++ b/drivers/iio/humidity/hid-sensor-humidity.c
@@ -16,6 +16,7 @@
 struct hid_humidity_state {
 	struct hid_sensor_common common_attributes;
 	struct hid_sensor_hub_attribute_info humidity_attr;
+	struct hid_sensor_hub_callbacks callbacks;
 	struct {
 		s32 humidity_data;
 		aligned_s64 timestamp;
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



