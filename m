Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488814;
	b=OgLpdF6a/BaGEe06SQyPLCnao4sskWiWWpCMnjyMcmaOpz+G8iwuSGVNN/FePY7oj204
	 oQ730iZcPmjiULjdoyjFXGLlBsBWtJBe/b2rsN6Tv4OWa175D0AExMIa9jIz4mN3M40qq
	 NEdnaIPfclg+MEx0HXSf2eO5Ewer6pFazRC4mVywbE1fI/lwl02nDDe/sXPfL5q/33H19
	 9UrgZB/taq83m3RkbPkpw56Fgvpe1FE1xx0zBOkLk9vRMTv541F+MgPKcDL7ZUIjRyANv
	 5AbBTMCsqCemhquBU4fqKjKZp8Lniga9h7z3Uq3Snd+lQgXJJRQsZ2oB3YCsx1lhcLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
	b=nj/yB3CDD3j6wods2WbBrPRp5DaEwnzgFn1L7cJ0hzaACzCNk/KgLlKl3oFj0MhVMJ4W
	 4B77ZTJmjf4zdcIJ75hOchB8iZ9fABI30gdauQ1D4IKkVC7k/d5l51v6oBafdDRQYkprm
	 /Ii0leLOsGPbQjr/10XZ1/H7cHuF8xz5H3+r60XIw9EHRuV76lEe9AWanEGBlAePH9oXR
	 eLiuuUHHgycUYO3oQZscuxATg1dlxMpWk2ecJ8QtrtKSxfvuUxUaxuw3tTb9c9veyxI7K
	 S+XKAuMceGz0fJp8KpSb+dlLERTWjozokV/lHOaKze+cg1+6n3q6VWz7SF0Nd3j9lZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KdF2XMmg;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43317606A32F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 16:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43317606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KdF2XMmg
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1187233fac.2
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 08:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488812; x=1797093612; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
        b=KdF2XMmgjHCpoax5x8Ynt1Dx4FFoOmzMTGWu32EJJo9rQKuP0bHkbOItLjCYSkxGML
         yrEwO8woTadhzAPBKgLI8Y2lWXTli/TP63yDkOzKrOnoolPXZCo+dFnOPwr3qdoYyV7Z
         nFZY6QEo1L8//d0xj1qGC/KwHFPjAL6/JRT8g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488812; x=1797093612;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
        b=iYOuyjfofYG/0b2QbAkgLFx2PhkS4exNrm0qGAYRRV62wAOgt43+82QA+kQvnXZNkA
         yPWhWALOfB3I5zb/8XK/jt/8t2Qc3S65hppw4EBfuMeV6xbe0evPVSqgP4iAJmk81ud+
         jW6oU+F/Ec1U3kUcj+qaXK7U8Z6H6C6yUUw4KZI7bbiq3q2n88oq18rYGMvBIDuBkc3/
         tGHfIMnVExF0U2iWrE2HPsZDt+PrWIm4Si5MHyaVx9vzo+gv9S2dcKFSOxl3ypRAD3h5
         3iHqOQo+akpiSqSP3ZYzZdAPLZpT5vHkvHgV9ryYKXufVRfgHWNkSkFSPCUlINFMhQu4
         nzlQ==
X-Gm-Message-State: AB4q+uFrw7555kMXfacLK/8R9xn2cYKqfAQEsk4kpF1mHrzZgQOc9ASx
	cv1Csq19a8NoFcK/H5yrum1Ifltgl1W2XPP4IyNm7/1UBrDyuQ4vgyXfJm5zmRIA4NA=
X-Gm-Gg: AZFdTZfvxJUjSdgLjgrdZMa1rpNbFQo+CeIF5AtSwa7MfOdXAJdZftFqPq/H+ziGFN6
	5RcctXzjJa8UsnHq0SnuL9av8hSr5XJBcN1x8bPGdOFXDJJD3aEDe6OXZcxUmfF1okarPt+Pcqa
	9rtpiJ6SSl2jgr+bUI6G1ILgM7K8On8HS+REohCB2cCfXXJl/pt9YENdUfV7T5x8Rm1nqCO32cM
	n2YvcXmzwU+WG2VQ/MipleyH8qdvEClApW8NWIz7PjEsnO+W2zSlPuIjAnHj4cM+Nc5hWeZgDEW
	7gW+NStXdEHdNs+pUtDsK5QsFZXZ30OFG9nfCwwkhOKHjUeU0ePfhsYGRtCMtZK04oTifcALH6/
	WpkI/cW7HGFAUYFV7DZl+FMTEUx0OU0+nn91Nepl0D8tP3DqIsw1bGZGooqYH7lLlnCBg+GmJGn
	jPeYpkK3nHEeSL03//FsvBAzju+xIN/Y4JTlVtivBjl7eAfYG1+guaaJ1DxMnQOjedTkJWIt9c3
	fECvv3ztQR4xciwshO1rJFc2ip6BpguPISURHs/pf5bBGnz/CF/4qmMMMklBUmcFE5hfq26I/vO
	tiJdsV497yrMOeS4iUpXV24aCehMXOu83xqb
X-Received: by 2002:a05:6870:24b:b0:4d3:7b1a:896f with SMTP id 586e51a60fabf-4e3d5a41038mr4939192fac.19.1796488812127;
        Sat, 05 Dec 2026 08:40:12 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f0edsm4102646fac.5.2026.12.05.08.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:40:11 -0800 (PST)
Message-ID: <32253da4-e344-4a73-8602-a45ca32e08e0@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:40:07 -0700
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:57, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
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
