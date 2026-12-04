Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383845;
	b=YeF84Y/HwHo/i6EjFwJuoynINpfIwRxd9Mwjb/TnKDD8xJ3BUb3TZq5HN0cEssFeOyEw
	 +lZubUwZiiyprE2qARO7uDrAB7RdiSVkehQtlAcPC/8/1Y4AMsQ3/wN4kxgpU+YP0DY+1
	 WD34CD4ro/U/GlYzsuecf/RIgTqMpLLOcFNrQe6gojThmdTX6FtyP78TbVZfhX2mmS7VQ
	 IVfHbD9aQ8VTFM56ibTgmkYzHCbKnHTZMr1TzlSzHydQ+h2ymmrbSSYo3Fb8AMlsi0MYe
	 8HzI0dX+k/haGabCmtcp5lRBJhpmJrTBGtZGCAucHM36aKz9C23Pt8FFPcD5DHdnk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JE9FxJEB4U/oyMQ/MxHKekzXEycomiIxXQ8YwUJvZXs=;
	b=tjZ8cn2MupCkolvSu6pdAspRHtzKAsUcmmX7Yd/W8wY2TaSuWfA83ceo2knKOP7j4n5N
	 2Lt6RAXRLisa9f2O4AWZeJl7ig+2Y3OqmObsVZSCkaUqG1O3RMacS5pxPXGUM3xdeMwzO
	 qG1Ksnu8ConYc1yjF9JPorfEqFA8XsHZPSsMs0v63vj7kFs91vXQduyxLaM6oG9q3sThI
	 jZN+S81xJLYB2lcmyFRnAkvdAmLUpKvU+ga3SBfD8uX7QSVJWsn6zrX6NjbOaH6dFQjc7
	 WZ0C7r66MkdFtYVxplZjXrT4HTDoO4FJvTsg0fQaIk7GUoxwrbo1b3bp+o/55ncJZaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wt3hxOf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B79606A322;
	Fri,  4 Dec 2026 11:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wt3hxOf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209FF1F000C2;
	Fri,  4 Dec 2026 11:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383845;
	bh=JE9FxJEB4U/oyMQ/MxHKekzXEycomiIxXQ8YwUJvZXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wt3hxOf2Z2yNZCAR5LhXfZ5L2aJ+GF1VWakHEy8K+Ulatt7eslFnAb1Q+bw5ifWPR
	 8S5EZxinAWeYEoqZT2tIpY2Fd+rCEY3NtaTsekUSQbRZeM42ULlpMAx0cq4+x3YSlb
	 qetGAkKFJQZbv8v6/ysgm7jgsMjr4mi7zKHiukOg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 392/555] hwmon: (dell-smm) Reject out-of-range pwm values
Date: Fri,  4 Dec 2026 19:07:15 +0900
Message-ID: <20261204100624.627946446@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1011,6 +1011,9 @@ static int dell_smm_write(struct device
 	case hwmon_pwm:
 		switch (attr) {
 		case hwmon_pwm_input:
+			if (val < 0 || val > 255)
+				return -EINVAL;
+
 			pwm = clamp_val(DIV_ROUND_CLOSEST(val, data->i8k_pwm_mult), 0,
 					data->i8k_fan_max);
 


