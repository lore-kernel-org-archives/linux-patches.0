Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380957;
	b=DA68NR2NgjVeM+yB6a16yBRqWIqC1jgodDcZIY9k3iihCjPSxoh6c6YfkbNJ7q4i7/kO
	 Bw7VUW595LI3+xyEPABvaXpvqhf/f3CDaAiwbbO+SQ5Q28XkOwtx9KFk/JxlbV7XTPHIn
	 8KJJX59FTCMFhLPR/qBAhBvGh3GjyRw3FFD6B/l2JQE/ayifeirxgpucXFUg5Rrw4vk6A
	 +vdmv+/PuNCf3BelU2esB6jHzva8yOADG6cLw1p1wQ+VeL34/KlYj06f1ehxCrAhEbe+t
	 IFcRFU2sWUDPhZf6GDm8UMS4UyJ32aPTVRHIHaTe3z+LJQtCyFMH+rc5Md48Pn2q+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YewAlheaXmUh+89anEGcz0voXemnm1G18Lke+zOgAc=;
	b=mUBSRUFl0t0Q/S1z3siknEXgXd2IpEUjh0sh9ObfRyf/Pvi1INK/dOWrSBtMVV/Ag0W8
	 K631IMjwe4T8QoMMNGssc4I7OkR992r373nEmeSBWx1OYNlxY6u41OAEGpk9LgvpOdufF
	 OeP7ldBS78syu/Fm2vDmTcOMQTP1gU3fV4M7JNGCXjA5waIoW7T9MQwH6zmeFj0MKyUN3
	 8vEOFfxYwsWZdoKbbueLJBcgKmOex+jkPIYRa3J2KZfURLGDvD65Nh6cmCnDg4mF+AcF7
	 jKtNqraIsWJAOLLwLnLf/ZCsVDb7M1qKZ1pv+6rRviLJ3bZhpCQ0mtVRqX5V0uWZchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OhzkFwyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9190606A322;
	Fri,  4 Dec 2026 10:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OhzkFwyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DB71F000C2;
	Fri,  4 Dec 2026 10:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380957;
	bh=7YewAlheaXmUh+89anEGcz0voXemnm1G18Lke+zOgAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OhzkFwySU25evNF06QA43eIkkXTukGrKBtLHyKCzSanXvxO2ziEPB3LDuHH4DVCBa
	 RhNfAsUiXCpZzqSesTp1u4SD+mwyhS+CGpt3aepqdVrEpQheitEpousZh0eb5CZBSe
	 286/Mn4xusPJWf+hRd1cLxZStPDMnCHEIQ4Z5/cM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 498/742] hwmon: (dell-smm) Reject out-of-range pwm values
Date: Fri,  4 Dec 2026 19:06:02 +0900
Message-ID: <20261204100648.368288363@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -1030,6 +1030,9 @@ static int dell_smm_write(struct device
 	case hwmon_pwm:
 		switch (attr) {
 		case hwmon_pwm_input:
+			if (val < 0 || val > 255)
+				return -EINVAL;
+
 			pwm = clamp_val(DIV_ROUND_CLOSEST(val, data->i8k_pwm_mult), 0,
 					data->i8k_fan_max);
 


