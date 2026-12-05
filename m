Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489048;
	b=YPGCugYH3lR6N3Mu5EAJm7rXMAOJLMx5WS1EAywdgSUHkfSdM5+EWtTqG7UQPUrSqz8t
	 /mFFFU/lGlY5ynAFdncbGoforp5Ll3kXmYydlrd/DvuRbQklJXQ8qvAA30Tadb6HhufBB
	 cHrTZr4DbmUAc4NazTgtiyXNSdM1Sor+2/QwH+nIgM2qizXocFm627h35XAEQ78ZlzbFz
	 JUecYbE80HXIQiDUXVI4RCMARwvAGjle+R7kjbwuxjwttUtcXZrWC5hWSd4vFUhWvY+NI
	 fMrbFqtRT5myzVK4OAEp72D/wPMoaPs9FDXUF2fyTPgHZ3YUVVLpX3fJdsSw2CuV0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
	b=DecT06nC0XuE/cPvos0Yn63gWGPABTmX8+QnoXsdUwCNJnOFroZG9vfNXbeUtDjToSjO
	 4TdooxMX1B5l4pHqtDh8U0oIKvA09SxnJEKdI2kYYnVqMd7uzxYkFfc7ZFITTubwT4BgP
	 hCz2xW5EqM6vwmci+59daMcCSI819br8i9F68jdO5nv7tJ9Vjy8NMvFEuO8ysp4cjCMcO
	 fvfZZXK5ahl7ssN1k8cGEYDVP2wBeW7RWVb0E09WYJq1mHORzfZc5Zk8qLUM7p6rsK0Ap
	 oH5fImZiLYqpsPyrIzZJjrrtF6YCklVGUo2SBB8lpKbWVVB4DTPmXK+TKrH5mRfAbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=YVFjCpMk;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404FE606A32F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 16:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=YVFjCpMk
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57ed36fe509so1150762b6e.3
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 08:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796489046; x=1797093846; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
        b=YVFjCpMk51vbYJ0arH2j28z/oOIYqvjWEqUeBIC74Adj2tHICw3zQgsVLL0aICMjUn
         1ZoDZtMIS0zWT9JSDztc3fMZx0y4yHBh6UKmbhSIW9qgXdlSlIOPkr64i50Zwp7XUkYT
         8vi2WN/m7a7xmPgRYS+xFrwC+TMR24zj4MpDo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489046; x=1797093846;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
        b=Ti4z164LqeX7p4FNkWs5YNWJ8QsCfDQOMms3zih1+0kmeaxn7M6TUeA227KsIyZv6i
         8Q/wmUAbaayeDRmIfvEDmwXybEO0ocNJnLg/KrJvvEeNqK0e7YO2+Kke3I4ZBoZ+ZF+i
         fZIRfAgxj1RJ0yiZ80ktsvlcm58JUtPqnrSMLKXEP01VMhvTwKRhZtCLzWWTi5aqORag
         mgXgIbGqqLDpCXiax+SBjtFWIWPFmBSREOJdwLlTFglkJICp9zrY37ZT5X6NcMiFDbrj
         SK871C2rhNyqyngHLn1DJHLV3XFyNllVrCUcAHpgdkcSUnMh+/D0rUXX+3xtaAL+FM2G
         NYpA==
X-Gm-Message-State: APuU4Z9gM64im2ehP5aKBJ8paCFaUYJRh95UWBCjwP+DhikHDBz0RBaQ
	tQbhphVKv+CCuZ6cw3ABtVXGvGs2lX7SuX0ujsWrm4FYtQif9yVHBFrLE4iS0K0RjMc=
X-Gm-Gg: AZFdTZeAPytTmmFk46zLNj1I2cFugnoG7wvNak9IOZAgJWwRspqZwxpErNxasU/RlBJ
	5NQ2vPLAEzjm8UPRC4jMi3W2rqLP6CfSUfHb3UQQuAA48Uutj28RZ1D6MK1Csk1jGscYJlx+NQ9
	YC7t0kQmvXced2GKVIHRsHZ9B0z2A9zr9dhD+fNeyMcUdoLG+ivCo93d9xMLGIx4eN/3G/2u9s8
	vy9YGKwdO+XYZqw4L8MaJfZgpvGzBWMq9CM/qOsV4u3iqpt3zlgXUuVTUA2E1yAToHQ8V3BosWA
	vjGE9VmZ1n01T4YWpCgfeSygidoPvKdzHoRgx6JYQDucvNYU65uXlb6RGMyRK+43PPBt8IMk3Ve
	CXfxswIOOKf+lLSvqoKEo2x7AChxMTUHfSUDLT8XNMiuEScSMrSTUSFBKp/yYFLA0ijY5v9bXPk
	+VoaUX1m7uJbmDNUZmkkHonHebeQTCv4zCFiV6WEMhRC8FfC67EQC2VgXDy//s20lmD061Jiphg
	lERzOw4rdAUKBRMpCoxQy0JTajGFsLkOL0rXnzhTvyIOPaW/pJqhM4+7HJkex7EtwOSThJvKe1E
	8Rr+zI3/SzxHha7ocYPJt+M9JMC3wM1QglSxtlE=
X-Received: by 2002:a05:6808:4f67:b0:525:184c:7952 with SMTP id 5614622812f47-57f20791140mr5254283b6e.16.1796489046093;
        Sat, 05 Dec 2026 08:44:06 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f758f48sm3855549b6e.17.2026.12.05.08.44.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:44:05 -0800 (PST)
Message-ID: <19478e98-caac-4ad3-80a7-f625967224b8@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:44:01 -0700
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:50, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.164-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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
