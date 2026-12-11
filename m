Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026054;
	b=fCDXtzRrcgK4S1pxdQy5iVEGR6ziL+RXdV5uYDaOUyJGbI6IDkbsDMBqNYKtwwPMUUk0
	 0ezM4ConAHw2ckxajFeTXLCwxaRKxTqlNLy33+36NMMTVd7NOog8Kghe91KMvycckgipM
	 9+3VLF1pehT+Enq9U9GH4wObjZvcqDVE86zuTLZ6ZOgobCuIa/Jd+Uu16syvwJKbe672x
	 eq6g+BgwRcEHp9li3zAW/M/uLmSOGjj4snIj5v8E77QZiv3UbPJ9viWx64HwAc65TxBhl
	 9iKpZsd5b7ZDXb7qbAHabkSvyKMcT5LLiGsbttHnFXRXuAqs/U9dDIVWb6s7rfZITdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
	b=pDZpSBDMrBJ9ufxb6dEf8gxfrcsXEWc6l6NDT0SJ4z4bO9DEMDEtFIGe1gbxg5zVOD74
	 AMAck4YzEW7DdZgfwiRaSVKLl1voUjCuSBMQzGV9NxjEAkBKg96DAfFvXcHQ/RAWlyCF6
	 vR4vsf1Fvv0nGqBYRZrbw1JD8/9E6RFNm7pIBV3qCa4b6SPkl+MNuDGotdkTRGZTIdA3z
	 YuZ/ftwqHQRMPVNKaqhUbnozRZiGXrRUhYTyhLhS/GBoqeycY5QaChYTR0NIK5BpHGpfl
	 YdT6uy3Jl51ULTQB9iuYUU4Ks5OcCFVc9NxoEFq2ZTZmSgDDN7SdxEyP0FHh1hFziXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xHAmq7ax;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C930A606A33E
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C930A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xHAmq7ax
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so11172805e9.0
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797026052; x=1797630852; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
        b=xHAmq7axcUgP27q/ctzqp/uEwzFVH1FSgmvzCUdN5qyWtdgzLc/x9Dym4ko1+7blfu
         ysZPlyiVXM2DgCeR9Dfsf5/o9tSU3KadYRA89DAKf7eYq3jXOp8pJkJaRVo68Wa+Xrab
         1OafOMvXmmu1skEs91BQ+eLeI666TQOtXGUujT6hIQtgcex5rK1f7/GE3HaryW0jiteb
         RJJrVyG9Og6bLugHfU9fo+o+WLZvS2XRWNd/zSJ+HePBFpLJZxHk+UfP4YRKd1Vi/oVF
         fiaLqCP4c6M4fjDhKXVdhJv/OHVowAnmZjrLICw4eNZHsfI2q4564vyg6N0yBoXqyUv+
         YOFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026052; x=1797630852;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
        b=eJNSM5tGfbmzFc2jx+3dikb9WqWHG4TEWefzLVsZKYGk5tuRJUrVbwCU82h0sMi2LY
         7NXzJtRaAn3OjKXfo5nuVtA2BgMcC3HYtMqpOxs/X8qPx1va9GFAiXXXke8RizSjbPHD
         gj2k1GURMOCR+D+sl81XwcE1iwjGKP8Hb+7BIfHRvVA3rOuQiP9qWugqpnBdpxyGaeqw
         QseEnY6K+n93G394nkg90WEUnJZQDnoojd6uz3etRb84Aezw5Y+7H8eDsTPU+BL7xV9E
         Xh6e/gEmsYJ768MWlxIe4X9YHkLZtrrAEuCeSOPdle/xuHvuB7Zyg9BY0WkjZaw2ogO0
         Cb4A==
X-Gm-Message-State: APuU4Z99w51Ru1a1O9Wa4thZSvxtbBM1KwTOwba26/cfX24j1rka2Cuj
	174JWDb0to0O7dmjmkignmPx+hAKjESGs8qEbwLihWzgWVPiiy0HUbk=
X-Gm-Gg: AZFdTZdXSlylJK4jS2QoMZ54iqM09G9T2zA/xXAbfWopbvT6CBLhaAQl9QrnL1tZOMM
	Oh8hbI+Vpa6/iAcYmP1eRp9+keqma2mJTfMJDn+NtFoI6yguplFYNr9aNXWOFhZP/dCUoK2JCtB
	SXg3t+860YnsWuR7MxrZBqOHqcxVd8E/fyN5ecuCzXUZLLq6AaHoAWG7yqWLgD/SJEy/YWxuplC
	+CMfwri2ZO5/a62OcmgCk5tWI/CWGOREIhTKzq0PtMX7nvR99NiFBhxAx92JdID9FSSmVBHHeKg
	KbNiSry/FKAx5QnhSBnrq1PQMFmVIjekmcv3xTQSZbbqMn3MwzbUTgW8i3+NUCNROoHMYWUpo9a
	4sReI/aZ/lHaWzzD38MCTNijU2RFMIDS0hCzQH6kLo1uDGTzoixq62ZkP+q6luTcWnLlais84Cf
	89XBvS7HR7+AdGPTCVoeGTDOFOmL6SYpWHNAS427rAteN0bxWWg0VYp3Pb3ld2XR7hLUmsJBvEs
	i/O8lEIWckrfi7WKJXP3gjKLKAIxVSCqURLpdETacZSN96tWm5Y75O46zRW5OlYE+Qk6sGE+PtA
	cSdgRdxCLWBSosTfiXLx04KpQs/9e/ExjQEAwh1g9ye+qfazsUR4vqaSG99MS04iq4U2d/j4BTL
	6B9bn
X-Received: by 2002:a05:600c:e556:20b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bc27a06bc0mr53528025e9.11.1797026052210;
        Fri, 11 Dec 2026 13:54:12 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af86f5sm34419675e9.3.2026.12.11.13.54.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:54:11 -0800 (PST)
Message-ID: <14da9276-07e2-4c38-b13d-4d885fa8e896@googlemail.com>
Date: Fri, 11 Dec 2026 22:54:11 +0100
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:06 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


The warning message from -rc1 is still there, but that's only because Sasha dropped the causing patch only after Greg 
made the -rc2 release; so I guess it'll be gone at final release time (or with -rc3, if there is one).

[    7.691437] ------------[ cut here ]------------
[    7.691442] WARNING: CPU: 22 PID: 479 at fs/libfs.c:495 offset_readdir+0x1ae/0x1d0

Otherwise it looks fine.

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
