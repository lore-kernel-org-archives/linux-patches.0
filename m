Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443383;
	b=OMgCC4L1wxoV2KBgJBSOTdpndJDXXjEczSOlRknZmzO4JWmPZMzXfqfOilIwcjzpH5Ll
	 xutPd4eelyskC5BSLMNTfMzYJPbpYjNzhB91ZACGKlIeCeRctmgXcdlrGOlEiIa3INf8N
	 uZ5OZFuQCscqXeiUEFwDgJoQI36AJkle9qJAioihzc4PdN4MtrdaOrjRsrSNcKdozCiFn
	 UYN94IdR0JK7dBEtRXcukNSQe0x9jGwCuYT5HyI4oHZNZ6mipHNLgQ4jQTZak9sWoXsTK
	 vHc3OrO7IQ34QInao/PVCvp4B3ctdC1Fm6VoAgBapGmgn3LG+l3/9lCrdiC5zBpg5Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJvJTa/B2ZhoFv0gdKilDq9kWF3Xs5qlk28XhyTenjg=;
	b=Th7J1CeaCbcb92GeHXUh6M9eW9yS69FMNjMCDugd+CKxjA07524dQ96YWSuO7V0w/Pfr
	 K6jXoOHo/Rx88VdrlfzrzfrJIrxbIXs9GLlGgZ/PDLWYklSgguGk3Uja4Wu46m7mI6Aac
	 +bM0FavJO2fBHSWwuIW5S7jG5Zyicz0kumWSqVYHEXRcuOm+ht3oiVOgTYcG60nFk0pWR
	 KwfKs6yY2Mtr/KNDw0KEwH1C4f1SKVGGMM51jU/xy041eY23bT2MUhn389JU+QITwyK0w
	 K2GQZHxiiYyTCYwavbhS3ualUU/nneNUxJb6YwlD0x7RtNdD/rGVcQIa4yMewDdEqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DertdI4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F274606A31D;
	Wed, 16 Dec 2026 17:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DertdI4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7AB1F00936;
	Wed, 16 Dec 2026 17:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443383;
	bh=rJvJTa/B2ZhoFv0gdKilDq9kWF3Xs5qlk28XhyTenjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DertdI4b5JigivQ0wAy0Iad+OrevHt6B0TD9SuFTtuHn17/F2m710dpE88VOqBtiT
	 hhN4uGVE4hMcsoY2lvtu6bMD0YaxxhU0eIvK91FWYVMIJ1wihbMRVBINiP21RBsUjz
	 Bj5LpaFXix+FkGR9n2Wyf4CUaTzvH1OxWcqHckOk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Zhao <shxzhaosr@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 327/631] hwmon: (emc2305) fix division by zero for a small tach reading
Date: Wed, 16 Dec 2026 15:48:23 +0100
Message-ID: <20261216145302.800022056@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -254,6 +254,8 @@ static int emc2305_show_fan(struct devic
 		return ret;
 
 	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
+	if (ret == 0)
+		return 0;
 	ret = EMC2305_RPM_FACTOR / ret;
 	if (ret <= EMC2305_TACH_RANGE_MIN)
 		return 0;


