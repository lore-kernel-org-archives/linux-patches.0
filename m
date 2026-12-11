Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013172;
	b=G/FhG/21aMnOntbow43BdbmFRUpa2fY6GsADDghQYGKB8Xa6r30ra4Rjq6St+g86ZGkY
	 ccdidG7qb0dPJQkPqgG0YBo2Z6HY52K2ZHipuX6I0bR+SgeLQSm5ZUcpWnXsVCgytka1f
	 JqALp1bpPFKsnCGKFLZ5MvPzWqnFTs2uqlIaHbyn8LQw4mgh6P0B26ZFTCEGeqT5alSDO
	 i2dFqmTKOFkdk1XdogbTdMd76dKz6BPa6bXYHnjPE4j7rqyaCs9FY96imQ0ZwgpYgwETk
	 v7BJCOCA/BpcBX5hKfNkXtUGbuwAv+S3z9Ug1qC892PpcUHnO+CUKz1PKs72o1YDGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
	b=2GLjbUggb23Jq8PH7YeJo076O6iAQLijAHw2fEG/58B4geqFqFku0LmCDORPc0IdK8VQ
	 6V6Y7Na4NW9djOpxGwHgOpYrBBvp6I7oRk8rqxbBelS1Rynxcs8vtgRObWn52XXgZSYu/
	 wu2mCr02DVPf2tA9tDm7nh447Gd+Zl0cvfv/ZhFEWwCALugaOBVA8d8WiM3Vz5iqCUwP6
	 GeFqTU0ClLSHwnS4KErtSLxYxGf78oMAaKxJL0TNnjUrbGIO7s2B5ampsl7ZK3ZR79Rma
	 buDMrx2rIGobGd18O6U19XSrpVTvC2+WsnZlh7nFy9SsBOZM2BENwLMa4sBT41VMIbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taDeEEI6;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8519D606A325
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 18:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8519D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taDeEEI6
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5361e313e63so12839271cf.3
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 10:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013171; x=1797617971; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
        b=taDeEEI6NxDN+LukaEb4TBN/pFkeHA1XGR3ScYFrbvf7fU7xD72KIXUmT8O+x1NBNU
         E3yVqUNi8eNlo05tCTwtROlV+X+Yg0E4GwbZ2HjfecAdRhO8MNgkO/M6ODZQ68GfxcCr
         +Na/LoyBmXRyq31qhSjd/eBX/o8c8VChHZK769oHAxGho+lRRiPXLF5Gd7LOGQJP25ju
         5kxhnddezmLw87WMnPq7uEDcmOG+i98ICnqfGwItgIuIDQsmFHzmcx9XY0waaM/66EIn
         gWU1Ai0ULbAvzWIF6aQkWbhfpHICoPfPLC+shv4emzQOJsdbMBdcdFYL1hzLpuukIvic
         oynQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013171; x=1797617971;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
        b=PQ2kJmlechxhDWh3WMK6OWwNdoi+LJnC7e9/k2uri89xLHkYkmkFs+8SwBdAS9JEFx
         GlPL7Ma7P4MTzWThaaVt4Sb5dZ9wL6N6H/n47QJ1bTE36G7oPRpSUzvv1LAZ3VYq57mW
         93rXig/SBO71+9+YhEXKtqldHp2ZoGRsJvaG+mdO1P/9Z6ygHD7iKU4GPMROwUOji/lY
         7nn6tgxhAzXweL7RY5wpoX11+OGNa/egBLfrVN4nN0/Zpl5aisSOnPN/978nF4qs2FD2
         nao0jCKAahp8YzCWSM4vxatX9SnO8M8nt2KCrYRRkUUmwwGpe7nf4A6goHbQ5Gpi/hjY
         9ijQ==
X-Gm-Message-State: APuU4Z/xVuEs8S75ukzr0ooyqAQnbDQbjgAjA/sNTTSdIMCSv903byL/
	YkHLsbY4/O1QAEaES4eX2d47FaZ6IBtiIdFs9V9hf+ivpXzFIhXk3xDC
X-Gm-Gg: AZFdTZcmUpobgjqLLhaTZ1oamP41bLyT5A92xq1bZpvWGs9EBenlQiE6YWKKB2U1KVp
	Mb30w8U4rm9pIFR4dSgb9UJt1Jltq1k/VrJrtpO/bnuvTypsQ5lBpIHjEC1J86ppVDk79Y0cz/u
	cZndGBmQyQ2pi47O2D0ZwzaZJZId1kjLcU9f5YLbGrN688J2x1u0eMnj/XI4v1+ytHvIrw+4C+r
	vs1HkO3eK1Qdj/84ObbxODkS4bUspVYL5HxSBIYmdmJFmi65NyBB6bSoIz8F2lfUCqlfS6/4B/Y
	fA6mnjeMH5DD22Z+PL3056ETst5nGlgC+7ManY5bBGOHFQ1uQT1LHiNp/EEcmfdeCnu7i29VX3v
	mLTeHfNAH6EgBu2ZOyjlb55X2qdG6EG1eE23oZK3+981x2Pd+YD5omCj6mqzlrXZZfEqfEev6HI
	dgTM6s+TkhIL5Yt90/4TrmdiOADMSsWnfG96DamJGnfAaxnw+U8NwrfvZ/S2V5i1TTWzviLblnV
	JRXxtRVuzQLTTOoy0GGX7A3Q+eTQ+0iH60pnQzFFAAsu9Fkwo3wIcJsNlq0LRjMiO5hpoPA9nvX
	zG8GHgBMjmW24cVkHCvZ3mdUNVfAo1MbZiuuGX8/EKn/F4OYP6wInaU8
X-Received: by 2002:a05:622a:1ba4:b0:55b:b0a2:248b with SMTP id d75a77b69052e-55e99117b66mr65559511cf.34.1797013171338;
        Fri, 11 Dec 2026 10:19:31 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5613sm26926386d6.30.2026.12.11.10.19.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:19:30 -0800 (PST)
Message-ID: <6e4c0e15-ebcf-4310-be18-22e23dd573c0@gmail.com>
Date: Fri, 11 Dec 2026 10:19:27 -0800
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105151.464985274@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
