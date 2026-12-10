Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914931;
	b=OGOS99wO9MK91wyWifciQQLISvuXgHmo4iPYOp20iRho0LLqNrZOl1QKY0VNpP/AOUAD
	 z2pTlfTg/i68hqD2EgcsVZFpgltpBGog+p0rr+UlPh8v5y2WeKGKUvD4SD8hzpACw7NiU
	 WV7I3OY+sZJAxEcFSUOs7pK3jFmpIwwk5PVfmjwaJbxXTDhtBr9CT6H/aAmbQP/5Jx0dH
	 sHW191JXmjwMjhTtYsqecgdiPExM/jRvppw8U1NDr1B4hwAtV/njuNdPo6CARbDxMDr9V
	 Zy9qKLDSRXmRrIiETSnc9v4+VSlWvQX7wlFEbH5p/eKIvX3H5YcbAAyjLjMlXCFQsGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Vble+AGvY/iorFE8GnE/g/+y7OBFqLT9tGsiW15pjXo=;
	b=0ITOd8y45DD9nYutHVDlh/3VtIHI7CnbyHwqwRkmugwYmC+szzidAYGZI7xwPIPqKkbi
	 5/6qImZD6FTMfW5DqzWLihOd35DQ9ntB2ILpysXtmlldaZbGHnf3DbbLGd14ZfT76uQQp
	 HA90y3OBRNu5hkiH7aEGhAcuTYG1peC9BReGlBJEXtTm56HepHBvWvlc3BIzFFbLZJfsN
	 5BKani4GrxCy0q+VrmMwnlAOaUQhQQ436XU2J/9Rxnb7hbyfK6bsU8hjevaRWIH6Wm/NY
	 anTkhhtAs49u6ZDvBzqTNi9Cc58MRh8FkjUg/W0o1q+71GS7fe9VXr3wWA9cEkOyfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l87jV9aM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1CC606A32E;
	Thu, 10 Dec 2026 15:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l87jV9aM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355431F0092B;
	Thu, 10 Dec 2026 15:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914931;
	bh=Vble+AGvY/iorFE8GnE/g/+y7OBFqLT9tGsiW15pjXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l87jV9aMVS2gXqoIVCZs1TUegRlAlU4SmhTKA1MGdNQ+nSnV5feaCJ7QGQa/xt+og
	 80OiPrnxjy8YkBNfkwar1+zxhQBwDez6YXtOAQ8j38WUYkOGAacNlpQ2j984JRhdI6
	 rcnbKQsWWGOboDKr4UQ7d6fpbwDKnWB67ckdJtUQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jan=20Sch=C3=A4r?= <jan@jschaer.ch>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 444/592] gpiolib: fix inverted trace values in gpiod_get_array_value()
Date: Thu, 10 Dec 2026 14:38:35 +0100
Message-ID: <20261210134043.517500218@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jan Schär <jan@jschaer.ch>

[ Upstream commit 601acadb79b62ee52edbd29ec69d8f677dc32dcd ]

Almost all trace_gpio_value() calls report the raw value.
gpiod_get_array_value_complex() is the only exception; it reports
the logical value in traces unless the caller requests raw values.
This inconsistency makes GPIO traces confusing.

Move the trace call earlier, where the value is still raw.
Now, all GPIO traces consistently report raw values.

Fixes: eec1d566cdf9 ("gpio: Introduce ->get_multiple callback")
Signed-off-by: Jan Schär <jan@jschaer.ch>
Link: https://patch.msgid.link/20261120130208.89621-1-jan@jschaer.ch
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted the patch context to retain the older names gpio_chip_hwgpio() and FLAG_ACTIVE_LOW. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 00c3a4debb4cb..db00720032e3d 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3249,10 +3249,10 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 			int hwgpio = gpio_chip_hwgpio(desc);
 			int value = test_bit(hwgpio, bits);
 
+			trace_gpio_value(desc_to_gpio(desc), 1, value);
 			if (!raw && test_bit(FLAG_ACTIVE_LOW, &desc->flags))
 				value = !value;
 			__assign_bit(j, value_bitmap, value);
-			trace_gpio_value(desc_to_gpio(desc), 1, value);
 			j++;
 
 			if (array_info)
-- 
2.53.0



