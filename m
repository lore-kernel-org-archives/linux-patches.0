Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386301;
	b=2Ifuu4BWscj+hDxTqUwiCCwWblVxQSgYmwTrEIm0e6QcBicPYzsOtri+Iy9LI7nQoLMy
	 yJY1W4a9aO/BPrly0E2SO/grEMicZeuk+ecRTPMKBS9symqcDZPHdSg/DQCyIzVabaLS4
	 lMoZgzI58E0MbGCHeBLMyTKXImIx0cOKBb5W3y7CciXt/3VVq1tOebA0s7+jPyNHsS7KJ
	 Gcwt8LrNjuDFpptfYnUX/B/4fSrF9jdDjnM9koTfeTypEWSGVAqAi5XAOnKirl4WgAJrh
	 03rH+2oNhq8Tj29DJsonH04y6xu23dTQpPDUTTIjjNIAbEn9TmBckP8+lt/WvKF3ehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hVu1ynqB4rmshcYHjONj47qzneV81O5nIkapyPrzsHw=;
	b=wOkgAOc+u8yOkqJEkbNggc6IYJ/MQTc4FOhXtsVN0U5a7SylOllw4g7Twr10MSyY/8Mj
	 hcUwIC3HYHiNQ6Y0r36w/CZVIu1nNOJo2JFYbu42XKp76WxWlHQDhjrvHu0jCmjqK5Ssq
	 nrjIqxnxFr+NAXjY8kA+Lk9SrK5h0TkzM2G+89m2WrZlBakS+GUcz7GGmqrTkY17JZLuS
	 bGv0i9ugfqeIQkEjztKQzLaZAYIuJIlPy0awiPWxJB0RQMvmyFSc25QZ2iAWY6D71fY3m
	 JrhYL4r6lqBGiYUu8T8KlUmewTD8I+ctQypp4cSFUSDLIzw2UZVcS/mx25TwlrrDYKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a1ehZLm+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382EB606A322;
	Fri,  4 Dec 2026 12:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a1ehZLm+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37851F000C2;
	Fri,  4 Dec 2026 12:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386301;
	bh=hVu1ynqB4rmshcYHjONj47qzneV81O5nIkapyPrzsHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a1ehZLm+5S+MFtpTtvK3+lxwMojhtMdvfE4WhEsbmLOsbiGw3Zh9aezmV3giYHOxl
	 pC8E+rKOOAJQAzTUw6m89yMq2X3OtDK17E1ZQk8b+LEEuSCdFp4mr2la4YrS0SfUga
	 HWUOLQAZOxNW3vgOq9Gr/F1Q/mB6vw6fWrJEPbFA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chen Ni <nichen@iscas.ac.cn>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0906/1167] HID: hid-sensor-custom: Convert comma to semicolon
Date: Fri,  4 Dec 2026 19:05:33 +0900
Message-ID: <20261204100725.802433901@linuxfoundation.org>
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

From: Chen Ni <nichen@iscas.ac.cn>

[ Upstream commit d11cfda966c18d8bf4f0e3f6d82a09c0771c955a ]

Replace a comma between expression statements by a semicolon.

Signed-off-by: Chen Ni <nichen@iscas.ac.cn>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Stable-dep-of: ac6c19392c79 ("HID: sensor: custom: Fix state lifetime during removal")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-sensor-custom.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-sensor-custom.c b/drivers/hid/hid-sensor-custom.c
index bbbc10d5a5838..14df33ef68cd3 100644
--- a/drivers/hid/hid-sensor-custom.c
+++ b/drivers/hid/hid-sensor-custom.c
@@ -741,7 +741,7 @@ static int hid_sensor_custom_dev_if_add(struct hid_sensor_custom *sensor_inst)
 
 	sensor_inst->custom_dev.minor = MISC_DYNAMIC_MINOR;
 	sensor_inst->custom_dev.name = dev_name(&sensor_inst->pdev->dev);
-	sensor_inst->custom_dev.fops = &hid_sensor_custom_fops,
+	sensor_inst->custom_dev.fops = &hid_sensor_custom_fops;
 	ret = misc_register(&sensor_inst->custom_dev);
 	if (ret) {
 		kfifo_free(&sensor_inst->data_fifo);
-- 
2.53.0



