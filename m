Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433359;
	b=PLPuadl6GNKfvHAl1vOB13brC8XNzGkIRcZFIuGXgEarboSyIilEK3xt88f1RoK/MqKH
	 earwraEeeioF9cLCwxDUXlzVl6yZZTOzKBhM0tNLiIMsWpvbOOps3eOwF+EiRUM+EWANv
	 GW9QiG1nmrqGs3pQ3k5KxJz2iXVxw25Lz8XuJ+owYr4WRgsPI1iLVyU5fbwJIrkia2kOI
	 jPnUL/4oRWmXUd/AWdZCXMFyU5uV4R4JyrhEuWeXIpqS2YnTSDgrXG68lnihatPd/iytJ
	 p7JB0lDKSLPhAIr0YZ8l1N6SezCmZMsOTkjchqVMafZcU+s36CscyOeObgPWsNVGszQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jjhAXyyX+nxM4QtcKFTXsJyLIGPm11a7blQTCX/2k3w=;
	b=E/XaAkkIUtChClD7ZIJ0z5/wyvO92eWA8dNR7KYiZtRI50nYKnatHqcR5M0/J2aqTsJ8
	 u6nmSm4swcmFXYTLnLKhJIKUTpRKp2Kw+ENwBeadi02XCeIJyjPHJ+UQ3utIppUlTJaZI
	 pDxLNDKMofnJqBK2SNZKe8NsxPdVq53IJc7ImKrn+c/iPdFGQE+f+SwPIGgU3wYDvjW/1
	 hY6N+6AFJ0dp2nV9tj6h8smbKjKMkUFKg/lpOua1VHkW/0W0Y1iPj9a9ZfkRfQPke3p2o
	 8LZSSIMnxIWa5Sz1buS3Vk84QHQ5zzyNbo2MEz5MuLoGHHXKmOzY2cqCGBeonqNeFsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fPNbYTc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EA6606A320;
	Wed, 16 Dec 2026 15:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fPNbYTc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4CB1F00936;
	Wed, 16 Dec 2026 15:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433359;
	bh=jjhAXyyX+nxM4QtcKFTXsJyLIGPm11a7blQTCX/2k3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fPNbYTc/UYET63aSsPI6BWAF+7bhmOG5YZjmWi22LpqnGzxDrYU8z+eOcnjxSUlVG
	 ItsMA+JQQg1TA5Vsb6oOLBXhkWrGGH1rFcJ8jZBwtns7xCucVXaNw1TLWlIOYAhpjz
	 i54vz+KmoUR/SHrg08t183K6rqxa9DdXM/ELZZZA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0176/1124] iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE
Date: Wed, 16 Dec 2026 15:38:37 +0100
Message-ID: <20261216145346.964087124@linuxfoundation.org>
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
index b971f8b646be5..17555f2bbbc78 100644
--- a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c
+++ b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c
@@ -70,7 +70,7 @@ static int cros_ec_sensors_read(struct iio_dev *indio_dev,
 		break;
 	case IIO_CHAN_INFO_CALIBSCALE:
 		st->core.param.cmd = MOTIONSENSE_CMD_SENSOR_SCALE;
-		st->core.param.sensor_offset.flags = 0;
+		st->core.param.sensor_scale.flags = 0;
 
 		ret = cros_ec_motion_send_host_cmd(&st->core, 0);
 		if (ret == -EPROTO || ret == -EOPNOTSUPP) {
@@ -178,8 +178,7 @@ static int cros_ec_sensors_write(struct iio_dev *indio_dev,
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



