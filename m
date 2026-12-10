Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943076;
	b=PNpVPUN2eqfzHQrQiiHGeA7xd5RTUSHozsD6drk+C2ak86dNYcNoMFCKTP1vY1/lLAKq
	 KekBF75FgB8eQiI8RIDadzlKhJTkbmDdGMslYi/94WF+9JBzNQj4rLneGyCNy5bZ+2rkJ
	 I5gioz+0v5bgi1m2grVw2aqEM9cT86QGZ6jFHrz0ygSkM0KQcBV7uiEbkv7H6i/D2awFv
	 HforNq/TVLkuIIZO1C7tFW6GYgS2b2CUHswaijL2rJsSkAiMYPtr9mLl7sU52xXpSR1LR
	 JoV1WxjFPxzG6/GlFq8MP1sj7s22DRZ6yicxeN5O1CgZnzV69EWgDtzmd/td9S2/gtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
	b=TR+UxpMKHDIUOecY950ShGxF2CcQY4tcAmuRjSWjZY3r8KBL4zeYF43+uIg/E2KRjhX+
	 6L6nGZ65xX0aOpHKC9zOZQv6ypUywiSRCuqCOB5m1Yr/rn+MbxJ6UmzCU7vp3olTDGLDQ
	 JPvgknpgkMGJgqMM446ROAL5GaVBKVbtR0tocH0oPSvHqa5D3uHMY7Wmw9TXr905+AkOt
	 zA9iX5pBlbXUzTQ9S45oCVGD74ElCjid61utfL7ictHQl6nTF7So7lJ/RC2dhpHxpcitb
	 L2n1p28/IsK1IqhafTgDHg7wqQJK8EopB8gKzp+CdNxGdaQRNL4tdYqcPInWOp0PH+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=L9yJIO40;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA4B606A31A
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 22:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=L9yJIO40
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48e94879f02so76779fac.0
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943074; x=1797547874; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
        b=L9yJIO40DkTe9VoyjlTEoAYto97df7z9cpCK/HHYJJ3pkcQ7FhY6uEfSvkzxq8PtAh
         0Ri14DPaJI7RjGACvFBRmb4AHBd0jP7OsqoZ1RGq0s81SFms2Vg0VQwnyCQzdKKTjudQ
         miXBgSFXA+FCvPLLDdvEIpHEQKIYhr+v0YQ5s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943074; x=1797547874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
        b=xCIyEZVPnw2+fSutCDlkAbeTXYCtKTwuR/BYJF6qjYrt69QQQr9eISUgy7dUgue9JW
         9IWPaVhDXKvLKRaoE4ShzhraaoYcQ7M3CIKmE4bdqDMJy0UlagYHFNSob6OhqSedPTT3
         T778oOP9GlCr2b5UI3tmv7onHcGo5krIDLl4aNwMDYutRrWi1xwY/MuJe1WIJtnJ+ivG
         6mJJWxBKM0nxmTpSxWnv7gNPGIxYatHo/Vo2n7BhKMf2FPUS8Ou0IRY6hMrHg5sHtBcM
         RRhPrRybjqDQRQn9Ucp718FIPBMqZCG4wDbBHiWzUQSSyeKl4JSdvZsbE8Xc/eGezOOf
         3RRg==
X-Gm-Message-State: APuU4Z9VQYT7Z8M7FDHreJWyHAh4HW77UCF1i1tQ1sbh+DjrodeaiC2V
	dF4pZcTIZzh6kzh2ZTy1nq7Y+648YzbhUfNAGhVCVKJLDWZFx10KK496oYJhaPwCnBU=
X-Gm-Gg: AZFdTZetkm2Lz0la7fQcGPLKzNqfJs73VcjkgD7JLkW4JsPkeBism2FtzJbXdZb/Ie4
	9n7f0oyLNlgZ44+O0coxROlC6KAlWISGGXyHEH7J0JJQq9CwgajOlv2/xtKWusEfJG5sATvuGLZ
	FjzAk9PPK0u+c/HBER5v5EV+s8HiIHduuCWDAceihH7h7gx68mGSMe0fbnI/Q7GXrKGM1S/EbA4
	w+1QhRgyibLQnNAGPTe01u5ACWHdttdV6MY3Y/v32ohz+uLe6I/xeOIzwf/WVIBTmDpeFpHN8SJ
	b1v24gx9mqCLSeQ+o2V3L9TFQ7dqGcjTnWY/UrRiyRnQ+8Chh/YurmJYVKZdJUMgLcCiej+YI7f
	bZmjxOxwK92MzmRLi1rm9YCDFdPBb8ZbkSRAeFYWE7xIV+wY08pY8+6Q45rBp9sWKuEfXkUSaWZ
	En8vBZpfFbmgcmIAtLeUUKWLFnbC/cisnn8uCdoJW5UuEFybwPaziuoKXd10cf3k04WKXAWtV1c
	2tAnz59stQ6YWNsjIlAxY+HzdxVDl1Km6fuPfdrJY/s1Ml5CgGkBSB983Ixcxo1f8L3dl+4CUEO
	hmvNTanprtQuGUq/FseyG19Sdi0jbWkYRrrOswEKYb18hn/74xS/XbpxBepe
X-Received: by 2002:a05:6808:1a28:b0:571:b166:3d76 with SMTP id 5614622812f47-57fc62cfda9mr907501b6e.29.1796943074005;
        Thu, 10 Dec 2026 14:51:14 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc9415b0csm237214b6e.3.2026.12.10.14.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:51:13 -0800 (PST)
Message-ID: <e1f8c425-1e32-4b7b-8750-8ca92c909507@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:51:05 -0700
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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
