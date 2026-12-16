Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441388;
	b=KiDa33EbsI4dgiUIGu2HUrck4oc/9GIwwbK6AcswXjR9iH4HYJErAdNV8wsQgbNezBaM
	 oB13FQByY3LHzJ7JWTxkRUa3vPgme7nkERIty+DpB6KBcur6jOMexewa52OkfJ45MILn0
	 e970g5waJLV7puCXrae2LB2f9xNPgqFV+Syf5cYI7hOXAVXFLay3ZuWkVH7RMDb5h4LD/
	 o+f9JCau4uyyOA/+gMmHHUItM1V/m7rfUr7BzKIdd8VJB2S6FzGgsOHefWDiqKScSWlaN
	 kp1FS/98WaxKh/ZoYcBzj2xrH+36SGhANlZzRJIY7gUbEL79JDdlG/8VuzQ2x1eD9tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inbOp8GDN2GWfYLeREmraQsrp3+MgrGdvT7ZbZ4XEUA=;
	b=LSKl8ZG+yoDW12uMtrs3M7QjdbriQKpH6SdqyeFTNcVSupW2WTyT/aMXuLfH8NL2bjmi
	 SVOm+ba7ceXoyHrXTWscG4FwtJJQIvScXu3yzw0MbrBf0X9ox6kp7muroZ4ds8Z1wY3yQ
	 KkrlQVKMNKiNWw4dTY9+hVv7md4Y4DFjYA7JIeGRl0AXsXvcRk27tZlM3EKQMKG7ldmGI
	 b3NImosME1ROTDajg62l53Gca/OXU8WKyiNKfzJBAdUv+5BWLouGMoJmHNbu/EsqdhHW0
	 6QHJA2H19sESoO/ZHl9opkBU6RfV4j62Idz5WprDiXkLU55t2hA+iTJAcCQQoNu1WCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1BnmkV8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EFD606A31D;
	Wed, 16 Dec 2026 17:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1BnmkV8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4A51F00936;
	Wed, 16 Dec 2026 17:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441387;
	bh=inbOp8GDN2GWfYLeREmraQsrp3+MgrGdvT7ZbZ4XEUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1BnmkV8OurMf0IJXP8wHL1uGuiVlPCo6uQDmDunezpkypfc+1pq1tj1Emh/86hpo3
	 Uo7tyJQGPejNHqhkbkG6n7hiC0r7ZTUXqMPdVoHC5ktI2YSvmMVh3ThSmV7M4lQSQL
	 9KLs6wkhYVta9xujP9juRsf1fjjJHu9qeFkxSEjQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Zhao <shxzhaosr@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 406/747] hwmon: (emc2305) fix division by zero for a small tach reading
Date: Wed, 16 Dec 2026 15:47:56 +0100
Message-ID: <20261216145316.986822666@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Shirong Zhao <shxzhaosr@163.com>

commit 094bd75eae81cee2aee6fdfc947234c02929fd23 upstream.

emc2305_show_fan() guards the raw 16-bit tach register value with
`if (ret <= 0)`, then shifts it right by EMC2305_TACH_REGS_UNUSE_BITS (3)
before dividing:

	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
	ret = EMC2305_RPM_FACTOR / ret;

A tach register value of 1..7 survives the first check but becomes 0
after the shift, so the division is a divide by zero.  The register value
comes from the fan controller (the driver never writes it); reading the
read-only fan1_input attribute of a faulty or emulated controller that
reports 1..7 therefore crashes the kernel.  Userspace only triggers the
read; the zero divisor is device-provided.

Re-check for zero after the shift.

Fixes: 0d8400c5a2ce ("hwmon: (emc2305) add support for EMC2301/2/3/5 RPM-based PWM Fan Speed Controller.")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
Link: https://patch.msgid.link/20261205012416.100-1-shxzhaosr@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/emc2305.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/hwmon/emc2305.c
+++ b/drivers/hwmon/emc2305.c
@@ -251,6 +251,8 @@ static int emc2305_show_fan(struct devic
 		return ret;
 
 	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
+	if (ret == 0)
+		return 0;
 	ret = EMC2305_RPM_FACTOR / ret;
 	if (ret <= EMC2305_TACH_RANGE_MIN)
 		return 0;


