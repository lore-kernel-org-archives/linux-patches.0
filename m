Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943241;
	b=zuUHspQ+R7Jx/xHThboNulkXGvy3pAG0uIqpnQcW+1Z/TYFDT41FixtDuKI0RQl7dEyS
	 7Gh2Rtyg91SodEyrjJF6o98bRdkYA2A5jHupNlAK7afsdnA2+MKuR35W77wK9rJNcH+0m
	 TanvKB0DZCRnvHwyC9tzC6X49OT2F732LbvBpOPYeQJx1Y7jO+ZRJQTPj7DDOscVJxiVG
	 g+NKBFlDM0GE82l1acJ0SOuJ/GebUZDAjOJ5AhhRZ8K9revqVhwgAL/VWWtH61/QiX5X6
	 E+4syCsjW0W9mRHJo384nkk1E5RrS6mhyEiuxgdxtM7EqiIiSoO1VWf1S0P41S0nrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
	b=Zm/rf2AbmyfXK86d9lwHo9uzIrHqJUrCCqeocV5fu8bFLLEC3esMo9GpCVy8WRJqACon
	 Kl3YxNvFDOFtKiiLjgTRsAlDFn5SU1rhLqSCytTqBaU+llLwH/R4F3kIHu3GYfs/UORgs
	 hHLdtKjIN3mBI23w1UcDwSeBVFNQOIh4izOmJEmUifEAIu9XV9duFE20+TR1CzMMXvr0m
	 qUsWYoqdEYszHLdl0pd2F+VNDaAEdWHJFM3EGmg/b5hT6w35g8IIMoY6pHIxB55u//jtZ
	 oJbFxlRzAgzB8zuIp1I0S/VMP9iikoEvaO/mWkUz1E6SfjLEBmlX3cjsYEdlnDwRbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=LOly3GPS;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B2A606A31D
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 22:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=LOly3GPS
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4f5baa543baso142212fac.0
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943239; x=1797548039; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
        b=LOly3GPSBJgnNwyJgmXXV3y0yMByXixxFkcDHh+P084PRspibvoKvIkSi428tQPAJz
         gDKMpL2RmycAngvEykhmWolqK6N+0uCenwUH2geRLLP3PY3BvLoGgleHKlShtz2IWUXQ
         7+6/Yiur8BnQ1hRdMcEJZETDQTalZ2eKrWTSY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943239; x=1797548039;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
        b=JQz8Fu/pOaCNDO4F6M5HklSef/e+LXkrfwyk9IS9TbxIIjK+FE5sF71Q4GX9mtreER
         IeFaSF7z2XeEZtGnfItUTpGwVK5blfsDsgcUrec32O03Vai4erckkNRDVvmhSelN3wyp
         gNQQ609ryagiUOzgYGMLp7CDM4dSgtjMaO0DnPiDX+NEubXVL52k/AbRl3yxWVLlK4D2
         tkMfPkAW9OY0B2WO9F1xHQjiRNVzS7/0Q+0xptArQHXP8LUEeGqRfOqWlajqS6sKxNLc
         uTmUkZLoCAey65nJmGxcchRFRX/ltKa5wNJigJ86k3juSKObOWfzpyYr+LYCmItWPTvh
         GG1g==
X-Gm-Message-State: AB4q+uG2EcnI7y4vHKX9yNgBILWlzPbZ65s6psRzsrIj09oaIJz0yJVQ
	g9GinbggQp+w97Sl9q6mrLQKqoEj3zNHjAEtFw5RaZIYEZYkAlUJB1if1xQVP7yi7bA=
X-Gm-Gg: AZFdTZfKMVs7FZBJzSPGaDDZds4DEgTnwHNOn3fwxlJNLtcZa4YS8+wq2Wu3DYopaUZ
	pSTIMF9CKuF/QyFzHArgWkC/t+X2mttyWjkuhIaISlmPolfvVQI8GABsd/hs8Z2Iq6WDejyJUEG
	gDwjdw2zrupWF0UfL7iOtGkM2EYbDGeBsYnhEWrMWxV4GdfY24Gc4Hycg6uD67dwIMF5UUlg7UN
	cRuluBbY1VQhSCogbKBjnwSEjmH88zCLTOSka0J35E2HLl5XQkhUMKCDM5Q3LW72imyfhoS4pF3
	48mcy9WKIryxIYwx3d+sDF9z0AfWwyL0qoyHp0xtvZ30NcfT7bv6AVDpeOQLY8xcK727QMBcivX
	fxztWTqes2mrMYpepXGOiwW3hDpRPBi4gzZSWIM9VekqlZ97DHqfKPMVwGMbwqeKjZBjL4TMoV0
	cBLsFNE19LOBAFYIF9bpZsS1yTMrh9ud1pL/cQv8fq0KcWoszGpfJgnqmvNeHDuQWkAxwT3XrZN
	MtQYlv4DCPm6mKib0w4MbOW82bHrPzKuLvAcZ5S4lBMiSAbC3o7RJ3ZhNjJJ7NpmzMf+gHEhKrj
	0xB1fG2zgMz+J2WffK11MieZ9ywG0Q12FvXJUpU=
X-Received: by 2002:a05:6870:ac26:b0:4ae:6f8d:6260 with SMTP id 586e51a60fabf-4fac1ed7671mr624785fac.21.1796943239295;
        Thu, 10 Dec 2026 14:53:59 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadf53dbcbsm376623fac.16.2026.12.10.14.53.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:53:58 -0800 (PST)
Message-ID: <918f5308-0517-449f-aa20-4e8bacfa5760@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:53:55 -0700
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
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:23 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah

