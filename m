Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442760;
	b=G4YCgJN82n27l3hU37VNcIM6J4HocBX85TudtL03BvUlEcxJYyZbAz9p9x9LC+5Dg+kT
	 8lEorIcjm+VF6iI0oodlf5B0NoNjIEU9+l1RYfRWhGoAWf80LaIzh4A4VZiF6UHgc5Car
	 Fq/rDvYwrLLkluIyPWi9U/ZCcmiYRl5vhqm7oc9q4ZNibEbNwrawsLCtGXF0potWD5GOi
	 SR0bzeCc/7JvhvNTtBbaQndclttbs7Q9iluXisvUjWFiX1quCMSsTfjTHYVIPRJytSYuF
	 woQQqJyf4m3GlZ+iSQ+vqHci9JlSQPgGDxPw4o7qPcspQWKFIjPlnT6mW2EYwO4YWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fShd3ihAZ7yp40cCkEFPM6u9+uLieZtzmMvHzujn4P8=;
	b=SAsm6a0TElHkhF9wM3+gnPLnNJQuY6pKNPEesoAZBn022L/8MgJ/5a6L6AIDFgLMMckw
	 hoWpkX303IpWL/bfgvuZWTkHgk0PHgX0xcgVeQAI+4axBS2ykmoO+fvnWaCFkV0hecZve
	 dOwWuJfD3e8SQoaPC+Amupn1B2VSBlMyHIOefV4AUMGI7OGAaG97gawSkRgBc/djIyHtk
	 KaXpaw33aLqcaTNBeYE4ySErTVifTwwY3AjN/hNc6gdHO1i7Mlo+JzDmKR1rCzbRWfWYb
	 q2RfBpZR04cmtUPrtl2wbyPtZKFKgZfU/OfyY/Fu7c2UZal6+1xGJilTl434xD3f7rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IaqhNCp3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B347606A31D;
	Wed, 16 Dec 2026 17:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IaqhNCp3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04F81F01562;
	Wed, 16 Dec 2026 17:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442760;
	bh=fShd3ihAZ7yp40cCkEFPM6u9+uLieZtzmMvHzujn4P8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IaqhNCp3N6ZlXTAwK2WJebSYtzf365kM+YopSJyq0JUyQApnkEfqj9frOq3jJGTga
	 7zLD3cwCw4Al2yeWXDARqXVqly/BBrkNUvcmUKfk0xNxkCwCiJDa1YDJ8K99gYTAOi
	 +xBwsqDVpClECt+vznvYGez34zTay+PHFzsAVV0I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 150/631] iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE
Date: Wed, 16 Dec 2026 15:45:26 +0100
Message-ID: <20261216145258.125629786@linuxfoundation.org>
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
index 58c935e182639..0eb0c3a5a77a9 100644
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



