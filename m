Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388771;
	b=yjtQ4mTOPiAwhwsLXAy27hEez7fbzOjaW4hoeMM8q+uOZUeZMCP6JJ3YFULlEZMI1Rtx
	 +2/XNs8ztUAvB0g5ac7Y/fAaf0OUc5mRPRD/XpK4cj8zgaDfxt+rmigw7IoFnJU6nb3qp
	 g7MvJaeWnnKPtl7rFXIeDDMHV5Fwh6pk3EeXxdAAIo+ixK47OA/cBkomLzRf3EMzVuX1S
	 P+9bYuY2ENbFGuGGhO4kwH/gpe+JitBytXCEdOgeEPrUMOxLhIaPIRDabB8DdN1gStmtL
	 pr7/8CBN/uZyGK+dXBCvPmAAMOPhtEWphSA2pioSBQk8C924avuE0+T1oger1QdBxcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=75QW2XTmfA8Il4SHuy41vMLWLHMxcpxCEok4gBWGORQ=;
	b=r+x0b0xmdszYx1hytDBTAjdM4kiwKD0WA7PyJBwQFidt3Np0dTs5RgK78CIzjhZp7563
	 harb/7W9hUTl0SFgq7x6mmL7JuFei931a9DfWeH6Gwg+XHFvPAfmvAYBuvtd9p0nNRP/N
	 VlFn5sQ8JgdoOtXq9dqJxNNwmefhjTkt9Oma7Bnt4wjVc3ThQWjG0uNxWF+Dq7kYceTIW
	 yGfZMmeDAgtJgUTe53SWU/GLufBxhPq8xzA/kftDoBCR5vuNxbo/IOJcM72QdK++8h45n
	 rg32CdYVfcNN7ujUGLCqAq7aIWM2QjnFmxDGCOx6K4Qd8X+eUH/U0pKCqvwyqZq08sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=amyLJc1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B287C606A32D;
	Fri,  4 Dec 2026 12:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=amyLJc1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24DD1F000CE;
	Fri,  4 Dec 2026 12:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388771;
	bh=75QW2XTmfA8Il4SHuy41vMLWLHMxcpxCEok4gBWGORQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=amyLJc1DVRw8ARN+o/li1APrC0GxCI99DhFk/lhPsbaR/vijBEWMSxvEKGiTkcBtP
	 7HBViW1T2DHhIH0VOZxyerqV9xJ5KPMxZ0Y1xjMoqjBogz8+EoHdpUmE1YtjnTIf8W
	 D9XofdDg5eJLUfaVUq3uXLenvKpv7njmxG4bPr3A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christopher Hoover <ch@murgatroid.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0746/1059] iio: temperature: hid-sensor-temperature: Use per-instance callbacks
Date: Fri,  4 Dec 2026 19:04:37 +0900
Message-ID: <20261204100703.314999834@linuxfoundation.org>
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

From: Christopher Hoover <ch@murgatroid.com>

[ Upstream commit 36eeb26031e90eeb81bbac3d3acad61d23fcbdf3 ]

hid-sensor-temperature keeps a single static struct
hid_sensor_hub_callbacks for all instances and overwrites its pdev in
every probe.  With two temperature sensors, input reports for one are
delivered with the other's platform device; once that device is
removed, platform_get_drvdata() returns NULL and
temperature_capture_sample() dereferences it:

  BUG: kernel NULL pointer dereference, address: 00000000000003a8
  RIP: 0010:temperature_capture_sample+0xd/0x50 [hid_sensor_temperature]

The oops happens in sensor_hub_raw_event() with the hub's spinlock
held, so the hub's removal then hangs.  It reproduces with two uhid
devices that each declare a temperature sensor, one destroyed while
the other still sends input reports.

Keep the callbacks in struct temperature_state, as the other HID
sensor drivers (accel, gyro, als, ...) do.

Fixes: 59d0f2da3569 ("iio: hid: Add temperature sensor support")
Cc: stable@vger.kernel.org
Signed-off-by: Christopher Hoover <ch@murgatroid.com>
Reviewed-by: Joshua Crofts <joshua.crofts1@gmail.com>
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
[ sashal: adapted to older tree: used u64 timestamp __aligned(8) in the data struct and adjusted whitespace alignment of the sensor_hub_register_callback argument context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/temperature/hid-sensor-temperature.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/temperature/hid-sensor-temperature.c b/drivers/iio/temperature/hid-sensor-temperature.c
index ba735d758cb44..a96d9a5e35790 100644
--- a/drivers/iio/temperature/hid-sensor-temperature.c
+++ b/drivers/iio/temperature/hid-sensor-temperature.c
@@ -16,6 +16,7 @@
 struct temperature_state {
 	struct hid_sensor_common common_attributes;
 	struct hid_sensor_hub_attribute_info temperature_attr;
+	struct hid_sensor_hub_callbacks callbacks;
 	struct {
 		s32 temperature_data;
 		u64 timestamp __aligned(8);
@@ -181,11 +182,6 @@ static int temperature_parse_report(struct platform_device *pdev,
 	return ret;
 }
 
-static struct hid_sensor_hub_callbacks temperature_callbacks = {
-	.send_event = &temperature_proc_event,
-	.capture_sample = &temperature_capture_sample,
-};
-
 /* Function to initialize the processing for usage id */
 static int hid_temperature_probe(struct platform_device *pdev)
 {
@@ -237,9 +233,13 @@ static int hid_temperature_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, indio_dev);
 
-	temperature_callbacks.pdev = pdev;
+	temp_st->callbacks = (struct hid_sensor_hub_callbacks) {
+		.send_event = temperature_proc_event,
+		.capture_sample = temperature_capture_sample,
+		.pdev = pdev,
+	};
 	ret = sensor_hub_register_callback(hsdev, HID_USAGE_SENSOR_TEMPERATURE,
-					&temperature_callbacks);
+					   &temp_st->callbacks);
 	if (ret)
 		goto error_remove_trigger;
 
-- 
2.53.0



