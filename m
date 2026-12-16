Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442766;
	b=UMMMbZps2N5Og66LBMANVb3KY0w/C33ZNrpNJo4+eVNmW/7JFu6EPpvkjSziobTaMMDy
	 M5Y0XqNz5BeYuLvQijA33DHmE7E7kK7F0AhZXHr4MSuMrr5L0Zn3Di9RIUpXnFrMq8BOF
	 U6rUXzkEWadrwrV+NdA3CaOimfNKRCkc4ozHulyh9JuFJ2ipALEqaYkW+yBxpQcmJ5ttb
	 ezeHMkdpuIs2nzHjJ90HahtYLVjkZvY2aoQQIyAJzcjQtDAou85KgMj+BJqu7A66tktRd
	 1J25UPuHO2jSEUd7HtU69hbWtkQcuYMGeeITaqyt6voWEf21A1X+V6kM5xsrvNFoo2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h1VyekNlULBMAKfrT0cugXUsgRcoh5XSxWFJlBhNkmc=;
	b=qWA7XbPDRZ9PiA+9JSdyCiLJkDrFAfW8OXXJRHkLFLMlLBrcDlnZT/65wHhYI2gqHX/s
	 QjNXE6iEY1aKRvQYZb69jSOnw8NmBe33ge3x+IYgJ63XQCJAv8sKop4N/pULoHps4aOg6
	 Tp/3OISiNRrb/UmyvMzxXaiADJSDXO9YfUD3WfGBjI9bAjPvaNxO8tYukbRF7svxwaJVR
	 MGxXv/OTk0maKYrzU0yCsnF1994VM8yNrnkjM/uigGJ4zRBu5P6TlmQN1tLdWN4B7EV+O
	 8h8w3S3cg9HvxK+2ke9W90h09RvnGgfcIiY+DpERrlUMPlVt0vJFSrMGKswq9HSpb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HMdOWbv3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366C0606A31D;
	Wed, 16 Dec 2026 17:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HMdOWbv3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429DB1F00936;
	Wed, 16 Dec 2026 17:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442765;
	bh=h1VyekNlULBMAKfrT0cugXUsgRcoh5XSxWFJlBhNkmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HMdOWbv3MPJhjvDIYCjz73FsHmt998+i+yVCyMx4IM0Iy7P4N2dQMpWMVnxTNO51R
	 a6GXHW5+BKvDVOty2C2p0bZf2k/M3a9ExuHXF0ezpBoypmy9AJJeOLXWxNMlkBTqze
	 NsEbrICWSgja+qxZrG6DpR5NsJBj9V3DC5Bjaanc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Schaefer <dhs@frame.work>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 152/631] iio: light: hid-sensor-als: Dont read past the end of short fields
Date: Wed, 16 Dec 2026 15:45:28 +0100
Message-ID: <20261216145258.178976880@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Daniel Schaefer <dhs@frame.work>

[ Upstream commit c83cc7d7ed204245ec50d974aefcfcc66e910cd5 ]

Reports are not guaranteed to be 4 bytes.
On color ALS sensors there are fields that can be shorter than 4 bytes:
16-bit illuminance, color temperature and chromaticity x/y.

I don't have such a sensor right now, but I have emulated one in
firmware. With this patch, no garbage data is read from the next report:

  before: 05dc02bc 05dc02bc 190005dc 0ce41900 00000ce4
  after:  000002bc 000002bc 000005dc 00001900 00000ce4

Same fix as commit ad02ca57e44e ("iio: hid-sensor-prox: Add support for
16-bit report size").

Fixes: ed5514c925a0 ("iio: hid-sensors: Added ALS")
Signed-off-by: Daniel Schaefer <dhs@frame.work>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/light/hid-sensor-als.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/hid-sensor-als.c b/drivers/iio/light/hid-sensor-als.c
index 3c8b9aab5da7c..c5c7b1792e9fa 100644
--- a/drivers/iio/light/hid-sensor-als.c
+++ b/drivers/iio/light/hid-sensor-als.c
@@ -215,7 +215,21 @@ static int als_capture_sample(struct hid_sensor_hub_device *hsdev,
 	struct iio_dev *indio_dev = platform_get_drvdata(priv);
 	struct als_state *als_state = iio_priv(indio_dev);
 	int ret = -EINVAL;
-	u32 sample_data = *(u32 *)raw_data;
+	u32 sample_data;
+
+	switch (raw_len) {
+	case 1:
+		sample_data = *(u8 *)raw_data;
+		break;
+	case 2:
+		sample_data = *(u16 *)raw_data;
+		break;
+	default:
+		if (raw_len < sizeof(u32))
+			return -EINVAL;
+		sample_data = *(u32 *)raw_data;
+		break;
+	}
 
 	switch (usage_id) {
 	case HID_USAGE_SENSOR_LIGHT_ILLUM:
-- 
2.53.0



