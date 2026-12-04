Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382495;
	b=3Ez9bcrWzDs/5Cb1ni1lnOhlNJRy5/+dhndNamAkk5+eQ9P4ybp61+2W42J/Di4JXqKG
	 NKfO9vlF1zPtiQkMihYRAWpyRcNyT5EieA2IpOP65LEjw3BTyQjqiV/j33/M5SFrU0b6H
	 sI0Bg+c9sYyesUAAQQ2MqiBLxXpNdDCHMjNa6DzWfjo16r2fb9nXrSrWDo1pReToZUCiJ
	 v6LYZjcaeqaok7u2lVd4NDahHknYAk+5PbJ4zUG5IcIgFbKQURt7omrvn5nQy0suc1uKo
	 1lAZk2fVq0pCIz7ez2dp00swY4aHpQx9meSHH9s1zVttNvv6hxzISkngbCiIdQ6nfng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GY4sbVi6x6K+KMUoXRfeqaYHI7UVBclyjRwb8RxTNxI=;
	b=AmsuWiQuCjO2dVld1io87K7PYls1Ea/lSPNwClS3rq+PeVpVzU6jlVpoACLAZIecK628
	 EGpWulrQ/fwUk1NsLl5BfOwXHQ4wL8t9F//YiWzcpyEl0q1nA33L8x3XYC2HNSwe2/LBp
	 v6KMQ/Kkd4lCm/ubh2NUCuD0SRjpee0/Kcfchz/KAi1em0D7vuStgP5mFgaGuFx0sd4j+
	 iYhcr14Uq6s/ck54l2KygNVFcJchjs3J0YAgYY3BlJt5F6E/8PyywIvujJVXz8mA6zwJm
	 H26T1yGIHU7xz83zf9EwaLaT1UhTR33l+Jvh81ACwNMH/XWEcAnpHghHENb6hEjsDhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ng4jR2ng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A29B606A322;
	Fri,  4 Dec 2026 11:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ng4jR2ng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77001F000C2;
	Fri,  4 Dec 2026 11:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382495;
	bh=GY4sbVi6x6K+KMUoXRfeqaYHI7UVBclyjRwb8RxTNxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ng4jR2ng0kIlBMkMveO8mEnHPdruuaGRQvLHsFzNWGB/ZxMh80/r4ol8WQ7dGLZBc
	 B7L3BYYo06UM2r1X74Z/d2jv49hWScUDiflN7V13HrhfyDHTWcpvJ4VuHHLEI78afi
	 ZI7Ki/o35MLPqVIfaQTWhKkzF+WSa7nddOrDt0LY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 452/703] hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE
Date: Fri,  4 Dec 2026 19:05:51 +0900
Message-ID: <20261204100639.813047511@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

commit 39cd14ca605d1aa55a0ad26767014a88b5c39f20 upstream.

On NCT6775, bits 0..3 of REG_FAN_MODE hold the temperature or fan speed
tolerance (tolerance_mask is 0x0f), whereas on NCT5525, NCT6106,
NCT6116, NCT6126, and NCT6776+, only bits 0..2 hold the temperature
tolerance or low 3 bits of speed tolerance (tolerance_mask is 0x07).
However, nct6775_update_pwm() masks fanmodecfg with a hardcoded 0x0f.

When bit 3 of REG_FAN_MODE is set on chips where tolerance_mask is 0x07,
nct6775_update_pwm() includes bit 3 in temp_tolerance[0] and
target_speed_tolerance, corrupting reported tolerance values and causing
pwm_update_registers() to OR bit 3 back into REG_FAN_MODE.

Mask fanmodecfg with data->tolerance_mask instead of 0x0f in
nct6775_update_pwm().

Fixes: cdcaeceb74ff ("hwmon: (nct6775) Add support for automatic fan control")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/nct6775-core.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -1418,10 +1418,10 @@ static int nct6775_update_pwm(struct dev
 
 		if (!data->temp_tolerance[0][i] ||
 		    data->pwm_enable[i] != speed_cruise)
-			data->temp_tolerance[0][i] = fanmodecfg & 0x0f;
+			data->temp_tolerance[0][i] = fanmodecfg & data->tolerance_mask;
 		if (!data->target_speed_tolerance[i] ||
 		    data->pwm_enable[i] == speed_cruise) {
-			u8 t = fanmodecfg & 0x0f;
+			u8 t = fanmodecfg & data->tolerance_mask;
 
 			if (data->REG_TOLERANCE_H) {
 				err = nct6775_read_value(data, data->REG_TOLERANCE_H[i], &reg);


