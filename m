Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382548;
	b=ezsJTpb4YaVyvvlycvNgfSU/72fSWoTUwO/B5WW07yp3QceBgm0faIg7DxEj1rCBn/CS
	 YNatr2H4QfJmxN1RGgASBgsh6A/4xy3aaS+KJGQKnbpOeMZgQwF3b9RR3+juQZU7fCRgb
	 t3YQQVrk3jTResPMVHiwTRyQFmIuuaoPz+KnuKirPuiFEflN1LCv6B4Xp7rKlEbyW1Tf8
	 VEe8GN0OD8FIXiy3ZEnP62pjamm3bRsaykyJiQ8X6u3yYdEIt242YmnKVB+JlxjLe8vcl
	 LZLsWCWNnXP/Us9naz9sBsYLSmpJMhC4KFdt91RUrfPORcb2mJ+Wst8l/zemVUGUI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BnaSgML9DJ4xfnQ8l6jsv/QXbf/dZZO4jaC9X34ttWc=;
	b=S3ZX0fhFJn3/0GH7TxjrlcdaFz/8uag/OCt63HPJA3InjdSZZczc35SIenP/FXRSFWa7
	 BMFlA6GSdpeirSgso2cnJkb+GOlkSA2ioI8R7vnOLa9Y3Ou+GXd9zKbqegtKLpBTOPrf/
	 Ghexz6QlBZs2uTjz1fWhVpzo4Bn+WqcRZz8hT9KK7oHH/kCwnghSIQFXlSvbHA8JNGyPi
	 hrSmrtOvAROuJLkqr+FdNYi161xguece1Wfl1BlLhklkxY7hcgwbLIlaa8+eVa72l71Dl
	 Jd8mI630Izd021BnXUCtKAbieP6yA4QBga4xrIQLAvh5XiZDM/YdrYw/lF6CoFN3K6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="F3/1gotM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D05606A330;
	Fri,  4 Dec 2026 11:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F3/1gotM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EF951F00897;
	Fri,  4 Dec 2026 11:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382548;
	bh=BnaSgML9DJ4xfnQ8l6jsv/QXbf/dZZO4jaC9X34ttWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F3/1gotMmu9FSRjVjIkqpp1dK7YfCSHLpWUOa7WM5hocrzc/Hu2ycz87UBC57tFx/
	 Lw6a5FU2DX43IGHLdIX11OxG8HCEQdUd9W5JVoSlV5YYlHzOJc1bQVn8Gm+woadFp2
	 nXWmXz+Bs73oAvj9gtD70hGiZMW0GPqwtNtQslrk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 449/703] hwmon: (dell-smm) Reject out-of-range pwm values
Date: Fri,  4 Dec 2026 19:05:48 +0900
Message-ID: <20261204100639.738584548@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

commit 7494b0c50c9fcd9f9f5235777bb506dd45676557 upstream.

dell_smm_write() scales the value written to pwmN with

	DIV_ROUND_CLOSEST(val, data->i8k_pwm_mult)

before clamping the result to the valid fan states. The rounding adds
i8k_pwm_mult / 2 to val first, which overflows for values near
LONG_MAX and wraps to a large negative number. That is then clamped to
0, so writing a huge value turns the fan off instead of running it at
the highest speed. With the default fan_max of 2, writing any value
from LONG_MAX - 63 up to LONG_MAX selects fan state 0.

The pwm range is well defined, so return -EINVAL for values outside
0 to 255, as is the convention for pwm attributes.

Fixes: e7f5f275c62a ("i8k: Implement hwmon based fan speed control")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261118040417.19049-1-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/dell-smm-hwmon.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1045,6 +1045,9 @@ static int dell_smm_write(struct device
 	case hwmon_pwm:
 		switch (attr) {
 		case hwmon_pwm_input:
+			if (val < 0 || val > 255)
+				return -EINVAL;
+
 			pwm = clamp_val(DIV_ROUND_CLOSEST(val, data->i8k_pwm_mult), 0,
 					data->i8k_fan_max);
 


