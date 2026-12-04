Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389306;
	b=UQL3yl3g6N+HXWJnPgHHxrJy1D9CV0guczlZDgeKYNoSD46jeDoWK4idQ4LNDG2MxMg+
	 YSSD+2xqct/EvqZAs2gWNCQmGfrcTlIE/GSf5+AZP7krf8NySDZYNn3lpcKddZy4w5SQg
	 YhMxmWubsH5F4XFQQWU8rIEl0CL3vXIyEhW9pW211kOkF2y4Lfsmp+EWGSKSVgkbJgElm
	 BzL0UbR5kaemzEdwklsxZoYgUojBTkydDEt5lwmUxIQMjjIHgVkBYYKx9VQxce6uOXcfd
	 vvY48CxK1DTqb83ISX8LUv3kWJhsGo7NYjenoxtfVIwgdGx0hd763Kch+NVCydYrhEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Loihc7p5gd2iN1Y0nUw5JGIBJMnsTDAOJmBxHTN+qpM=;
	b=fKm07WRdzOq3xNd+03YJQrQFW59tQ+IOjyBBsbagcC1QFDgVDqbXC9VZJukvMuaZhOWf
	 Xtnqq2GCXli0yw5SuRyCS2kQ1a7N83g6l5WRJngzt1A1X5LIEFGeJ9FZBbjAa+i5CqL4S
	 uLKmkGz8YoV9AR4DiCKsL4LO4xuj7y5MrmKGdEejJzQNya7790DSVIzesxL8Jkl9qgnTY
	 R8GEnze8eMNhKRM5MIXfNRufe6XyBSVRoLTMTAsY9Foo/o0gtNnW5J5Y8fwviWphPQ3qx
	 EOXXwvnJMjMdx4tOoNLSwMBV6dmvVJDTU8p7Cvm53kxp4ybnSKpZ5wMwkRI+PAEYPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nAOTf8Ol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD59606A322;
	Fri,  4 Dec 2026 13:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nAOTf8Ol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227911F00897;
	Fri,  4 Dec 2026 13:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389305;
	bh=Loihc7p5gd2iN1Y0nUw5JGIBJMnsTDAOJmBxHTN+qpM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nAOTf8OlF7EBVEaglUZ4soVA0qQBv5RFlCapqeEDY2HzHEcspxu6TS1N8TQSDTtbr
	 q88DZGrEBOJXnxGQUqrpYxrpIZmJEAOKzJWwyJfOjrCYZmPzkZRp/PiDMVZQyAC3OM
	 U2jWhEpN7p4RGnBh0CpLd+6wmLub4/NCYLpQsepU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 0943/1059] hwmon: (dell-smm) Reject out-of-range pwm values
Date: Fri,  4 Dec 2026 19:07:54 +0900
Message-ID: <20261204100708.449939091@linuxfoundation.org>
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
 


