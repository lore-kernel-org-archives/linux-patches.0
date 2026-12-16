Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438753;
	b=UBy55m7tSGbGSWo1x4x5yRwvUG38Zi36O2W3LpSh+J+cRSTBLd+qqBXvd4O8p0CRoLPM
	 EHmxC+y3c3ThFy52WOp6LI/KT/rb2UZuEqFnHQLjTJ+VHIS0uwAx3bnGCmhjQ6csC2Iub
	 xxGJnuZI6RrTWj+cJvdxljztZpNytb1CYFTDKOqtLkJHr2E1upsxC2KqRXIQofQeC0PIQ
	 QvnH6O2NNaI0bJm3l/yjIs78FhY/IIP38pfH0eYbN5bybiRD+ivTZlLa5i2VOMyIVDumE
	 Yi93LD3e3+yCg+HDFRCvfhanm/7wUjRnINetFUK2Ywl72OQqg8fHX3aoaqjceO2KBag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MZnt6FPouciemcjwTNJP/fnnaQIKURS3lpVCRQIiW/M=;
	b=k9KN9Qy+SfBHU6Oc2Ao4/6+ORpcd7+d0yrAQYG/X8ZhiaqoFZ6622Q5d8gOlNNNCt9Cu
	 XZiJZyaG/OEhFB0reJvc8gVkxoxB786uWXNj6AQBEg9telPudiHfMsEITFSJLfi3YHXvp
	 miUlky0eDcT2J9XuV0srM0eBvyndcispYJMNMrMqaLOZlXQDE1k6afNr1OiYaoIQ8165i
	 j7nJEWg/jHa1NN3zkowpftV4TyNWziNqmqafH1+I49JHP8roaz3HMMH/qEynfYkbibjM5
	 Ttp4k52svld2J4qY+xUp3tOrD4DCK6P2sAbJZIakCRHmstlQ7j+0eRBy/wFs0lZ0Fdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yDOCdzMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A03606A31D;
	Wed, 16 Dec 2026 16:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yDOCdzMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247781F00936;
	Wed, 16 Dec 2026 16:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438753;
	bh=MZnt6FPouciemcjwTNJP/fnnaQIKURS3lpVCRQIiW/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yDOCdzMa0Otw7m2C+tqSbWhQPuAi8Pcoofjg0SmfUg4jPrndXcj4Qgu7BtHqdmb/D
	 PwJfTbnDDIDGXmWi9YNiT1eOyJLOaaQIATwwfDbSDMai6Gg0Gl0m5rJWRYtf4WE7RO
	 wbGzcvASQSA5wXEVoTvPCXnUgnNNotlz5zbec2go=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Zhao <shxzhaosr@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 455/986] hwmon: (emc2305) fix division by zero for a small tach reading
Date: Wed, 16 Dec 2026 15:45:14 +0100
Message-ID: <20261216145339.989647795@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -267,6 +267,8 @@ static int emc2305_show_fan(struct devic
 		return ret;
 
 	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
+	if (ret == 0)
+		return 0;
 	ret = EMC2305_RPM_FACTOR / ret;
 	if (ret <= EMC2305_TACH_RANGE_MIN)
 		return 0;


