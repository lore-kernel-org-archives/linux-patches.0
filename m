Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437992;
	b=zOxd/qgBvMIXxaTxy/DXZlOsdSRGnsbEmOE9Cyyf1zhiFww6c4Z5MELPLNc/615EmVmQ
	 cL9S7Lguop6vCV8EV3Q47ggXTP40dFA7Lujx8JvoZRWOKMg6PWpLHKS5XqjsyooeaaU27
	 IUlEK+/pnbd85glOW/MCBIcG8vW5Kd6VaFrpESRwK4cAXwFABAqlI/z0x+83gjDc+JrQo
	 A73sB6NExz/Qbk6J1gUBuNpkJjOcehnqQ5LOm6xRMowkcAvDIN4sqj3GCKP9ZAdXmlZIr
	 qxK983UMIs0DrtptoqPJb92PUQ7b3X0Jy9KPiWIRAFXThW4t3KMQMOQNmYs5UIXhAJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AtEOPD87Ks8AqLO9mJO8/iLYb28jCkfPOjjt3Y8V8Gk=;
	b=wI+adAliCqART7vMENeLb9qXnIMHF4ht0rlGG0k6d7yJaGcphxshSmwF9QR/X7rmqkZ3
	 rZRyE+lzZqU+DpWHRdMcd8O0qkb4PZZxL6PYHg+8oukAuFhWQkvgcqbpwCc94uv8N4/LN
	 Rx0iraaaH/4YWd7fGYt5Cb2clMGXWs0DArTi2Fpg2XL7mS0rYnTA+0rS8sLu/VSAo0tqs
	 No9KnkKt6rFIWeTtytYTy63Pqclmo2sCDqTsNoL6Te92dBo87wEhUY8a6qdrlRsSPwYY5
	 2EwY2FPTZqb2AHxWohl2nO9itfo6KFzQAgx0MK+D9/Tg6pX3q6j4SgVTVlTpdhJSIRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YYjXx3oE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC6B606A321;
	Wed, 16 Dec 2026 16:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YYjXx3oE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB991F00936;
	Wed, 16 Dec 2026 16:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437992;
	bh=AtEOPD87Ks8AqLO9mJO8/iLYb28jCkfPOjjt3Y8V8Gk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YYjXx3oEfemwJwYjKv4U1pSQ1L0qZL/wCObSgHpNsF1TC2Hkh4cIMnKXGrBVa/Gji
	 yZp1d0X5tR7AquQ+e5Soki+EskksBnxx7Btf9BqYynBY9//yse6H4fhEH8cSsvA0B6
	 18OZk/gDTOvxB0HsIiScacP+v/Z9LIkst3c4nQSk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 181/986] iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE
Date: Wed, 16 Dec 2026 15:40:40 +0100
Message-ID: <20261216145333.856108075@linuxfoundation.org>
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

From: Arnav Kapoor <kapoorarnav43@gmail.com>

[ Upstream commit 0f8945d5da179594ed7ba058eeb363964438d2d7 ]

The IIO_CHAN_INFO_CALIBSCALE read and write paths send
MOTIONSENSE_CMD_SENSOR_SCALE, but set the flags through the
sensor_offset member of the request union, while the scale values in
the write path are filled through sensor_scale.

This only works because the sensor_offset and sensor_scale structs of
struct ec_params_motion_sense happen to place flags at the same offset.
Use the sensor_scale member that matches the command, so all fields of
the request are set through the same struct.

No functional change.

Fixes: ed1f2e85da79 ("iio: cros_ec: Add calibscale for 3d MEMS")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Reviewed-by: Joshua Crofts <joshua.crofts1@gmail.com>
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c
index f34e2bbba2d1e..e1b6ed2fe9564 100644
--- a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c
+++ b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c
@@ -71,7 +71,7 @@ static int cros_ec_sensors_read(struct iio_dev *indio_dev,
 		break;
 	case IIO_CHAN_INFO_CALIBSCALE:
 		st->core.param.cmd = MOTIONSENSE_CMD_SENSOR_SCALE;
-		st->core.param.sensor_offset.flags = 0;
+		st->core.param.sensor_scale.flags = 0;
 
 		ret = cros_ec_motion_send_host_cmd(&st->core, 0);
 		if (ret == -EPROTO || ret == -EOPNOTSUPP) {
@@ -179,8 +179,7 @@ static int cros_ec_sensors_write(struct iio_dev *indio_dev,
 		/* Send to EC for each axis, even if not complete */
 
 		st->core.param.cmd = MOTIONSENSE_CMD_SENSOR_SCALE;
-		st->core.param.sensor_offset.flags =
-			MOTION_SENSE_SET_OFFSET;
+		st->core.param.sensor_scale.flags = MOTION_SENSE_SET_OFFSET;
 		for (i = CROS_EC_SENSOR_X; i < CROS_EC_SENSOR_MAX_AXIS; i++)
 			st->core.param.sensor_scale.scale[i] =
 				st->core.calib[i].scale;
-- 
2.53.0



