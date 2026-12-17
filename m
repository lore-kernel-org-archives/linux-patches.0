Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511417;
	b=m/yQw/E/2LgYiVskrnEN59B/lUUOWtmJb3flUjRpRZvsNGNEPxlwGXrjnhTovZnFIT+x
	 DfZq6fxWCGvQ7fCRb7yCRfa704f/n0rUyzq1v2jvVgoEXmLJ6zIrbtZRnZFGYlvsk7uFt
	 g6RhPGuMNjxYhDZ0AbleDt0lMD3zD8BePCr4RSGlJ/h1vN4tp4XWMa5grY+y9uibqQI13
	 ZZ4DS4A2vu2OFnXyEh1KT5KAaRTbGIhaMPUpZIIEt0P4cmQLF3rf/BSdJKSulIlLKfQA+
	 L3svRn2igHzvcoCNerrfP8kitvbOrSyt/WnisTuUlWBPt1sEvBET6OiqXplalzwu2eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
	b=NSBvl2XBj8SWki45jDG/395WP8GbUKkl1/r4tVifXR3reezxD+SuasJcpSPzOpY/W/ou
	 S/ril1OUTU/Vue2fMFoa0SEIRsuIvYTRvsHw6NVDxnFeYYjbGrpbTobXLByx/rsQza77C
	 UBnG/yeZy8Ea06V8GnxtlPalmz+Cp56Xqims7mncUqdi5/ffllhgzAGKwR3fLmNCBjJpe
	 A5wcstYGEDZQ+htlo7x8TSD7fHtgbG78Rdsh6a7IKmxyOFJJ74NikVf7x3BaPqJ3006sc
	 3OJ0knVwFS9nhVzVDTyRSW2yqmfKFe+ujgiuNTwJa5HX5tu3KiB0I0vnSOUtW3opsAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="cfeM1/9b";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F4F606A333
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 12:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F4F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=cfeM1/9b
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso333849f8f.2
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 04:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797511416; x=1798116216; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
        b=cfeM1/9bnYxHculPqIFNEdaXD4oYBQT6VMM5lJKGEBx9IIBLPGfmIEcVdSkxR/75gC
         YndcVmsfUBcqYtTsOMFRa0cCWHeVCtaXjRW5LpRsBHhHNR80UfJZN48ELjyyhI9kij4g
         qpNnC1PhWcqb9GIH2Cjj4mmDT6WS9qxHL0NoH/skaqmfSajXMDGR8MochxyEb0quxXu5
         tXdUlVu27aIjRgAAnLguPnecSv3XWj1CHJ3Nw3g2Ti7D9/E1FYe+E7yaWQd0Nk70/uI4
         k/MjbQ9bCZYB4vysB5z43mVDkdFM5R1vuQpxwhDlpiCVdaIINSOACYdc9pZw5EeyUKW0
         tcgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511416; x=1798116216;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
        b=dfpgfpsupDPNOk957HOc3cowEOqNpQH5QOdxnKcs+vd5In5UTHyIEJa1pf9pHSwedF
         AyvZLQUqfPrnRqyv+r9EqvoliJTvrnEmIERZF5Isz6PjzWh8LZQ7b6NeCv4dKEgrT7PU
         dK7dnbzWpd9yii3O4fCIL7HJfWnvcBT2G4+yuG5qu8ksHnI3D7Klju6s+JRHHoNdGE+m
         F9IfShAJ3ER+iInYoysF/0QW04TDU3wBB68OS9MHZBlxSecgZePebvBMEruvI6hTyKI6
         V5K18uk3msPyfuc0nbFQpBP1bKenWl2JVBZ8INgFBWoMtkIrLEqwObLCDbtP1Ijex04a
         ecZg==
X-Gm-Message-State: AB4q+uGhvYnuDVFFkYiB/mwF0CbXCzjjLx/Grd0nmtR7BTjsUX6dG6SM
	Q9V3R/8H6Df/L6KRQBueyKjnLBL0J00+ZinEgSqlB08cyBwExpYhGyw=
X-Gm-Gg: AZFdTZek0qnXvOOKevy5kH2V+Dtfhd2w7xKnT2EyyDMbIzCBWB3rBbN+IWYpLL57l83
	xiuDjS4ZZdT4TBy6G5qr/wCFPx0OKyjYGlnnmaa9Shn7kCP3SAfHX4E8gDjfl+R2IOeCYV9aF9N
	W9q/asa7eC/6VoQ4EEz2qUGZz109v7fEes/Tts0+N7WOtZqr6WPZEOIDrylZeVL2cDg41u8uZ3t
	3PIkMOQRQLvqwuBUvBjvWe7Wg4Hiq+MDedzvZkc6nFf5vnK4NUJVLxox79fnImkvUoktWW0Oy8u
	6LDZjAM9Jrp+gsqGcfppmnJUScGN5q5yhopxIybL6tP/pilPdeRB0owXcBY7egcJfKyABmkw8QZ
	h6gLXpA8pIrU2SQcAs2bnCEjpxaJXvOJbFVdy/CT2FHlKHbE/WBLjZ3iA/IIG9DxBCF4+iv+iw7
	IEIhswLdnWEb/dSZVveWMYsUftN5qgJf9xC3xXYMVtAF4SHWdXXYyPqBwT8TzJzSfCeq9l4HIhS
	7qnjhMYOlBYPetSEJYefH/upy6YKvYovE1daJkpwO/KizGxxk25vhMYtuRBP8gXJa5Ck1mjbBCg
	IDlZ2Kg7TjBpUqnz0nXYAuRuPo/R3Xzh0/Jd0nqgPgWtuBxK4ZXQK740ofDdMx05gD22FxUzjf+
	6k3Z2WsXkuUL9Azpd9A/Cm03D
X-Received: by 2002:a5d:6dc1:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ec1e8011bdmr2703712f8f.45.1797511415402;
        Thu, 17 Dec 2026 04:43:35 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm11893605f8f.20.2026.12.17.04.43.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:43:35 -0800 (PST)
Message-ID: <ed3a5d48-9633-46c5-8ac6-ceeba0baa7b9@googlemail.com>
Date: Thu, 17 Dec 2026 13:43:34 +0100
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:37 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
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
