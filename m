Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008093;
	b=Re9BG4liOrd73xvp+DQuiQw87110RNwwDtAcFctg6hIqH3Aguk+ox/bB5XXQ2vQpa6b2
	 QAQ+NfYk9NU8E0yzFE6dabr7zdrgOhAL2j4U1GnQbY65T+9K1qgDZxntAwZK2ycZol/lQ
	 d1cTkAl66uqhBxnCza6Ncclaj//l7h/maiAymAthiKnDiKiG+kzUEQP3bQBu2SmDukhVw
	 993uueI1XIoOjP54j8AQQ35cyLNd2XkwD7PSy9Dzh0hyfoXQnegN6ayBbhXC/Ibmn7D8O
	 dX6KkZ3/MiUHGIwGRdBoyLALNOu8w6GNYCakqv68XbXXlp68mndYCxo8xC36Y6x8AcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
	b=HMVeXr8QPwSCr6MQZrU9IWfx9X7bLjALXr+IOuu39PYVPHyb5/OR+80NBgVR7w5LLrpq
	 GlKIjGWDRxlZNCq1EZj9a7vBGShOkD5udwWamQYWAV5ES5PxrBRkrsQBWBZAHU0fYtfQp
	 oUz8cJVIULPSzZP+rROg2AYY2DOZ2iebUYXjdRDQM2P7EuTnR3g/36zpnJer+o71874fF
	 1EjChp7V/H4F755YOmZlA3xXKZrwPAme9h6l1zG8/c2pCxaI4nEQe2eC8x2kilSpl3lz0
	 G6s/Nx/uCXq+iugxBu+mjPKhGMBM+kaVVoVH31/gtsLAVV83x/5uhzrQGLDMH/qnI+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xBcdTNzh;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868A8606A336
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 16:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868A8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xBcdTNzh
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so870505f8f.0
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 08:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797008092; x=1797612892; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
        b=xBcdTNzh18y2UsCqsvaP/8JRZWZABNfOxgZu2tc07imHEbtk9TIEOjXvbeaauyucbV
         Yo4Bhb2q2RlIP4pe+7jwNTL5LA4/zeQoMaMhMnxNxfwdrdEsl5ouH3vYCQAqPeHxu5Rj
         u8TXE90rhB8FHc4ZurmdkviG09OLN+UhqGbZ6B2eC/fLjiYC5IYyZUxO7dG5ZcOeai2P
         5B9/bvnSxgAcTnnzSMtOGEGM+zbR1I+mvs7QRl7kZgXWMfqb920OXdYI4R7TSBFjG4YN
         zgTIIcCFrmpe3FNtxuJ6yVkWZIUzT4oP3NPL36XKoGwkNflVOeoKsz++Yy3/mJuhTB7L
         IvlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008092; x=1797612892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
        b=g+Yom7tY7KbamXm73/Ld/cS9RtcYsWC8HO1o0b6Xp1hd4o/nXLaDsWqr6RJgfuma8u
         EFz2SzWPOq3k4wS1MtRxZjVcjYuDC01n74rJ0qkzMqZGfYmAszWitb9+l5cffbLtiJ2G
         h6iUpSdlONO0KOcnwzHBAv4wWK9LsKN4kiQw5Q1fSeKD9ZbUyhwlndpTUq+uJ7F02n4o
         gmsdrH3gXt5PYOH+seTn06HY9o03esConE/OFYlOI/n4sCqOzwlbWqvzRw4FF6kDdQ2G
         WP2WTI38LvUWQ5wkziatYbfntHOWPSsBF9OOwACC/KUwuH3MCsYWoPJACKPQfHchX0Op
         GOhw==
X-Gm-Message-State: AB4q+uEVITCWe2pIq18VWvfzbNx8uKX5cSMGI3avRN+8NNwtgLV9iyyu
	a4OmiIqtBffwCgEYuZ9x4oLUVDPa01GOQ+StORu8jt6J8x7vVegmeAc=
X-Gm-Gg: AZFdTZdExg0WzLuRqUgQcN1oPDM6uCFiJNwPw0ZSOxVDGFyKh5yYoftV/MiESHSjTcO
	Y9fDipNDngEZ0sgvfY3pH+aZCGsjBr5TMIUwm1yH6v4FwtyobAI9zO6guW+StEjlmPSZwRiiis/
	g6alHYTmZTvr9brRT9kSRudHggm/caQPcMd4ASgoFoB7GAOleb+G+tC6KmmNI+FTu+vB8JTCgm+
	LURc2Hed0MyseKu4N6CwmgH+IMi1biTAA7wjfQAF0JSdbgoby6bUcEjTc6pf260KwIma8tlRjRG
	0dQQU3X9zfxJYszXRaqkR7vGY243goGIBEN6rK9kajyJlPTBS240x1WE5Rdk3Ni1x47CJs9OuZu
	Hjdb5Gblovmi1vH1GaRghQ0S9r3KFeTDG/P1CxftCK9pBo6JI2JZn9xrVg09XV//n+KG1Oo0dKM
	laPOvyotV3cmgkP5yfFnMWn55nwKUc0+i4+m/1R6TMgxMC/NGMf9Euwca6s8yM5GmvMNHY7vM0f
	qHeAK8GXaQtvDsyzUvBe7kvpGIo8sUW24d1DR/TfarcmWmAJIbT3gmpJxXGTeHs40cey2puWf5R
	WZmGYO7ilIH+/LWhH0qFP+T0nWaST5H/T9kykL79o2fC/bXxZ5I7GpGFIpcQNxxout9BWXpdQtw
	sDSfN
X-Received: by 2002:a05:6000:984:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4e33f031f82mr6067906f8f.42.1797008091859;
        Fri, 11 Dec 2026 08:54:51 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm7198762f8f.51.2026.12.11.08.54.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:54:51 -0800 (PST)
Message-ID: <ef364fcf-0f0a-43d7-a140-02a19ec73be0@googlemail.com>
Date: Fri, 11 Dec 2026 17:54:50 +0100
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:32 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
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
