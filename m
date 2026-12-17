Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479376;
	b=xovz2OQnok8MDNmmZkoMRzpsUaOgzmMV9i/wo7QUvj+QaKEAILY/ItZH+imti/d8UqLf
	 mXPtkRZl/2Uw5yIEwBt0WvB7zGBJaGt/EFuwZJ9qRHNVGBLBlgBZtub1Z+6H70TLR438+
	 nRtXWOHXRbAAgVwh0fZtDTHfFRrfOh5l1QGoyDNMHi48hCvbcENwTEeRhrb6eOd+5tHV6
	 ti0/9/IDMXn819x8lv0r0/85huuKi11pzKIPo6z3qGcMtsIo0KFDiD5UbjR6iDZJqfxmv
	 dspYXRLXvDOwZ9uKyxSv1ELY0LxH/LjVE8Oyot1dqh2cwxHhEVyc8ERaIA1WVIYE0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
	b=Rrv0zF/lZXiKmq7Snaer1UvH8m7SEe5Pthagq8VL1i4ZpxCjk+ynZ3h5MmN9BB8qV6lg
	 wQr0teuKwRGw53IR/jAxBlpVH76iAwLHFgAVPTz0oTf1qPPEjUglxnSUdG9fHvdK75hIJ
	 YXi0uzyX0/ti1aMSe6JKYGSfd3kaZGI2dWjPwHZ8aqXQicHhjn3qQzLbLY1mzV1pXI+up
	 pw13KcLfC/CpuHmdhn+aNmlAUzXCK31P1JitX/JNAbWhCJ81MOgXzp5dIU1H89FVh+X8N
	 UrChdzGh7wtuUg24Cees2euA7csJp4scE8pQTIMcVf+/dp0ZRK7PcX0X24XA5X/bKsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EezSGA4j;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C415D606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 03:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C415D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EezSGA4j
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so437281eec.0
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 19:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479375; x=1798084175; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
        b=EezSGA4jZTXWP6Ffwkqew0X6Vh+q/ISMvdENyR1saYjbdGM1L8ZOKJpajKOFlUaVtS
         dYnz7ARN0wQPpGsQRhONr9uHUKZFyBBclstEU/lpVAMEY1IF/og1wQ0CKpJC7RkCHpUU
         OV4OCNhQ56Q/n/9L92W6ZrFflAJDlW/snBwDfupzm4CnRzywG/Ep8s05BaXNlpPD4Fzr
         BnCGJnX0Ra5a/gG1dSLPt29lxH+ZzdzkBzR00LQXYuEBpWn+7/jL1sUIMJONmW7pQ52y
         peX+aVq00psIvZ1hhTTVeI+iyoMLJtcxsEClZWNT8qsFTeji+VAhPHlhjvQ5hGHgTX6E
         lOmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479375; x=1798084175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
        b=oa/gV7UL/prbwaQXitUmrE6I9ZCiFtWtaTWDXtf08NGNzF9mUeBaE2qWmeWC0noKcW
         r0122+Ki7LyJv+m27a79haaCQ8vRwAQDnPQhy/ZLBFz+pU7B/Xf5zCIipHy7c3s9m/Tl
         O8u/9iVBchgtRshdKTAqLGvin/NXYsRJLwvmUfSA2D2ay4TuWWAzrAhy7cqcZQU2H/VM
         EZDavmvKcvHb8ZngAg8MaiYnwDlJQlKEaspzorWM9rIuxpvHI/ohDAaKDP2nVopfiZIs
         moB19c0cy7KzuE1PzNg4Q2X5GybX2MDv3x6vc67FEW5F3mVWKYpzIYa5xBp50mZ6Ue7S
         0JYw==
X-Forwarded-Encrypted: i=1; AL+hErGnzMOowTBSMv9nxs0sbYqK4yWf+5ygQoJfYdr3BhdiwTvHSGr8rq0OMlA6WMJ19Bp24gtIiI5b@lists.linux.dev
X-Gm-Message-State: AB4q+uFXGYMwTjSkgxKks0rYv7w9jZNKNsdYIMeIiiVP62Bu3H4Cu6HT
	9Uo+eLUhNpbz6EsfTRw0xqIzyr54i1UmPEQMRd0I+ih/ESqstwDzMmazr98k0/Oe
X-Gm-Gg: AZFdTZfPxR+jc/cHIW0Ckpt3adgkmf/EukOA27gaN0edn0wyXyBMqzzo3u/qz4swS+e
	WspluoP6YQcj3HTMjvFYDnxr5qUpE+uY/udqMZ8Anx/MMmCZ95V8ARLW7v4O64tqxLDAwRgO1sj
	tX+0HvBUo6PKttX33mIc5D3GTx6GGGj44O6EMrMDVJOiCfsBV0ZS5tbQbmWVSRzWiRuCaDPuGMi
	eUiaCcYScMT9zQ/75KIB0GTllyo0uEYw9EaY8K+ns+0VRuQ62J55rgN2m8HXppkYG8OMPYXSXu7
	HnBeMw1s2lVXDekFUWGbQySYz+CUCMzdsF+UEmjJx7SE+B7J3VU10vCu3+UJ4eUvoDPa4hTgb1M
	ofWe2ANE0nsSdCWSMogpxGDBmdMmpQeKhqRqZUFGncBRE8YBsnqFV/ieb7cQAKu42T+/RuoZeF4
	+5aijbF2/68YAZkagBr9ela0ExL1rGdk/uCcBCgScKf8dW2QVQjVrKCVId3I/ADB0EjTb5008c+
	nPzH+/nizemltk2vJ/qJ4Ut6SJnep9WemC6ER3TqpkBIoDlfQepy1hCdUSbUS2i1m+8rXaHWnzH
	59EcZSsVJbgPZocavJwwLdCkzyAPWFRlk/VOWFZcDCJwyGHobOzqOsOPQggdtFOtUPyPNZw8wWC
	VXQ0I+N+Kx50wyotDeZi3+/n3DQTuOWsgrezTPvNAQw==
X-Received: by 2002:a05:7300:730a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-38a7268e4b7mr561560eec.24.1797479374279;
        Wed, 16 Dec 2026 19:49:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm9875810eec.18.2026.12.16.19.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:49:33 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Date: Thu, 17 Dec 2026 03:49:12 +0000
Message-ID: <20261217034914.2230703-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.

Built and booted on a Raspberry Pi 5 (arm64, 16K pages): the Raspberry
Pi rpi-7.3.y tree at 7.3.9 with patch-7.3.10-rc1 on top (three hunks
resolved by hand against the Pi tree's own changes, in ahci.c, gpiolib.c
and mmc/core/sd.c). No new warnings in the build, nothing in dmesg.

On this bench:
- cdc-acm: the CH347F MISSING_CAP_BRK quirk works from the stock module
  (BREAK on all four ports of two CH347Fs, a CH583 taken out of its
  application by it, no probe error on the vendor interface).
- Bluetooth: our hardware test of the advertising-set fixes on a
  single-set controller passes 5 of 5; mgmt-tester 507 of 518, with
  /sys/module/bluetooth/refcnt flat across the run (the sk reference
  fix); the failures are in Read Ext Controller Info and LL Privacy,
  where this mgmt-tester (BlueZ master) also fails cases on 7.4-rc2.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
