Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385762;
	b=l0YjHKIx6hB0q1BFXl8SHMtqTis4SMX3gcwgdRmY+f0mlJpvEnfPSWu/chFJ1hg/nKpw
	 i80Danm9XbnpeLYU2S8cQ8iWk7m5IasAOKMOZAcgEnD4s5p7ka7XqNcsG/waeAjQigThz
	 ev9MvxfIA6pVKE+j5QEoyJYyvYRFBxSzZ/+NMb5KpxZE3Aga/kd5S7KQYtuAPfELgMUba
	 hbqqvrl7+Q+GklVoe54nf+akz537L904iZMZ/g+TAH0aYoKBcrXv6CR7zNbKgusNaJY54
	 lHEjVI3OLgiOjteb/3I5HlQleiIaZWXxNIlTK0dd+3/BtltIc4aWcoxXQrFOgw4PcCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PlOvIqU7zIMY7ju6OI8OQZIT7Y1cxClcSUkkHUUGwQQ=;
	b=KAu8+qGcw/LItH+YvczvbAG/biZP0Mw2i/ETQkHqaWDCmAz13dvomg4cBoQtgLe8ivyz
	 KBR00LPOE/QEqU8w8BXZhQjjTRu2MnoLg0U/RW4yvG+oQP/50o7o1mBCf6tD8Q+rXV1h/
	 4YjLqqg7U0Y/Vw4IbV77SWYtiMRkEbbfSSDMvKtPyVTVjATDvrwobGZbVDfEHvysP3Por
	 x3Gsu3xNDWVtsuYZPbl2UhP4rua/gV+4rF4u8btN/FfKWYHLWpUP1+QbsSzhoOzYEORLP
	 9kwR07hEhQkphAQd39s9QmQmzrFrcpZuXYCsebu8pJ9EgjKXpGBOXOyQ6YNjylve8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J2yzy1ms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E51D606A32D;
	Fri,  4 Dec 2026 12:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J2yzy1ms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C4B1F000C2;
	Fri,  4 Dec 2026 12:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385762;
	bh=PlOvIqU7zIMY7ju6OI8OQZIT7Y1cxClcSUkkHUUGwQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J2yzy1msTRnpm10qv1JTsUC/15AbwS7CqeaeEgIF+dao9WCbUZ4o97pYCurT9QIiR
	 Fcog75gOWmhdyg2MAvqWRdKaA+0vNyI45GddJhimasAVUh7PXaz+YSuiCDLP3S62pv
	 Ch89Xwe0/agrL1C/yeItyVhcphzKj4amu8OM1WhI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maximilian Czirr <maxx-cz@web.de>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.6 0685/1167] iio: hid-sensor: Fix scale for magnetic north heading
Date: Fri,  4 Dec 2026 19:01:52 +0900
Message-ID: <20261204100719.906538023@linuxfoundation.org>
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

From: Maximilian Czirr <maxx-cz@web.de>

commit c72dcaeaabd60e164e7324f80ccb037e879eefdd upstream.

hid_sensor_format_scale() applies the HID unit exponent only when
the usage and unit match an entry in unit_conversion[].

Rotation-from-north support uses
HID_USAGE_SENSOR_ORIENT_COMP_MAGN_NORTH, but that usage has no entry in
the conversion table. As a result, the unit exponent is ignored and the
heading can be exposed with a scale of 1 instead of the scale specified
by the HID descriptor.

Add a unitless conversion entry so the HID unit exponent is applied to
the magnetic north heading. A sensor reporting an exponent of -5 then
correctly exposes a scale of 0.00001 instead of 1.

Fixes: abea9c62c32f ("iio: hid-sensor-magn-3d: Add support for rotation from north")
Cc: stable@vger.kernel.org
Signed-off-by: Maximilian Czirr <maxx-cz@web.de>
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
@@ -38,6 +38,8 @@ static struct {
 	{HID_USAGE_SENSOR_COMPASS_3D, 0, 0, 1000000},
 	{HID_USAGE_SENSOR_COMPASS_3D, HID_USAGE_SENSOR_UNITS_GAUSS, 1, 0},
 
+	{HID_USAGE_SENSOR_ORIENT_COMP_MAGN_NORTH, 0, 1, 0},
+
 	{HID_USAGE_SENSOR_INCLINOMETER_3D, 0, 0, 17453293},
 	{HID_USAGE_SENSOR_INCLINOMETER_3D,
 		HID_USAGE_SENSOR_UNITS_DEGREES, 0, 17453293},


