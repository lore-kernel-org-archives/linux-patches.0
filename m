Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388579;
	b=UH3+9uiROsJmsk3gFvw+Ym89a7xSOJ61l/kULUW9dGmJ69k8Trba3UNk6KQxsOjmJVR9
	 45Lyr3b0SZXNIIrv+I0ojbzTeItA+4WfivTmLmWq6z2/MJoPke8Tf95ed6SZJYmw6GeaP
	 jKeorNfNHRIednjLorE8mY/UwHWbntp3Clp8YoL/IhhipA5P1fK9HgVEMum8Ns3UWfB9O
	 s0ee+arREg/XpYptp5MTyTGQyvKLj7oFJtHaca/0XtBUwnqrOL1+aOdhCzvzD94u7msRw
	 1eyLo5IL7NelXyei87PcEA1uwV4mckTFsjir+WMmAUCRodYLxyMZdUHYljysz8qAGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dfkkoOyLpu0WoKk0oBrgRXZJz+5jdnnNL6ufRgug/3M=;
	b=Rwll6swxs7SuFvDKEGdZ6JNYlfk4UaED7wGbZkYdVlZGr2+G8hoP+8Mn7lx2E3K4WPCb
	 H7qQcPxsgRK7+3aqPlSWjePAWYFJGd8+zOQCM0tje9G9IrwMBS0cmZ3H7EqJGC8Zsjd3T
	 91kZrm8o0+nA0Ep6L/vWgV3B/zBEM4RG8QNf36rPRxtNYKFO8OjamL7wAAPGlKEEzF4Ao
	 0vgm0FqTh6zLzvP6EOyo+szmkaym5WxhGQN6+LYuXTsbVeihmNLfTdKsKpWDRZ+3f8MoE
	 z/zz/L+4UwAC1IhvVL3txgXAt4/I84/JfrjXEyAjwgfdTmmjBynDDqwiCbjj2TilUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zYeKmzKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C5A606A32C;
	Fri,  4 Dec 2026 12:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zYeKmzKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5241F000C2;
	Fri,  4 Dec 2026 12:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388578;
	bh=dfkkoOyLpu0WoKk0oBrgRXZJz+5jdnnNL6ufRgug/3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zYeKmzKvOqQu1/5PQG73xi8OkpkAt+KQiL14F5Wa5hwK+Zwe9H4nUvYKpFSDcxnv+
	 Gldgyu9h+phqykVZ5UUhS4dYLaoLXpaRett4qyBWSUQQgxojSOC1CBI90ROnnbIzrG
	 Wspxs6b/1ZL2Noos96S/5ExSljcZGyPUYdSOyXtM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maximilian Czirr <maxx-cz@web.de>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.1 0632/1059] iio: hid-sensor: Fix scale for magnetic north heading
Date: Fri,  4 Dec 2026 19:02:43 +0900
Message-ID: <20261204100700.459218342@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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


