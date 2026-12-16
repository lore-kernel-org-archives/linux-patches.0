Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433370;
	b=P+EjwlPH4rjXZaNvy7cH/9XD931cqw4WRuRRP09eoK6yAOA1LCmZA9ZlJYNMLRbR5YG6
	 Xk9eoLS9qPm2SwAkeGfkNv3mnz9xV3AK1fvx2S6DRQm1A8/tfB4n2eNmqOZkknxI6pLaG
	 7vj2Jf4UfGw/hOS2nEFk+EgNmmX8YLKCENNz5EBKa8IjlWXPlU9AezGQyp1fJTx5iZJaL
	 YO5SmPooFytN2lBx4Mi121vKge6hiv3/7vHjrNX38HZ3SNdp4CbMlmWVqhSQ2LVaUI0Ky
	 wkBqVUkJQsBAp7TZQdK6Kx3RD6Hn5fxmXo8UsFxV3LNJkg9WJcA0ADaw23X396laReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a/0RG61WnlDtGstOcEdyoeMUzHGS5SzTuK0Mg5WSBqg=;
	b=ZsT53lICt81iPvCla6vye3QEFkOw9DrOwx5Xl87RH7DbhzTZQqqd1PEYK83mIYWYdP5V
	 kzta+FaOozCyEK11xfZRt2s4VMSHXSTuu4LoJEd9sGnvSr39UB7s1NrR0vPHZXnKSmptW
	 SqNifiK08wlGXxisSM8YAepe21i38t5Zke1dpT9laH3Y8U8L+hNZTwJjkBj0QGo3t2yPG
	 8OrvhD7NyOmmqmI1zY/IwcpshO1M0DIpz5FqBA3uC0AYHUnywZtB4C3VGKqKNFxuk2Vfo
	 CYRgA82dQhx/SfK4Mse7K/K76XTGcedmBgpM8Map0j/9SiQBnd0hkj1L2ic2CIdEFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="KS/2Us5U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD75606A31D;
	Wed, 16 Dec 2026 15:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KS/2Us5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 084FA1F00936;
	Wed, 16 Dec 2026 15:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433370;
	bh=a/0RG61WnlDtGstOcEdyoeMUzHGS5SzTuK0Mg5WSBqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KS/2Us5UBEcjTlllyq25cVFkz6T4hQNdLHyowIlasRXqe0NRgOQV+7UoZXRf5KJpT
	 cbXMq+ZvUWghBkKewPYLOopKNZOl9QIeytNKWfqBidX0e9/9/rM27kOrMVeJ93mcXJ
	 hZP1SMIZUmgGbGyNRCMV3viIHaE5rALsJ+QpqdFk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Schaefer <dhs@frame.work>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0180/1124] iio: light: hid-sensor-als: Dont read past the end of short fields
Date: Wed, 16 Dec 2026 15:38:41 +0100
Message-ID: <20261216145347.066646371@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 929343e42d834..00dfc2037c197 100644
--- a/drivers/iio/light/hid-sensor-als.c
+++ b/drivers/iio/light/hid-sensor-als.c
@@ -267,7 +267,21 @@ static int als_capture_sample(struct hid_sensor_hub_device *hsdev,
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



