Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948128;
	b=3ULqWAXl7m1BwtPPhI4kT4nlBWNEbWK288OhbC4o1mHq3w6B/fBACN0riwPC9bIdPHX/
	 Etv6truZumyXm5t8V9h+dqaycpLicBBxrUezGbHDCQLdJnhFBys2hUKoOQVH4XdWDVGCQ
	 8SE8+j/j0Ti0koalORZH2m1C4voCEwbVwgnOKJ51dT37A2Kp3Geeqwiec5m7tuqMnCro8
	 SkyLBwLtD2gaa711lru6ikfJXOtSOiaAXvOATFSURXOoPh3BYEbJMNXPQYknrLU3sp1nA
	 OCclnoIiBxTBoPxod1FPM2PWdTFy1H935rnA58WJ2GGzmh5cR8OslwK94+UWcwCmb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
	b=zJWCy4frmXK/1UFVCRCOVAZSbfm1DLxuUNfOfEbE1lGVRSoior0WaZdzJ/91EyXuD1Ll
	 e8303AKbTFrfUPZIXsVvW9J6XZ0Njao7C2FuDEeGsJpk7M5OzHcgErIa5+40hZaaTWsG9
	 dtg5KWOHNoLoOw6W6mFFkZfwbCuVa3ZEdXLC9vXH2XgIHSn/rjwO9WYMctH53patDoypp
	 5Gf1AtbetViKpuMwwqSGS/PClnh6ygY1Wf7rIAiQ+JRoItgv5jekJs2FqMpUKwcwxlsW/
	 N9eFmSlaLMvSstIxJKz0nfAKmJJJp2n1coFOTmHcw975e4T42DMP/mrX/LV4f/GNb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=VqhaX1YV;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83CC606A337
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 14:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83CC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=VqhaX1YV
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so6421265e9.0
        for <patches@lists.linux.dev>; Tue, 22 Dec 2026 06:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797948126; x=1798552926; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
        b=VqhaX1YVXriYrBSb2slR4lsO6RN2t24eJnZXdm6vfZ1qJifyo+eoIWLNoRczImXyOI
         iKovzPIpOhBF9jDn6JwNz2BZnh2ZU1niCXADiGIdWbRBkUbVtNGiEWmeeLqwBnBSKDAT
         b2vk6vN4dHEnsEkAX+OsGEQp4UibZZTIrwFPL2nJJpha7kdexlX8MXkqtVCH65Ll8379
         RK09KDluQ0M3YAnX0txuXYh/5CTX2KAkeX8I0RYkOPmoFOj7gSKsSSBazBVXmqyuAJU6
         vFYTipNArSAZbj1c5RbEG1CTqs1lmZipRofghX5Kmr3n0rHiAU4ifpLmRoVLrD4/MiOx
         1stw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948126; x=1798552926;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
        b=Nuq48ErLN79CF+Cob9gCTrRr/xu1jeB1fYu9PkbM/XYvxpuO/0qjox41nnwQmny8qE
         zuz7CFvCI46teyM5MIHcEarh2jVfQ5a0cncHVMHFxYDIsnCZcjcE3WRc5o090cQXzhPX
         F3YeWU7He6dTVVNVsgH2mCTVJ9cLuGYuFrEfr2ZnhVamhcdNLeuhqmjhn0dW2mdudheP
         7drQuXb1Xu2LL9qyOJcaWFNHTwsXpHa3N4OCMthJv4mk7T58AAnN/TayMzC5sRxB3Ubm
         LV0V/Wxha2j2od3Mh9TM6duR/tmQgs1tVB63rwQNMhTTxmDB1xPAFXA2Y4kpaq88AWCY
         IO5g==
X-Gm-Message-State: AB4q+uEO1b6gv/dQgaqfqwBQLHJQpT62XcwyDn3SrrhG2GmwROjP4sao
	DLyKdExBIww/TXiOyPCS9PQ/CFeynvbWjRGkENQU1ITj9mbEI9FRuIM=
X-Gm-Gg: AZFdTZe2NrEx+OZ+R+h53EK9CDengL0gY5jEW7Km0FiJ2vSNc/6y65QJZpv5VXfCjvJ
	Jedj+L/w7MDspa4AQ0hfIdtVLVMdUBcnplI25VGEDlt8wOTA1h3sSC57XhCOPz3DM93i+mCDnU0
	jPNopeajm6qME14+K1VZhPGFve1m3UzZ/293+q3Gb7q8ciwrJos0Yt3gOIYupl7lfPB65naQZwJ
	HprWLlj2SpBcxAbZmQlAHg8No76Sxbs0yeehiczU4XgirFY32Ow1YE/aIbpwgKN9ngPk1+jJ43u
	nXSad/aQVkjJI62XRvZjBhg74Qjr+JEt38ulXqKe8xIEudzREGibUyAqcQ4OJslMtNEv6CcGo6E
	uk5YuJLRszYcFjnqerb9Du/cf5C9DHbD79bZAEVjL8fJEskV7vuVVLRhSWutwWKM+XlCNTotvQr
	WrN5CKT3tpUjerTW7kJ1rhTbyHPkN/0W9rYvqxCCNZL2d8CEfxHV04ure6vmu405tlbGRYQkovf
	t3cO0+B3rAcsuui2raeY034+wPgNQ8t0QxtSi842kNIdyFw0ywD2ZH7eA4Ae2rgl/OoG31o6UUv
	SefJhc0C7neIPj0UcIpp/0iHVHhtI/MiWdVltUq4SBVCFUJXrlWws3ASiUWt79xm/QKLgw4sSoF
	R7E58fpb3IoYVFymb/cGyXM4V
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr45601815e9.17.1797948124385;
        Tue, 22 Dec 2026 06:02:04 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4a5a.dip0.t-ipconnect.de. [91.43.74.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm237470475e9.6.2026.12.22.06.02.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:02:04 -0800 (PST)
Message-ID: <e736ab00-81f9-4c1f-a6f8-8923658eca4d@googlemail.com>
Date: Tue, 22 Dec 2026 15:02:02 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 21.12.2026 um 16:48 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
