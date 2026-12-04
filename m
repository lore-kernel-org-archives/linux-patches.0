Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388232;
	b=UXsfCJ1PpFnQmJ7BprN77nBITzzmNxBdVBb0aItQOniDt9es07iNBr6MaM1DTSEYhb8l
	 cGCfFDW2wmaKH5xuvC71TH+RGT/zx3X++WfXrKP1Guc6+u9HJ5AcEIedA0lWx1pE+A/iU
	 q/yFXX1d3ycvCXBgaaVtMjMLaSGRk0YbLboqL7UqaOlwkOdPar5kFrozgrYIXdnvz14A4
	 lQg3pryHuZVRFaa71PD4qpjsQGkxrIxXJucq49eDfJ2/Mn+OHRplG3eFE9e+Bb8SkfkPZ
	 Q4+26nZeXSVtvGGNF82ZD8fTN/oxbEmEhd1ZZlReNxMq7ZQc921r2Gr+ZCVJBM9scKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QUxqi3eLjj4xp3iTzL1IDlJ8TIj7KOch4nal9LdHtUI=;
	b=RTVfb0m8Xvt2mwrBKQ3wf1SO8oPHbdMriPga/OLKjTMZ9kYSsysNZw+aIBHCJNIt+yT+
	 5MyqxnlCqVnF9fVH1R4/R9DGJUEBqWZGoNbj9VcX5gEw+yOPa3RzzZGLlBb6TQH882a2i
	 KupU/weYquu0rCMVEpXp3VaGREuNscLcGuEyc4iGW5MQkvM5k5EzUcWO8VL0gNpzYM5Tb
	 YlVQtzbH0AJ1wWITui+1bk0rGL0ee69iBee+UYB+M2e8iibjb/ey79oa5FTWjJwqGM4xq
	 1GtT+/W2O1qP6XkWfy0hCAHFnqqcxvLWic12aVtoafwgRChe3tg4lVHlGgsPol0ES1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jPyV0ybW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DD3606A32C;
	Fri,  4 Dec 2026 12:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jPyV0ybW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2E21F000CE;
	Fri,  4 Dec 2026 12:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388232;
	bh=QUxqi3eLjj4xp3iTzL1IDlJ8TIj7KOch4nal9LdHtUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jPyV0ybWTV/OLP1oA048RMqO/ETQfS0g6uNusC8z/IGQVwnZYIGJSFlNXOUSMrYYo
	 1UACrTc1MKlE9gTqW7fS1TBsMv3ceYySTf26fPRxnZhK28jVBfAEki6aQ3HMJeQcBx
	 x55YnQZXUqjXCMzBVDhGncmq5qteuWFh/JsUVE8w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 0533/1059] hwmon: (max31760) Report 0 RPM before the first fan speed measurement
Date: Fri,  4 Dec 2026 19:01:04 +0900
Message-ID: <20261204100658.018809936@linuxfoundation.org>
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

From: Stanislav Aleksandrov <lightofmysoul@gmail.com>

commit 33d58cbf2ab26bda81bc3052158d8b9867d5b9a6 upstream.

The tachometer count registers initialize to 0 until the first
measurement cycle completes after power-on. To prevent division by
zero, tach_to_rpm() clamped tach == 0 to 1, causing it to compute
and report 3,000,000 RPM (60 * 100000 / 1 / 2).

Return 0 RPM when tach == 0 instead.

Fixes: 38b04ad02d0d ("drivers: hwmon: Add max31760 fan speed controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Link: https://patch.msgid.link/20261108-max31760-fixes-v1-3-a61450463059@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/max31760.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/max31760.c b/drivers/hwmon/max31760.c
index ff55f7fc0f1b..cf9ee0ed1389 100644
--- a/drivers/hwmon/max31760.c
+++ b/drivers/hwmon/max31760.c
@@ -68,8 +68,9 @@ static const int max31760_pwm_freq[] = {33, 150, 1500, 25000};
 
 static int tach_to_rpm(u16 tach)
 {
+	/* The count is 0 until the first measurement */
 	if (tach == 0)
-		tach = 1;
+		return 0;
 
 	return 60 * 100000 / tach / 2;
 }
-- 
2.56.1



