Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444544;
	b=AKMZtHarBZH0Y7C4L8Fp2yjUwww4JaxRQHym8Ru569nSp7iuq1WyITWUFcBS3gxK5i8g
	 2h42LY1yUQbQeb3mHXaKEce50VGCgUz0G9f2YoH9s4EIfjTwVrdsO8H9hTmi2leC7VfYu
	 1u7NIGEf1S+aEFga0ZGe1sCuGato7lNjgUTFNeFDOxoov1YL3EbJ8GNq9VozkbgDfxOp5
	 0wTFVfzI196pq5d3CPAqAa/RH0dFIwZqMm9eb7ky8mFCyPOX/PGSJmTnqFZB14jaisgbu
	 g5mgr6LBurF7uS4fkCRQ6Rk/+/ApiLQnRd4QWGjQb9VZbRrK9Z0sf4eRv0rVqR2i54g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=orIEkm0Evw4wH+F+mf7xMD6JGh2Dd4zlpI4hsNIjhNI=;
	b=segd7Z6EV03hZMDylcmhj84czcCEmi6qmYmwoOngY+6o0NE26m1NA1e8KZUTLRLRdshX
	 aE8+0Yy6HCfBAyZgTI66Wj90yw+h5pYVy+lEZKsEcz8iA/8Jts5kgICVSSNo7oqVtyUrE
	 GuUdBQitpEgBJxYV2k1Lvg0Vh56spX7AEDJUIUntC/ZoPFYf9kE1T4pZjP5rI9Ub1sHhY
	 DuEoq2/jCPDFI/Ku6NseAoqqoLiEM827XUxNTM48cvDXIvZ8UkaXZsT2QNGcqJLB7CsBD
	 Cp/JGbw1I8fU+dpZSPaeMgARsTEkrow52S8c1Cg0e/ShtDyIFRpk4a7uJUk3XcA0fzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LHdiZM5+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBCE606A69D;
	Wed, 16 Dec 2026 18:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LHdiZM5+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484391F00936;
	Wed, 16 Dec 2026 18:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444543;
	bh=orIEkm0Evw4wH+F+mf7xMD6JGh2Dd4zlpI4hsNIjhNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LHdiZM5+k1674v2MQoszu/bpUj5lrmMc5HXl6/aDA4RPUfvY3Lfd41ov9YAipEp1S
	 bd2GiBh9L9jXuiMeNgDjJ4hCteI4TQqT7zAPEhyVx2lWm0ywogOhKwLGSXF02xYima
	 McSvjBB3HTxP55A5Blh7BTJhRPcT+/hBlMnB+KcE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Schaefer <dhs@frame.work>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 146/540] iio: light: hid-sensor-als: Dont read past the end of short fields
Date: Wed, 16 Dec 2026 15:46:43 +0100
Message-ID: <20261216145250.226252729@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 85097b769c209..500389adfd6d2 100644
--- a/drivers/iio/light/hid-sensor-als.c
+++ b/drivers/iio/light/hid-sensor-als.c
@@ -217,7 +217,21 @@ static int als_capture_sample(struct hid_sensor_hub_device *hsdev,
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



