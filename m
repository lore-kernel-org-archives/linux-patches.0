Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888447;
	b=a2yFRPhb2jucSr7bPRsmLxASkBDD6wugp21KqlRc9/z9woeZO8PTigQdUJk1pQTZc0NP
	 YgT47blSQA8mYEDRxjCzLzz96vdwKcKH8G0NHY9c6Efprc15uA2u+qtd0v+z8SmfB6nVu
	 rvYoLRksJW+WWqTTaavaIZ1v2WcFJIIk5AaV2bw/Dmn2UwmcFWHOXe90+71/dPqJWg/zE
	 6XZrEngzHX9MXgiNGmi8EP2loQ82jV7k1PwDN+hjFddsOZwFlRdptTch99l6vXibmm+Lx
	 xkS/eIGBuf6qMI8tiDsUmnHk3BPjblkZg5qOtsfcrlwoeE6q36bmRutGJ1xtMfSTgkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
	b=Ii34sjkyb41BQA+fKfzsCx6YI44RN0BDKBcko4Qpcnm3HQwN/Ed+7yU76f09yCfj2ZO2
	 DYIOVspv94YtKRRuzrghTuv/1yOMx3aDb4+6VawVIQ/JAuzvH/5HeVDk5DnXQWdWQXaRb
	 UfQb0WunTNgc2QaKcC8Gs2P+e13oP9CC/oyHki8NS1IXaFtwSISZDYbCPVgwVwnbmUqI0
	 5eVlw1q2fiP70ly0e70Bv4FNdQ7b0elbY1MrosWE+H6pHSaTtRPrWkWfjIg2L1E1s0FG7
	 +iAxdIjW+bXbAz1+HavYAoLrrCtXK2iEuePmQe+XOjGAUnU2EasEHuMc30gtpL2B15Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b="Mhg4K/d7";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBEA606A31A
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 21:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Mhg4K/d7
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86658ca4d68so112496a34.3
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 13:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888445; x=1798493245; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=Mhg4K/d78abEzcgh/zv3A+FBIDKl0pEjtQ14DGP0xNoxDiITwbdo+5D9Lg7AHioYWt
         1R3w419S0xIGtbmWz5G2brZPmxSSEn3FJZTYH0ilAlA5YiOxuF6JlnuYPwlH4LOH447F
         FLMKjpRpdOc+VNMhcH+1ZNEDMOEmghIUAYPhg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888445; x=1798493245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=OPJAo4rRaMlE88oOaGoOcdKnjqDrK+yfn1sMcRbqPQBuJzFYqXGZJUKEnKA7s7cfYZ
         r0UyEj4iwVfmRfsVCTlVugwMaxs8sW5J6G7nE6/waRyA0TNtg4ishX1870n2S30hExQk
         qZa7n91vUHi2bEER7aWYXz7sVsDVT9eCBtmWdDP4Iq920WZm+vvUbz3IiO2684p9+SdN
         9jE05vwLCMNPR8LMQPW7+G4gfjuxs7YopdHh27aGJb8UmG8+XyNKLnCyG7iuYuf5Kzr5
         j3X8qXWI/Jd31mDeTxqByNuXHEwWN4OicaDayn1I1JSXFnRv5gr1bAVremym0zmwPUNP
         gwHg==
X-Gm-Message-State: AB4q+uE58Oy9Q1RxdTtEGvQAUtfcJ30Xx05S+wrUWPGgeSfN3XEoAC0j
	rQv28OmPk63NFVycg0jCbSdzywwPParC7NUX3D9xloPYp4Hygpp3hX5l3ku/+a5W6WU=
X-Gm-Gg: AZFdTZfb/Z2ZjhOwCEcdO3hEt1L+RDYFtf/CAenMr50CnuVMfgGml1DZ+SpwH0LUV7G
	q9RQPfdcnxVK502g4jmsOWB5pMNMapI8caZQmO3LWSX0Aal6DcJR8fUO4mOM+MP7vnyTOSqeT9n
	wFF4NPlsh/FYVCHmfk/dRuwLU4P40PP/l2hd8fnbnxNF0uXkmi9Wbq5FM4P/OXMRt5b8f2YPeJv
	4PQYBYTpkJ2rhgHrgiBvaBc2ubDlFNDZ7CX0RjN0CIv7Woyax7y0MPMYs+YKtdJlVxfGb8Z2ihz
	Crgv4WiC4mzL0+tqYMXznbuSRpeWsbWfrEvM8HvxXQV4iEcyc2Mm4be18hucuwdetBzUSqNNpO/
	An7lPCOvqgJDBb25QCa0OBmMM1qTzKJFluil8aBX31r8uEBahrNykoMWPYrl5jbaw74AQabXr1A
	gkRTERQCmTu4o9adg+oS4AvYik44GQ8TB9LUk2gD2FvCkmXaBSzg7cunW66ZmcEecXCnKs7NXqB
	H0f1tOPNUt6WvLjWf4kiHBADN8YQ8wwIFhakFa9o61dhnvuNhoYIkwWn5woMKDDsUk6AK+phWOX
	v4aJPwF6QZNbPeSytScPCX1X6dcQGkoD732NM/8tTFxgAVudFcQ65QlMgqMwHw==
X-Received: by 2002:a05:6830:a253:20b0:866:58b0:e6bb with SMTP id 46e09a7af769-86658b0e96cmr4403702a34.27.1797888445566;
        Mon, 21 Dec 2026 13:27:25 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866569193f6sm7759930a34.8.2026.12.21.13.27.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:27:25 -0800 (PST)
Message-ID: <9351be14-97bc-461a-8dfe-2c435167477c@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:27:21 -0700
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
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 08:49, Greg Kroah-Hartman wrote:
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
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
