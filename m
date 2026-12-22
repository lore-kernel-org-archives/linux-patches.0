Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941817;
	b=CTCE1J+bDQOxQD6LdAM0RxJYf9YCHOxVy/7JxEudVfNJ8X3AmiLYudwow8VEtRaLAYPg
	 O3ANZmva3AUD8QTeK1mFa2or4yr+V3LrWFPyIDCpy/oyGXnMHyZ0xBj6wAOKEAo8XMxzT
	 zq6Bx1d+ba6Gktm/O7R33+P0D8xRu157YNVCqKx1Mq4redXfep126rgC35zHblzYL+j9M
	 9g6jwy8pGDmRCnvFUVibT2tLLJPjjqgKgbO0h7Wbd61DCmiQKKBNWosnZ0KhJGv53j8AH
	 58hlbgv7cGeRBHyZKaXApTRM0fIlahoeCbUsSIdyhQY8D9NhvqVfl6s9Lj/9+4wlfjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
	b=lmxJrwOaOwd9VvpFL7Lpu9Qs08hqVcHOUYjFS6LHA4dsKncHlYB40Sz9KOnqxPnblVjG
	 tK0Xjt5AD3QqOMlSU/SzAbTKwF5T1hTj+Q1xvKbF+2+Bj4cDGcKGhydJlbOgWufOEutld
	 U8BvjWf9DTIKp0aosiyzoozQbFkidvJZdF+amzTQ7anQWH37+M7xHOrfOjpmplI4HL2fT
	 0FxCC1W1VhJ6jWi6eq/pruKq/9PMzYyGBLl+QfeSbCKiIXUQbtrGJ/fV3LVYrgM5gBa7l
	 2/81g429Kwq8IElB2OtD5IZ/uquUqvxslWIPqBfgKQ4/mA+NY95Rg0IDlaW3WI2V+Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krcUass4;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C25606A333
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 12:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C25606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krcUass4
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso414300a91.0
        for <patches@lists.linux.dev>; Tue, 22 Dec 2026 04:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941816; x=1798546616; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
        b=krcUass4BJkwaxx29fugd92qmBP9ejqg7zE0JO17sbP2fbPheLul39YSxK8iKPFHzX
         rpZiszBHvwDFWb4sBwlJz0uQbzdSmXEDdy/BMKmUmMbVAbPLw+MrufqXubmvnakf+6Zs
         bQOc/0M/Q59IxS4bfHoo37A5SahYbEYwJbex4d3zt0f5/odKjTcxAqmI/lizNAoTmQ31
         f3+tqd7xxSDq7EzFN60KJlxovgmuk7V5pp/q43h5TTH2tSijdcfqL8WPYqoXMbUWSgAg
         uX+gjlkgbxTcd0WPqZALLrDqrRjQU6dJtyAD2Tf87JUGKOYd2mXmyxXCoVgR/LSjAHVr
         avuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941816; x=1798546616;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
        b=f+sz6aL+ZD//g1pEkNsE6RpHffqBxe7zvCkoeFg521gfCF2OG32Z+mkqw5rEEMshu5
         aQW7+qQaIyBxf9RaMzdwT0K+F477stUjmplePmh/ZqS6GDK7Z7YXJgPY42KPffDtsvdC
         M5H44AxVQioJdM9vfizM0jngECiVjMoGulra56/wnUxim4o8d93eJRVz80UbNtf9WmTx
         q01nl+4ESotxjRUd4kxsLeaYRfi1HUxD6z//UkHhnlf5VkMcRML22aFKe+Ymn4Waws4/
         vzOC0o642mXGTyk4oN+2iYB5jO5087sSCJVZAov1T34QkBoANOmb8RB3CzD0DtS5aU+/
         NgIQ==
X-Gm-Message-State: AB4q+uFTtVt72MvKV8//jH/k/Y6d4oXqHEFptAyhrRwIDksuyA/6IF3c
	pB1lLO1ond+DUm+ZxqZhRcmOcEon1WlGqKHP4n1jgagoPOYZc/jCSX1O
X-Gm-Gg: AZFdTZeN15+CXNZX5recWn/us3G90ULGgQlfM7Vf43VwsHmK4vfCd8xZaB1Q/Q4ET6E
	ry+2nYtJAQrIz1ewWnhvpJfhA4w1bNv1134AMfVGpMhm2IMh2Ok1aJBaqhtYT/1TT6uSuk5J/p8
	XFUUcCG0lRb4ugLZQ35BpPoUJclFr30KoDwm4JDNaDJVayjozPP0jN0hEoRReGQaidzGG+ZgvoZ
	pPVxzX1uw6tEq4AGsK62L1WiQUQzMra/AgCWpNidx8PdFYUXFk67HxhHgVgtd0eXfqi0Z0SaWm3
	hWspxT9UyThrEfGh2NlcoiOEGz+mRVt54FG8gE+e+MjL/TxD4lS/6RkhSsuMbYxc7EvTcljc7Vt
	Ri/RqbHet+3KDwkLMsSuotCx12VWI7S5gmgC9h3z0xK65QtlvLI2PjCskgUTp+slHliqWyCAUKQ
	c+7kXJkcGaH8cGB+7d+ywDWv8FP5QST7xw9lpWEdF1k4AI/fbivwFALLiCilO70cPgZfbMdfn/V
	sDmKRQcmKZ22oYPV+vxW29GN9NmyrAJmiUvi8BkzvTGCD74Z6vybWLd3z9HVoN87OIOWpbfzXEl
	1iJTVMuaUdZF2hNcV4Jll8owc1V2W91AtqlqnfL3QYUS1KxUd9vccjNjEy6EcFLH+mOFo+DF5oS
	q+/5Lein2
X-Received: by 2002:a17:90b:4b88:b0:3ac:b2e6:317d with SMTP id 98e67ed59e1d1-3bbbb4ba889mr1907054a91.35.1797941816441;
        Tue, 22 Dec 2026 04:16:56 -0800 (PST)
Received: from [172.16.51.50] ([223.48.249.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm16624661a91.1.2026.12.22.04.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:16:56 -0800 (PST)
Message-ID: <eace099c-edbb-4cae-b356-91adac4638cf@gmail.com>
Date: Tue, 22 Dec 2026 21:16:48 +0900
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 00:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------
Hi, Greg:

6.18.71-rc1 was built and booted successfully on my system.
No regression observed.

I am pleased to see now the distribution patches are no longer
necessary to build the vanilla kernel in OMV, even though I
have not tested with 7.3.11-rc1.

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

[    0.000000] Linux version 6.18.71-rc1-myllvm-g47c8b367caa3 (user1@omv-zenbook) (OpenMandriva 23.1.8-2 clang version 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/clang 4998b793c17ac742a8b30428c93d882c50fe7fce), OpenMandriva 23.1.8-2 LLD 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/llvm 4998b793c17ac742a8b30428c93d882c50fe7fce)) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 21:02:27 KST 2026


Best,
Joungmin
