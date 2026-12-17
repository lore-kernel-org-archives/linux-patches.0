Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469224;
	b=wyksoVTYWcQluygtsKnVocF0h7fcXU/oNwmP+MDdYbkza8TdLEeeUGtvn/2Fs1CXQT58
	 TnPQZeQLKSeUHYkC/FR4I+Y6hMYkDePb+jd03LAW5EtVPHCiy8xrZA0VCnamCKlCiUuCw
	 jGNzCGZlfuEPvh2mva6xTo5EIqr+CLdsVyVa6eIAjj3so2PPMzPIVUu+epImYpmR3kvWi
	 FVVfr8rLT4RVM7QWnwupTgq/rMPYtt4Ygp70j2SNVmq2dDJBCqpziuTxlPPjjG8CjVJch
	 mvKquHtHcxNvoEjXLbL9Ng4gK+JHLXxtizD69LU0Lb4+oi40TxcFYO/ypTGmcA/1T8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
	b=H2BexDZb32Et3s6p2F6jPB7sP7GMXlMAIcAIMODv/okNgRevs5dXkkQSYqxDhZyhVWgU
	 LrnZ9d/kdjSQdRse71W3p30PtL4Qio9FGbQASOhBQZU+okiedwDeEH0ghprGe1ZHtXR90
	 K1qdga/TXtIp2y9I/HjCVFxcPZYwtpW3zU5q1bh9Nx4oVmWSvWkRjWzRL/VrF4a4QfeYt
	 gKCa/0pbZc/3MF6BCV1+KbSfEZ+53sazp4YYYCdjrr+bs7QwgJB0ioVFw+It2ogBT5/mT
	 x+b4LneE0ThpVuB2+N47lhkPe6lMB8mDG+Op4uQIYorTA22VG+T53hv5xOaCZl2fnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/wAEgCp";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CE3606A320
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 01:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CE3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/wAEgCp
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso467128eec.0
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 17:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797469223; x=1798074023; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
        b=A/wAEgCpNLQUUfHovdXrdIr95LHUxRya6i+ljHqGuUkYzSg9vF95S/Sig4aw6X4zM0
         KhPvOhnKlf2Tl3PqUmjPj92LRD2sKXg5jNrOZWt6W2bV6G/qaSvDjsYKPbK7Xi6XUPdk
         Zpk4UDVY77WRLiGo73twZIXa/3xKW94Feoyi7dS3cYQ3fbM9oOrgjNprIr7ppOowwAQT
         MXYb2P3SggfnREKZV0wmUxhmZ/1VgA/S1enjhbYeThtef79ZDBpSz8qymVeaSzqU8IVP
         1nhdbFMiEeamkrpHWX+Cx2jx7HktgCIpQQJDZlXLj0AepLNYqiSZk+TpE+ZA/abnmOTE
         KkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469223; x=1798074023;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
        b=bWkUZTzl2rMP43WOLJNY4W/Tr0PkkJZ2nmwOXTNjZ3yOhjK1no9rUu2bFEr1GTM4Mo
         jLxL4N4quVEf+51V25wbeaTRn2jPGYez76u2pXruxu+L9yNfsyjFF58J+ECM4qYct3yi
         5XKwKul1pnJV+KrJdvL/BIIjKLhP2T3JOOzbhWVR3ygzxTdFR+BwMgPLP0/XYT9HNfvG
         yRMLsjGgCS5AZdRTypp59pZ4HJHYOndwNZFLrrxtU9mg4ubpASYdj9vGgoTKjH6TKZR9
         h87jc2zuIPZdH9af/a+NK8AiMaFoZtRdsSSXnGWC1JO/HooFs9oMC5GPQEfG8NTigKKZ
         m44Q==
X-Gm-Message-State: AB4q+uFH+7fZi8PGH3RC0mkPJsV5BBFDneNdNFazW2t5p6TO1o+Gn8l/
	zQULRzcJM0LUeDSKhPglQOHrzLvBM2i2/7vkzMsibqvUyj5T4L21oPeR
X-Gm-Gg: AZFdTZefaB63lZfq1PKlmpzhSJNbmiBjRBFNWh1YeOXHZ1O4Zgir/zP0HxFlilyHfzF
	FMQrxR0Sx7AbBhqOfSk1dWCjviVPN1frCgMGE2tw5BY2T+pKvrgCVKGQeeAXnPSymfSaXdko5Z0
	2wxdeOoJuvZOkK6WaeKYFTygBUngMCwAuibPSqm5YgRHEuadOXEcw1/3T9PFnFJ0qOvUUQ3wmOM
	iA9S+SVcca2S6pHq0aQXGQlZ7IhUE1JzVMezHlUSrUOV7CZ8Q/X9DjA1arrtVTNe2kPZwO7pjS8
	eKdEsf7g0BcEUPk6q2otw12gqXThdfKIEI34T5d8FTcwtN3hGLOMaHd0NwaoJkt9PoKDQApe3Ma
	nUpWlrreEO4HGpmm5QAIdCALkM0JiYrv3jcGZjZ3mIfFmMEzeSwJgS9aDuxPvlyQ/S+7Rbfs02n
	Ji4rALuuks+sGMZzbQRVgwyy5vYvnkoeRzULgiNQxX+mP2CL6UsDBMCnLNd6S6Raoq3TFVgmeBb
	SXkUxhWPCN565Fsh5kvgWxsst3dCQhB0jGEsmKAonx9cajfVQ9EZfL+S45Iti9q8dqQ7LSeoo2r
	6aEIcVKZoUEVlCOKKS5ytMlaKluQcn4T7kPLH2g+7IhujGkWEO7K5zqNerwIw72T/k2VCicTO4X
	Lk2t50C8=
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a721ec931mr155278eec.3.1797469218363;
        Wed, 16 Dec 2026 17:00:18 -0800 (PST)
Received: from [10.222.2.168] ([59.20.222.203])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm14202743c88.8.2026.12.16.17.00.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:00:17 -0800 (PST)
Message-ID: <21c9efa9-2e55-441a-a6c9-246effe96c74@gmail.com>
Date: Thu, 17 Dec 2026 10:00:13 +0900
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 23:35, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------

Hi, Greg:

7.3.10-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: Arch Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.10-rc1-myllvm-g8542642e70b9 (user1@arch-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 08:22:57 KST 2026

Best,
Joungmin
