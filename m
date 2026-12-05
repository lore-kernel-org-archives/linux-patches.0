Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488881;
	b=llysITirpIUkBZPSpBzK8yLtoSs6eclPv5ppo30rpkWEe5D/KXCZb3xwjsgrRD1GJZ9V
	 eQoJjTg0PUmOx+gnfOpmHLNXektSMNEqYyFQUhx8BNzJhyvvVdd/ICf9KA7wiUGzEUGo+
	 y5Ojdq0qAJQWt36ZzMCwG7tWIkaPsvQ91UayKGa5/KtyuNsyK0EFlNrM1MDXdlAuPZcOL
	 AZEcoS+3oTTP9XSBRcdJfgbNFEoGQKeYhLmfrRjIiEmlVHBDjOE4DVb7Q1flYQ/60hw1z
	 RYYcOVEH+/1msncKjb36juuuhdnHMLIiLRJPPNB8yHAIgg4I+cw79hcJeSlsf0E5m+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
	b=POA9MnvtwsHi6SrML5vaqaY7ioeoEdiDANtawSAz4ZUUvMo0Ffp70VW8rijSapiXbEQu
	 vaomgqZDEbOpzew4nseDFd4RlMfxPhQBhnVTnxOn9TGZjqre8g8dgYH7cBt+MDolPUQSm
	 JiRRRx/wTnAC3TiYdb1SHtzstNX3S42ZP+8QJffMn7xKH+gI7tcOnZLI7RJECaMv7gDjF
	 Xsmz42xEhvKhg4pAzY1CeuYxfHgXktYODnaOKWdPj11YFoCRzY1AEJkwI5FBLfwfyzTkt
	 CQbQTFC74PqcSmkm3NY9OXvj0UK2LgSAk3kCl6IAHyl/+rCjWhGCZXODORVxtiVbwyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=LhzOHejk;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0D5606A31F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D0D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=LhzOHejk
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48ed188ee81so1027588fac.1
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 08:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488879; x=1797093679; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=LhzOHejkq24KUZXV4f3QrzhxC/dMaWedhu3LgiVJDnFbKemjGledgXfA3maETCXSh5
         qlXD2kak99914na65cCFFnb0X3N33lxRuF4DFJbXCWeYtHeY0Vky1qKfqUsgWMpt6bFF
         ZrNXgeo8OY6GfB++B4l4C7uoVLFqd8f0/ieT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488879; x=1797093679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=lu/fVPQ9/LpEcOopMoRxcfE+QbcT9s7li9hkccpVDP+zvKOMDY8UFhdA5zAYxvF0O0
         ddby+B9WofPLDhs0EhMxOwUT6g0BL2HsBdm1SEHv2N+8wacQb9kHZBLQHBDLqAHmpt/3
         DSv5bEya5BZhy8Ec9iL3Ci9F0ieZ9hotAgTxN9lWH/bT2lI8barj1HsXExoIGR8CT7uG
         Jxvans0+5uxCUQaGr9x3nmP1jUQH0IMBFRfYLVDV9CYYhbSsF/6DaX5jrxIp9JXJfzDC
         EN4YLNfcYh0XhKTk3c0WjbQWe5NzSzeDCvj4KMCtUVkmPVGDugXPLFdLg+hbICEMidWs
         3i/Q==
X-Gm-Message-State: AB4q+uFoki+zPUjsjhDH0eKBGciU6XRJk6totER5FNudjaJ7X26aDmAW
	C25OIe6gdQr1qXku28atXV9PfiHdepBeFkdLMDS6ZTZUUHE5QvAWOjaZ0tQjcx2MBiA=
X-Gm-Gg: AZFdTZcTJTl8xOk9BHfAMsPxFJd3rN3XQp78nKe0RWSDMluH6mNPGcu/AVJXvzQw1d6
	2XTb3H0tmZLnE8CZ9wiGWZQKZOEzm7Icstmx9Qml1n6tMRV1+diTrsDPiS38url3NT5oPOZ4ziU
	7I+ApZec0Js3rU4ydKGl9tKx9LXPUcilQfQXPOWYVTLKAokeUCp9JQ585HsYPUBAEim/a/txHOD
	WLqb0BKDDUNlN2PTjhcqFvQPcgHQ/jAx6LPCYZ0j8qXAhsvTK7CYNGERlaWisihZDgR2qVgZd4O
	blgtN0IuF1nXv0jLn29KMXaIqaVbywhOhUXnqyVCYPM8majLtvQ+BfPXzghjio+JvQ4hbsMZJHv
	XgqPT88E0JNnniwhaDpNxcay+YFqQ0GmhlieP05Fb+6A8fOjWD5kdPjx9npszA9XsZVD2aynCqa
	1qXzKfrQ8xRmhBhY4Efk0f1rMM5cyEwJQFxfZXRWmHoqKvo0Bp5eGSDiCx0bov/m8Rnt/hj7e0c
	id5OVgM8Gbhg6Q2lpqCShw/yBLN8LDLt7haKwJU4e6hSy92yjlvkkLX1+SB5zzNjWIzP7Gnox7r
	erKeDQMeY70AzFjU23nxlghrdjJl4JfpnesC
X-Received: by 2002:a05:6870:9d9c:b0:49d:c3f6:4191 with SMTP id 586e51a60fabf-4e3d4e67107mr4753285fac.18.1796488879037;
        Sat, 05 Dec 2026 08:41:19 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f07esm3464786fac.3.2026.12.05.08.41.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:41:18 -0800 (PST)
Message-ID: <a0608c52-f256-4be6-933f-c09aaadad241@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:41:15 -0700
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 03:00, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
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
