Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399718;
	b=TWKqnKQzY1x+aznhNz+olyK03UorRC5zL/PzZPOiNWK50sJ3H1QT3iBDVjBwGxUHPdMN
	 gnUeix7pD+xYL8CvFDCJhJkrmimQfiPQiP0v4Lcz6awdkEu0PDaMXKgBYtq7kb4Bb6Wn6
	 6iOuXME0iP05IICt3/NJKQ+dCKLnwC/xkpGe/3iRDngfT0hGT0bBeKcgVlFnPIc19/W/r
	 FasRXZl7omH9Jx/zUWJjo27Xcl49/ZXuKxXl5FsPsbqC22YcVH/RuFQIc3xIxOlcqjQCk
	 /3p16BMiDYhyjkhQp8Q15VstuUvJ+QmvICcpyMMfcED3uyYt3iVP9fxSuziWGsXPh/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
	b=fmKhxMR9o9RqftlQctXRJdDtUEa68snpukMSF/5Dfd4h2pDpS+aTZG2EDojJVB/K5yk4
	 O33JZAfS5RLKj4DXUPXuHVGROxD/mdvRrJPhb2jDgoBAtZSw4pR1nP9GWXVzPVwcQxQEY
	 0ffiN7oevmxFxvDmXbmF8vmd8bcpGyCrJHw8sHmuAbhmnJU14VRLpR+KI7DP0bWFyFA64
	 sKWYgH3SQe5qAoc5MjGClhj220ckbVCT2aVKB4t2qQfzSJ8APsHaOFrv4bi19Um8PMPuZ
	 VeCwen3i/rIyNa/U4pg9+WyoiG/3BWqcbQstogzOPR+4aPnHpXZSp8QqrSreSjbAuTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=b841AzB4;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E8E606A32C
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 15:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E8E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=b841AzB4
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so886458f8f.2
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 07:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796399716; x=1797004516; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
        b=b841AzB4t+fS8lfKKJhzaOFds/8qPuTEfucOtJPUfqzDQJJ63ZMJyGXGO82xZ1d03Q
         +3U3VQ3Dg18CJy7deLE7Lcpj6Xf4EPDXwxtcbplLW/U/ruHxDtM0wgVK2u+ZeHhYS8KG
         uaHGJG2yzFqJCFKMsSZPtILi4OpmZGxs+22He/s3mqLZGKKXV5PREcG26Gm7TlLHQ17O
         LA0b0zL8gRwecvoy2W2Wc8sPvHXGzMsyfUCZi5AbGLJ3x/IsBkd0F6MQa20OqCf0NZ++
         cl+2KnXgj9GdTIvaQnX3wCgHGyAu0rzdN18P53egeLhjy7B05nQGVCWFFhOYdcAXOBUO
         5OZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399716; x=1797004516;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
        b=1cgeVYoWbWWuP+TVL9pym7snnrQhZlf+7I5kZ9WvfJconxnN2qq9gEHfndYo+lnl+o
         2VNX70j9eW/+8E9YU/3KTMYhFk5arkbDo/Qdlu6TX75CSWCkV8kHmobVUO3ikqiG1min
         TfqyNa0hMIf08ul5NwNlXaM6CzBVJUb2apZYQSa1VODtsncaOu3d6jcojodeqxlqxvIi
         qLzjPKO0WylK/PkzOcse/18wksJbiYYFOQR1GjY2Te695e3qKjwn/q3Cqp5AvBXg6762
         plYLmvtHL3dPjAqkoyc1lXleSEnbnfTAvsfEnR00Bia640i57S5R4IlbsPrvuTcYSMo3
         38Bg==
X-Gm-Message-State: AB4q+uFR4d5wdED8w8+VQIevvxYPqdpnzobY1wNK1Agc0xhbLO+7GjdB
	i6MbEu9pem+mOBh16bNF5ljwKemIbthsiZPlgVi867zP4V2Qf78aXH4=
X-Gm-Gg: AZFdTZfZPp0fZMxPCec/fdAC/nM7Yr5hFHipqhiVjAS21C1qIJWgmSCMciTGANZmBbK
	vn8IRd+jw7ncNNk7DmoP3cpfwv/isvcDTQ5jHLhiu0b6GOmO81mOskIgO5RkKgfzRRUmB7OMkpy
	rX7dxfGTOeurHA/DXPVILjqwhKAVOXdEq3HjylQ25mqrDEsdOhLQFH1y8//4A5Uitw4k60MbSms
	WNRhi5kck6pkgvG+VjOHE/G4H3NnVMuBM5RbMRoM6vZtV5afj562E1fCONqYi/OpU/7wwEIIGDt
	mIojcHgoNhqcaEIV69Leg98Bh68javVdWLZ3dtT2LlB7oDgEcR6MMF8Zp9yrcBqOUa/IevLV2j5
	6rSzGKEZFBya0LzABPu7Tw85Q0HED21OXasWyY1yYjeG60VmEcjpf4u3Fh+z28Daa7HuK9oJ72G
	iH5A2ND6O9aHQ+zX7hZnPtw3ILIo2RtW8tWJL0wtFoR9YBoD+RNTTvy4VT08A6z/bNCOlAqmQzD
	ku6EtTwZY7jHwRbBjnSv5B4VFWispZwQrGAzBCaxZVfDwpH2Q99ZRFb2JsePKUJEW+orsICLtDE
	KXDjJPTcqLPy0o+hheI7toE+oNtUqHHVF5QZGGLEQRC8WLumsmQ4Um07vg3lICnOT3te0XnHEII
	XD/o=
X-Received: by 2002:a05:6000:4616:b0:4bc:bd14:2fb6 with SMTP id ffacd0b85a97d-4d1e9b1f33bmr4609057f8f.21.1796399716278;
        Fri, 04 Dec 2026 07:55:16 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm5656253f8f.21.2026.12.04.07.55.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:55:15 -0800 (PST)
Message-ID: <6f9152ae-5146-40e1-9efe-fae68bc9a135@googlemail.com>
Date: Fri, 4 Dec 2026 16:55:15 +0100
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100702.047403948@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:50 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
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
