Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435099;
	b=0fVBwm+hV+ka7t1woewcKCbizrQ+sWVewJRav8osbTVVPiD4lg4jVYWbxaocsB6muqUO
	 39ND201MsCFHP/eeyKIQ8uLcRx+Pjf4vHR5KPtAMw8J5bWUnXqfZSt7bfYMflxg09S0hI
	 jTE5Z1vbK51RDPr7P2w3p0wz0ceLTD1r/WC1zuS4mgfvdvf/zfO8OtA4XA8hsR5h+IaOC
	 i0c8QJq/L3xGFR4G8PGu7yF31+aDf4+DIW2QahoGmQ8CqZWgQdiD74KKHFo+RhCbQR1RX
	 9+3d4ZvFmJ29zzj4v2TGp+LZ6ONT4nUJNi1rwb24nx4OWPiFsRIgK1EVdJNyMi4oZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aairjB2VFYYzGzgQ8UkBAhXBdp/9VZUS0hgpbvxFtCA=;
	b=e7CONW6tlg/TutfK9GuHI8Qnen/KiX1zNF2QqV+3yhUIck6JyR6Y7PB+9eBTX1DEqqSJ
	 bEJki5h2mrtuMK59S0gF32qHNvIspHqXoXpP8//17jOrb+snp9qb9jSiKXFaytdh1Hk21
	 gG54p0uHXT0SWJyHRcTKZawyySiLuOGXXc2IlXen7hDmu3/8yH6hmcE6rtniGRCtg+UVy
	 WqdIjiGm+e/c8a6245YZwdf0R6/SjXMDnLXTpt73oKWyg8hHyfkgbOfDT77xZF5xpYW/L
	 AgBWwZBcRIlre7/2mvIyvLECgFsEj+usqJMz9/TilU2EIujCfvTPM3LZ1W1Sb4bMRRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZsDutp2o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055E2606A33C;
	Wed, 16 Dec 2026 15:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZsDutp2o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1350E1F01566;
	Wed, 16 Dec 2026 15:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435098;
	bh=aairjB2VFYYzGzgQ8UkBAhXBdp/9VZUS0hgpbvxFtCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZsDutp2ocaPEvM86WScVkL/j3fK2iVD9a3QYLLx4z5GSXKFlYgacl/5Kq7yuAudSU
	 YTCUMQm1saMuHoLgqh537UwqQ0hy7QCx4zfmGmHOL0zFtH7xJvuki7XZuQBKFRhCPM
	 UCUW0HUhzlCx/WGfBktYWf9knqcYn8wVpT6Mqbww=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Zhao <shxzhaosr@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0531/1124] hwmon: (emc2305) fix division by zero for a small tach reading
Date: Wed, 16 Dec 2026 15:44:32 +0100
Message-ID: <20261216145355.794705475@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -270,6 +270,8 @@ static int emc2305_show_fan(struct devic
 		return ret;
 
 	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
+	if (ret == 0)
+		return 0;
 	ret = EMC2305_RPM_FACTOR / ret;
 	if (ret <= EMC2305_TACH_RANGE_MIN)
 		return 0;


