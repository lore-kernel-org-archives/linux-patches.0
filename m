Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463254;
	b=0Hmd32vJ/v38k0znGZEUVR1XjsL5XbaASYlFiUsnHNZ+ECwhogWAUCnSIS0KEnNsW6/i
	 XhBa3okd+WViRkPp8/VLZZ9srqqgw2DL6GhapI0oXL6dcwOPoaS67CSrakTSjxbdWNxmw
	 OM7UyQz1gYW2MF6U9UVhmgr+zyWSXnR4Tz+YSap78LYOsXScRh42yHIPXh7/6PbCDxJiO
	 7r7hJA4yOKXnBe9/eDP/6vaascS/nldb5t2Gi3jaEs2BCbpmx+np13pzK0OtjDPb3dYvi
	 2JfxISEmfrhA9aTUti6GyBUVGLykPA8IUm52TP5xhlhrxt9CiajTd+ijOf+2SLolkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
	b=qlBZBFnXy98n4wIDMeCM78Jjba9Iwwq/QDCWoBDNHq9D1MkBEahivrMiR+MdzrbyM0Zv
	 z8PbFUhvUoiCCtOSCamQaegf7OQuqATR6t5qfBMFelb//yMxgvZMhMm6yiwX8SIzkwPbT
	 CGxD/mnrIupDc1/LcxjK3J3Ng/MkcBwcYeyHJL3oCx84euPFBoVvddyEgP0Fd7SwJip2J
	 Osxs/18AZu3/9dg5cegC9bQN+8N1tK2Tz1y2cboghFGDAqY6ZbmU5Bqn2s8PxzO+hA4hc
	 CNOFyU4dRP7JmpGD1G+Xtx0MTTL1XigksGjBe2rq9koCZsSaHCY98aYI1RyR+S78avw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=PyPpvYA9;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FF0606A320
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 23:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FF0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=PyPpvYA9
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so127290eaf.2
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 15:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463252; x=1798068052; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
        b=PyPpvYA90J9dsQwhe1B8Au6QobKTm4q2LUrYVX1mcEgoTqWRYp/hVK4IxZVxCkqj3N
         A+f8E2Px+yFVq8Ld0TaV9qCimqDCDZNOREJDYnqewn5QZsi/r8Vq6rhJVvrNFJMasNP2
         lbC+5McgBGPk1EWJmvZ4TnPR84TOgUL1fzfOM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463252; x=1798068052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
        b=x+gtk5X4eVH/2LZvlnlXcRLLUtuTiPawqqRYJFn2KOiHi84MbP4faLm2PMX3V4zSTY
         J4kHPcBIiwgt6J7hJhOSYv0tACCEG2VdX3cpFTVhVcY962wZlJupoEko5BqlPpC/WEIq
         4B6JN31wrqNO9f6EcwXRcdGP6TZAGY3ViiiQEtbJYDchSsUIr/1wgDP7uzq182Hxog0z
         Hjkt71VAQrMr5+u4EEGiULq9/bgrT9LZDC91MSnFgBujOVYboHSjLccyyWcjQjwiKlv9
         E+hr1RAG7ZfBKxTiWs/DanpjxEJlbmbd+oOpJkD+MaIawUl+pRKBNa/fbvq8crNomLjM
         Sz1g==
X-Gm-Message-State: AB4q+uG0UOSRANIOSt+3i95KDVUGVcFh4bqvuH76lx8PFpXc0L0cPdV6
	D/idU3b10CmS3AWv+JSOzgoF06K0fr+z1tRb1oTEDSfNatJf+O+wCO3Qcifvq2gHGVc=
X-Gm-Gg: AZFdTZfOiCr89Mj4DZNr9FoImm0sjYk27RRi22ZgbmdE12lwSOMVrnZktpf6oxlnKD8
	CT65GsjhHU3mTyKWl41g/7sUfiTBe84HrxznPJDjgdlq9JMpG9OVfrSPN7a6vBo3dA86FUdI/Fi
	Xmut0RpXyaZz9S2Tjiw8EkucpHw2xSoLSOjCqB7f4ocbkJTUhOqbBjv8PCdrAQKbFUAvQlRoVA5
	Y5A6AT+pK2YV5XeCJurdccw1veYGXU4rhkprD8sXMlusMjucWDYcLQPKZaDQVq7br1zmcpbZin8
	HydgasFPuPe6DeHGwi1/WzxToDJha73GF0l9lWB+751qgCv9pwcYs7nTZuPp2HLCxmCyVXJFY4h
	aN6eUCRpW6H0HYy4+JV+xPbkm4zVgBW4pQdWFk1Z/h+CHXHFLuc3N1r/WqWyGFI9N4tmYKN2dDQ
	ERzOzrb2MOTjTiBafh1/OH75MA/NLGmCrsiRBuhKXeJUq1NXbL2RcSxwTBg1fpoSnswQPDcbhr9
	ciMZQ0CPVTW5JHpFE27bq3ymCaVEf4U1ifvFHkvfHUFzU4SilwmNfEitCxM6Ss4mMG/4FsLyc7u
	40FobTzbQ3viD6gZYFvzsnMtKhO5F63t/67Lv3PdO6+8sS/4n+X0p93RA5Qs
X-Received: by 2002:a05:6820:612:b0:71a:ee95:bfcb with SMTP id 006d021491bc7-725da69d69cmr68585eaf.69.1797463251858;
        Wed, 16 Dec 2026 15:20:51 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865962017b2sm7182534a34.25.2026.12.16.15.20.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:20:50 -0800 (PST)
Message-ID: <915b2f91-65d2-4164-aba8-b9d52435f8bf@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:20:48 -0700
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:44, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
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

