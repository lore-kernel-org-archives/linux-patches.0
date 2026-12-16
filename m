Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438014;
	b=d+YNi3VdU+ZlL0FgT9l8+Nl6vVT9jx8yPPjM6VMUh9Gh+JjvLM04pP69CEjhoInv3w/6
	 2EeiZZJwbKu3sFFl76zI4QNoEHzO2uJlEear8UwMfF2du5gBAduGX6HLwzgZPFEGmVZaG
	 wp0AkT/C7HGVK5N64rE+Hm2ePxFRomYVDiqsM9dj75JGK8wDheA2uN4YtReDU671i2kj8
	 Ori4mnZJvT7mVKKXDk4fwZNNokcC9oQsHTuKP2OJ96arltc8oouwtR+xtboD+2zg0+RAd
	 HfQ2ccuGHmGKiBYWojKaWG11uG2pbqvYCl2Mr1N9LShPxYpqYYjtfGYDxpUzELXs7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QRsgdZ8H9FR6XVrBv2GcMSf1DRPCqRm6TKaj/habJjA=;
	b=zCQGrPcQ4/ySdkQz/KaWmujTz+FR2btc32ZhSG+u8/+a9a22YL5jxGxX7ADRuH+pfZYT
	 SqYINk4x1gd7aNFimdlcc4c8KbV9l1mC489wqcs/nyZt+PAO62sRx8delSv6tpFvLFrA9
	 EAO8dnm9EE/3fc786jLMnic0XDllBqwe9Hm/x2YjqCdKv7i297VaeXc0loMcKkp6QxJLl
	 gnp1W6p7HloulNAcRP9LKiRwXKyUsW3HidA+WP0F11y3AKQEsNfuBXS26L4s3GMv52aVX
	 7NTh5lEIiJwsmw6hOqrDnhm7ccKMGn7AJ1XeWvBWTvL85fw/3ERkzGBY6BbXxBcSXLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zLR3XQnR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE293606A31D;
	Wed, 16 Dec 2026 16:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zLR3XQnR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2A51F00936;
	Wed, 16 Dec 2026 16:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438014;
	bh=QRsgdZ8H9FR6XVrBv2GcMSf1DRPCqRm6TKaj/habJjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zLR3XQnRXNlZSwIRgR7GfhBOBFsilX2UZZDXRNsRUojGia6Wu850QLSgKWFuhdWB3
	 Jd2i1i8DUahUqxwklHzbcXwb2b/iyJ7z+368xZcx9+62DW9qK3f4AAM8lcTaPzToga
	 /7uBSma1M9EWaGBlrW1t7Zcqqah+J9B5v9c8i5Y4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Schaefer <dhs@frame.work>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 184/986] iio: light: hid-sensor-als: Dont read past the end of short fields
Date: Wed, 16 Dec 2026 15:40:43 +0100
Message-ID: <20261216145333.921957443@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 232cb58e0a9ff..5735e61a3de40 100644
--- a/drivers/iio/light/hid-sensor-als.c
+++ b/drivers/iio/light/hid-sensor-als.c
@@ -282,7 +282,21 @@ static int als_capture_sample(struct hid_sensor_hub_device *hsdev,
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



