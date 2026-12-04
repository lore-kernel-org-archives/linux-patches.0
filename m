Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386625;
	b=eJC2dKKqBUg3n8gGm4EisLzCvHT4yi0+d9gfQU5VHsQE/cvbUHcB9wYO6QV1X97AchIq
	 a+5ZCntGi78nFrY34n7Nth0527ykTtp2v48X3jrLRZhXvSswNSzfySI2rPBiJDk4ow9DQ
	 XTYc81YBlFKPwg98weOAxsUbJz6XsD8jbKnUQO4/mmgGr5FD3RwQZpRxu8LYk8YbIb8JI
	 Iheu8DWfCc+ii1ep2BMmf+78VHmV5FNYFuzcexjnQmkdrLRSbp3aN/T4+rs4onHUm4Kwu
	 SFUcrT3BALNCDi+y/iwrQ4TYd5duAfQ+KzTIa/huS/wm4GmeloMybD3t0GQ/mfM0Reg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vq0n2z2AFCBUPR2bHGeKFdX1MqIM58f2p3M99l7Hmc=;
	b=sxaIrZ5li8esY0Y7WtaUR7QPFUrv+4ACahcKNoHWxV2f5d+VnxTO+bd1jav8kMGSaUjk
	 wcrjgfGOgGZ/BCE1iXQm6Xcyhv8Z0OP1o7waJvQKcVKJBxOlKiblJ5Hh/8PugwTYO2Kkq
	 nnmUtUg7tOOR3Rrm97hGny//U0QG3NpI/rq3Y2A5TNYD8cTa27dt4e+U+zOqg1LEyjE1H
	 JgJCTDEYLuyXkpE49x5WgGOGlB/rrrOjFNqBMKOZrSDGfnStzXSIusThLlevgi5agQU7Z
	 fxgls0ZZVNXwh1dJW8AwUVSuF9E6gpblti/u9r4EmXC+Mc/o9OTGtShRw+Pc21KwyLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FTg68KG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AC2606A32C;
	Fri,  4 Dec 2026 12:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FTg68KG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67B191F000C2;
	Fri,  4 Dec 2026 12:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386624;
	bh=1vq0n2z2AFCBUPR2bHGeKFdX1MqIM58f2p3M99l7Hmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FTg68KG7SwP1cMjR5NdzGpzWfn2QeSxgDkJWAGbSqA4OEkfktVXl3rfuXp7n/Ouev
	 QHhgb074MTGbMTtEMxXQY61+WDLSCzBz/3JfPKFHTgLHS0jvLVZorf/KxaJyd2yHnu
	 4z9JXDsZhA0ZDy5i1RQy2d3MNVQtPu9a/IQXr8ZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 1043/1167] hwmon: (dell-smm) Reject out-of-range pwm values
Date: Fri,  4 Dec 2026 19:07:50 +0900
Message-ID: <20261204100729.370073508@linuxfoundation.org>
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
@@ -874,6 +874,9 @@ static int dell_smm_write(struct device
 	case hwmon_pwm:
 		switch (attr) {
 		case hwmon_pwm_input:
+			if (val < 0 || val > 255)
+				return -EINVAL;
+
 			pwm = clamp_val(DIV_ROUND_CLOSEST(val, data->i8k_pwm_mult), 0,
 					data->i8k_fan_max);
 


