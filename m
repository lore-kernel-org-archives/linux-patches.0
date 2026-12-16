Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444967;
	b=TM6nd3J9qCd7sWL0d21aTNYBsvhMPqzd3fLxSAFLJOFfRcvaY1nhlgyJpVFq4Y4FBqhv
	 OIIZ8LHFfyUSME/agiOzVglGysEOPem577CJOemgmuOgkJsX2Ng7NZmmcbHzLpmRIHc42
	 TSNz9GYW2PcbGwPdcYQvoecZbzagCwMvDSKsS+Yr2/o82BsKAqEU/U60Mm+C9mhWIGiiq
	 Gj9FHbH7sqMbHjg/RLPclpF/RAgNMTcq0VLslnLX34BX9aqWMjte4K7rvzr6y/Q15P8l2
	 5ZVyvXGlF7MOFKjRC8mNCcpHPOI/q6Q7279i5eGtIQHq2lQk2LFunbFJqSkvb+Ngojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekkncfUTW2i0dvJTy2qkRc83kjnxxVhe7YebJFFR1G4=;
	b=XcC15aOWttPm/VkQx3+kULJrAgKcuz85Y4a1dp8jBT462xLo9Eu73vxXttYo2Dl1Pd9P
	 MgDFuI9p/4GGzxWE6i36fu29yPUh3ya/+JhHVsfwj3WTVTbRJJFnYjry7zvAak9UMA+qF
	 alNZSASuSpsMHlkCKI170GWFW/4+icKS6ezbKcjdWqirY6E2EIRyi1NsG18as4IEwdKvB
	 I8gVMohctMh7Uuo6CAD/nHyhKrkOMuRfwHCHc2JKUqt+lKQMVZ22UYRUL47FR766ibQhh
	 JcKHgcAOFAdLJcJaDxc/9HdL3kAz4WrYGYtLdMAl4P37CJfctzSo27j1CeIASiSBiiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f4lKs385;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFCA606A321;
	Wed, 16 Dec 2026 18:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f4lKs385
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8C91F00936;
	Wed, 16 Dec 2026 18:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444966;
	bh=ekkncfUTW2i0dvJTy2qkRc83kjnxxVhe7YebJFFR1G4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f4lKs385tmABhuq5BTyCamYCJLzXyrc9Li43Wi5cCIuEu7Jy9Q6Ct/FSeolBsKQtj
	 1TtTWUVJEV4GJJfLPQtoPvJgjHFwiRO5QxlAx+E4ZJyQIRY49SPXzmXX5NUs7rIhzY
	 AqIQYQWZl1d7bP+kOw2KeJQf/vsRI1OzmB7FhKd0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Zhao <shxzhaosr@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 292/540] hwmon: (emc2305) fix division by zero for a small tach reading
Date: Wed, 16 Dec 2026 15:49:09 +0100
Message-ID: <20261216145254.266195462@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -252,6 +252,8 @@ static int emc2305_show_fan(struct devic
 		return ret;
 
 	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
+	if (ret == 0)
+		return 0;
 	ret = EMC2305_RPM_FACTOR / ret;
 	if (ret <= EMC2305_TACH_RANGE_MIN)
 		return 0;


