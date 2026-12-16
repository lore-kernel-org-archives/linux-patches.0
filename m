Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463211;
	b=DzvPau8tSnbyPmfk/rt8k3FHiALvtRXeSU1Ckw1oeDYLNNzWkGVqvRmreGPojchA+Bdp
	 1ZlJlysYnnjpnEb3sFg8wHNfYTGASMIMLaIkajzFj0Zz+fh429YieEGbd+ARfz61NsOUh
	 bngUmfAEXQ62E2HcaasSTPVE6Dxgc6WExmT0RTtYeTT0SlgCkmzkfqAzEm+rYjFfQIGki
	 KeDpaEwyyN0m3QqTEtfSJ6wKadNR5pLfy3yXMRr1JpOoRiXEan6cDd0TfVEJkZXiNpT+D
	 tUCu5oT7/FH8jLmDZPAy6UC7ptNTsIXQBu46ZaVueOB0UqO4XHSoTPui6UqDuosLULg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
	b=VpNVTJ2PwGVynrCCoIydVuyfEWHLA3nQ26/x2GBrCKkyLcsU0glbw83pfeLaors7Tyod
	 HPZNUpNMRhXMh2HoAdliNehMiDfMu0MCu3qx1licQ2wnERW4+Hbh03NCRXVQbZsQwJAPS
	 gm9C1G6ltnpOtX6voo7j3A/slcwD+j4Pbfcu1EwVkRl5KLSbtriXjlvnQvGoZ/mLjNjXL
	 hPoDBWOzQcvXzChNQCWhXCuhzWq7w+B1YbsHEdWqVyF/hBHpInsVHM/QilQ+JUWGf2z/e
	 VXmpDbwqCY0DAx0N213/88cNW2cqEtJDsoj6Rwro/I1uVGNoKWTkeoZ3WvbWNrAJmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=RtigCQcn;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B47606A327
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 23:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B47606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=RtigCQcn
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86611ce2fabso55855a34.0
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 15:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463210; x=1798068010; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
        b=RtigCQcnkzxm3Hl+FR91frInQYHlOPN0HKb3AdSUpZuAFyCvax9wdFwKrn911kWCPi
         rJPQXgtl1GzEvVpKfypQxVedwdNKb0xzWNmwiMlj9vnDcm7Qoj1NYp3SpNraQgPi9tt/
         TkheaiXGBwzaBR6KXV3H5CCOVLoZbpFqPIM24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463210; x=1798068010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
        b=I6v1RbD1l5umqMecA9w7xf546v5EWf7gqrAv8kiksXWrktpXtiNh5cPxasD6zk73/2
         VyZzEHAl0HP1ZGXKxnfypfVOnlPb+QkyweXOgr0MpRNzJIYjZrKyBX78wNnDFMXpfiQH
         OFLvlfGezO3kVqyMDdR25z1hSBbM1f4BE6W/BUxSvTP0Yqd7APBIaEOF981m22UkHh1w
         xnVLkcYmnp3I41frgHGr9wyY8Cb1NtIq4zXc2zvqHJauN5r8YdRLu9gacQJv3z0U159/
         EwEAN3SNG9lra1ETMDndrsEH8L47z8C/CMQmnDxwaBgdAxfgRqSUNXYlju6h0uRNnlRy
         xQNA==
X-Gm-Message-State: AB4q+uFtRBxlsJEvCsaj0OldlZw0oQOKf+3qkLp7mFcKQRPmTqx7VfoZ
	/PYF+TbFVTpD3p8dESpA2gNAdBcC2Kbj5mnOzOzGz1QPGItTkT1BpPWTLCr2vfcltco=
X-Gm-Gg: AZFdTZfBzwaNoCjOEWYAqBbieZQ0RJ1d8K8Pr3nX4qmVown8goonhqAPEf3suvkXnOZ
	vfEGKigXn6ltLIfSK9TFNElI3dPUjr3XCKYaQ8ueGokpNN4qkjqG4beFH3j1KpxVnWvgIuHW7iq
	Dm5HM/cRq7AT++rdyzuMZzQomoz0Wy7FaUfz4VRd47lhgktvbJHOiY73OLu8+wKkuY76AfWABlO
	K/Gtii7GJA/U/Lzgc5fW3PwZyqn5ESjWVA9gyIJhEYImX9VMsD9Q2fQd1c6gI5zmeX/BWCMCvSA
	yj96Q1hTB5zN5yd7KwDb/yygdObkU9p6x45DanTx7NH57IyY6Fs+G15oSW2VLe36RERp3pBFvuC
	IEZ/qI/vJBFyqeDOXMI1uZ94SBH2407wh6x+aDZw/y9Gb5pzcagcTiagfMeNYWp8re+vbvrB4HP
	QjGohjqVtwjrqc8pewn8cRWR1gtETE6yKGm3Ctka7oSdJTEDrmsq7cAd+mL58/M/WmZO3mqM07d
	cLMUBx+da/vUxgdrJ0hW16SFuiltnOnyRx1IAOv34brdixVrEs0isKBS4dzu8TtFTqZpnoznkFk
	5vuZ3VEFwUz4cSQMhLujF2fFPFzdoBdfNPEVc8bnTKk1rpd1rVsBdYg0DW0a
X-Received: by 2002:a05:6830:2e12:b0:866:fc1:58a2 with SMTP id 46e09a7af769-866304bc8e8mr106013a34.20.1797463210385;
        Wed, 16 Dec 2026 15:20:10 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a9568sm6824380a34.16.2026.12.16.15.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:20:09 -0800 (PST)
Message-ID: <684f7a72-60f7-455d-bf4f-50e13c5a0bce@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:20:04 -0700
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:42, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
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
