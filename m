Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444538;
	b=U/ajSDbYdWhURBjpbvLIyKoSymYuip0DqKTsAaw4yRjrQQ+4Rsjn7GwygWBh9zPRe5NC
	 lYPH6c1rF9e1PMEYGADQTQlbmI+BQ+sJws07KTVAKo00x7wUKK6A32Nuf+cNfA0EcXyWJ
	 B49VIqHgKcFuzPcM3eQ2u+WqFWBV5aPXJQcA05C3bGiFYeejJhyCOyglZgL68wxHYRVfp
	 SZcH6kLUzoc+nhfBh3v6H4LqCh4gCIH5oynVlX3jAa9cdRg9bEcTCs0YHXqB4yNQo07xh
	 V+/PESBh/2y+YW8TAxDrSZUmoo3iDwwdex/SXXYaYlR9I0FJ3MRPKkfhia8y8HlqGEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k7zhain1Nwxj2nE5bJan8kKCsetsJUua+gtuVSWBcBc=;
	b=Rf608bsSwuEZlNbQiBAtBrELST5ZnndvK9nxmXcWH5uC8JxZVxdXmjlmiGRMFl9/749b
	 OGSSdmOQx7OuBgpWH0NSpiiWwBWoLiSMsHG/BfuiDDrLS5dn2oH5o7YrgWY7aU93XKQXb
	 kjMf6fj8qH47z/vAJcp+EZBh+NhKLYT9cQmCuI9GFrJrf5kDRtnCXY0037AZhUkwTbxI6
	 8fzNAM+RVUVHNLHzNmQCvlozruGZrzxvAWzwnLLsWA8qQTHWaZPgJ99enlXZT/FDDQBug
	 IlXy1SelW2lmpgytJoKYpSJKkNxR7aRU8m78RpgKuZmFDjPkN64T7qzqIn52IQEyYiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kgP4jYJw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548C3606A6AB;
	Wed, 16 Dec 2026 18:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kgP4jYJw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12F81F01566;
	Wed, 16 Dec 2026 18:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444538;
	bh=k7zhain1Nwxj2nE5bJan8kKCsetsJUua+gtuVSWBcBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kgP4jYJwyuWPcwceg65ArimLSwEidXlIZ/yI2NHGueFhXHxlLJ0sHOAdGO5ns2I1S
	 4tm4PoavVDjCl2i3WryU8iZPovaXORRT1KmCHmzRfpPJAnsXQlOqD0iGo7imTKHo84
	 Y1bUAl55yH2rJB+uKcGS9rXebMs1kUEneGGqV/3c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 144/540] iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE
Date: Wed, 16 Dec 2026 15:46:41 +0100
Message-ID: <20261216145250.174882541@linuxfoundation.org>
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
index 66153b1850f10..b91dfc21bfaa6 100644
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



