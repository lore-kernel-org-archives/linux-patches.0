Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943429;
	b=iQSOigXqKJ4481yxtWDK4PUsCKikiRv1IAh+OE55QdEinaFnrn93iDuUrder4rLVo+oR
	 TCvTS0iwQwSGAfs8bQsZQgmfUpXpO8CnV+HVKmbLNTNPrIztZQ/2k8VFJqYfScYx9Wzqm
	 omrHsStgEACc7cJslr3R0/lPzlQnniLlpauqa4PUeu7jd5TeZOUoytMkiQKUy1ZfNrKpk
	 o/+550sVGu+6QMTt+NhNmJZfEniQSV5alqi70QV4ZyizNkF8hzt6mYiVNTU09XReukCmC
	 8u379p6TYbstuzqWoOPPN5bElKnukm9OIkU7wJELfOLQ7PMEV/oPDeudcA5AlhJUEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
	b=QGrwQxq38VYeIcUGDTQioKlMU+v+a5O99kCZi0oRTH2/Xm2BoGBG1TDMSVyMgrjg2hRK
	 8j9xcxn4NKKhko7P5TdikBTPrWLP4Sxq1ByCyPL9KhCX5rOhgppkvKe+8RhI8VwVrABRW
	 9eVGe6JLaVR635RLR7C0U7440bpjoqmd/3anECEAH7Foa1FD4hlGUzycdWnKOlKBiLZmS
	 o8ZUEgHvSVGhTcneL/6Gpnkv3R4GLRQ6X5Rhd9XdhaiWcrODGCLnxJx2N1Mj06ZIbXt/N
	 NlS3KxtI9MvpkYGZ3bKSIa5/n9NoyXGyNz2aylteqJRJFE4WSL68Y6VUCRPE+f/WTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=UB0+hFbg;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17635606A327
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 22:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17635606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=UB0+hFbg
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4cde21f3efcso117154fac.3
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943427; x=1797548227; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
        b=UB0+hFbgfGmAs0eg6Yi1BJHVlc+kE0F5o3pTcpKaSTZSkq5OMVKvKnSt9EU8eqzuus
         497ygVYDONWVhh0Lsb4LLOPIfMubRrTBXqEk3RxBhJudnPiIK1vCJ39tZb67sbzOUJqo
         /M2CZzvR6tQ/OecnsOXpQCg1LGMXMgsC6J+R4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943427; x=1797548227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
        b=gRBUZBOl1bJIKltBQDTS4TZIrNBWe/obf6UrVxBwkUDqvjaBSFss5nvJTj3qVi187/
         oTeBmr4gGyr/49m8E/o6+2859EPCm/JBeBjqRjMwX+ET/UWXtbUZFp6k04xHqxYzG5Zs
         oAAlorIZafnmEGrQ6GxVDoVE2Zs/AcAoY9Ca2lCrGTdEvvheKJlhA3dEMI/LK1j2LQ5v
         w09a624QqieZGQ4mTEV1FqeTgdwfuFI9C+OSrcz3K6cqw0DqyLN8dyxl8b0WhfKHStcd
         Zffi9BycQX/NsiOWZVsN83KmNvmgguq3CRenwZj5PMp4mzaZ/KvYiA532Orwr/OkzCgs
         OepQ==
X-Gm-Message-State: APuU4Z8N+GPunF/khXwvieogS253zzUUuq9ERWYW2oZ1vnkzZa107yun
	KmMtrtPPot02qfw/b1t3T1Evkg0zFBMc9stoTUmT6qrZMhKOYVYNUXJ0xhUnw9oZRI4=
X-Gm-Gg: AZFdTZfa2nNNTijIm5nRd+Vd6q2CAiqjapA3+yB662ACmnZRtvDStA5g+CjeuOm1+6J
	Xzv95FYGMMC4b/nzk0umcC7zeanJ+SuMywi8idcMu3oZkxtF2PCNFcYLsi0zkuYjsTfpmavUP/K
	kcmXud7sA29lvONW8KNuS8M9NDue25AxxTtBItfoD8gv3fjQnVVrPOYqcmXDspO5bGGO6iHP+Ik
	VnVR0Ty7EquoxtYcK1NOAKJ9OXNpkbkeKAkNK5sEJCjsfxhjXUKMSyM+pPIgUvLxSGvFRfhhuO/
	YGTgz36JQEdLeMbkF+g6pLezdNPX7y/9t+00P7iMycspCXjrI0mdQE03Pl8xsUatSl8WJg0sRYX
	KrkwFTRjjjgfC7VZ0+PVxXfdfZgM4BVZDX/dpZqVs0jdX+rpDIdky8MG5J+H0yrpL3nQN/T5t6h
	ixk0uhTbjRKtSvoICsWsNcoezIJA6UOze5gG+55MZ9ucGKgwSKK7OOEnX/zz7GwYqVXJ98dTylL
	MpX5T5Ptque7Wh0fTccby/0WqfNplFoDpt4+PKDjGkAoRs2w/LTg9FC8Ie+MJvC2yK58ynXwdks
	NVWhCMBWvuLs6QAZ4j/siFUgtv07RQaP/nLM4g==
X-Received: by 2002:a05:6808:5398:b0:571:3ee4:9a63 with SMTP id 5614622812f47-57fc637f406mr961745b6e.52.1796943427060;
        Thu, 10 Dec 2026 14:57:07 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc91bcdd5sm257006b6e.2.2026.12.10.14.57.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:57:06 -0800 (PST)
Message-ID: <da024aed-fdb0-4d2b-9d39-21803854a832@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:57:05 -0700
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
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:25 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah



