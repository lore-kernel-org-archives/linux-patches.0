Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440808;
	b=oJNleBwD1Foyo9t0MR23Z+Hbq98niMA1AcpwM1fpvvbtpfTLcT1pDO6koBeDKXUTkuwu
	 ip/PhSIo2usJ2sB2bQ4iKuy8gXr0W1rQyVJdgWBXIMAJZzZvpf7RsiWRXl/sPnun+CkeT
	 w1IIjgQmAPhOSDgG0asiL5HfaTItVH4U6pE+ft+WC0CzZQg59y5CvLX79p2rsp3PaOT3a
	 5j5jK9ukYMQXeKnIVYrzF+2Y3APMoxGr7U0m6e5TsTSm05DS9PmFDQ2XEDMuwuC2pjAEb
	 Yb4ONNoGp6yVGWBtOX8vffq3VN8qz5SN251QNS/dQgWIcVmN++PGCe9d7lPmIvMJ+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vAd+wujUpW8aJv+3iErAxhZPVW9rmQg4esSObZlBzS0=;
	b=phZx6YDlVVWhIrQ/0TWSVhJHZBWvVOIf6Hoky7wCATiD7stX+Fk/1gA5/2qQec6b00tc
	 OckiKvuWJTQX1gtf0LxDMMvhTqS5ccqbpOPLdKeMLiJPeFPH2+s+Jr91ALumxHGXak2wx
	 UrEpLNfEratXrpZopH1wYJSyjRoVb/en3/Lp6JCuWjzdsPXvkW2s1A7d8oiRCigLhdPuh
	 ZPUU6dJbe6vwb/pvjiUVmXzpXHmWvTYeipyNSuifN2Ddvkw+EWrop1wJXYfV83kifNgtf
	 ymPSSFpRoZkO84LZAhxOtSka21Qz87+tfiJQYis6gdKh5k5yP/suaULTOdurMVCHhFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=omMKcr9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C36C606A31D;
	Wed, 16 Dec 2026 17:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=omMKcr9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EDE1F00936;
	Wed, 16 Dec 2026 17:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440808;
	bh=vAd+wujUpW8aJv+3iErAxhZPVW9rmQg4esSObZlBzS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=omMKcr9fJwzaWDqRxmlx+/VnYBg5t7+Oqjptz7B9gXJIR0nJF6kU/LxhcTZGNvrof
	 Wb36MmBOERi4w8+p55hj5mtqZ8ZtV0Dy7MZUxhwWCnRfROlgggYBjs8VVMePhw3MgK
	 BUrASizwIAeWM92962ID5Gwyfbt+Vpja7Su6fDy4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Schaefer <dhs@frame.work>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 200/747] iio: light: hid-sensor-als: Dont read past the end of short fields
Date: Wed, 16 Dec 2026 15:44:30 +0100
Message-ID: <20261216145311.186865305@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index e97eb4ff6e0d2..0b28312d38576 100644
--- a/drivers/iio/light/hid-sensor-als.c
+++ b/drivers/iio/light/hid-sensor-als.c
@@ -281,7 +281,21 @@ static int als_capture_sample(struct hid_sensor_hub_device *hsdev,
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



