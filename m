Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488905;
	b=eMbBbTcFBjyOr8PoQF6ShADvzQMBP6jU5Dz8nOD151NEHeirwiVIYwE6kwGWEJRi6Uce
	 S73vjSVM5Y3YYvQm8pw2fDUlXLIJmO1Y3Itr0PaZAxesdB2klNhifbZgVdvPck58hz+Bn
	 KcD9z9lzKgC9D4IDoWz7ZhJ/RDaU3hC94LnfbxIHhs9gaFoAhDWE50VxUph040sv7UJV8
	 W83vLLdErVx1SCCiSBLfGa/aJK7BmBESRjcaCrtP773tiaBKhdquG3ZboxqyE7M8r5Z67
	 EOdWz4o5fqxo5PJ5SZHe0fT4/ouUxD4TsR+EVZLXucbrku1bjfqcTyCba7BbD7Lp9gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
	b=Kc9MrmSTb7Cz/PYXDEz2WJ+ONucidWl9w+ehz6XPeC3Ze5ovEfC+GUZjOVx+H+2vygtJ
	 uBz1wF9xeBcmlxIJifpWlZxIdym2W3xKLAmW00kJZFDvCNFECoAI16J3ax2MjkjNOehol
	 IiXM3GKJZs0Mj+R66QHZxirbt/KASfdxm508sLVMXWeyI+5KYW/IYD65jHv2y3lY2Oia9
	 NOHx7eRX9GiHE7Jri/kNaTpNMoEHE6n4AletX+8C7Z12v8n766XZWJ/jT+GKxsrY+nAx3
	 phU4Vylc9kp6hPI7W1Xedhy8fCEnUA9lGbggUuqmVwSzOg40z3HUvzfc2BBRVYDPdDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=NOKE2f28;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD19606A32F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 16:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD19606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=NOKE2f28
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71bb0f27587so1111560eaf.0
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 08:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488904; x=1797093704; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=NOKE2f28FYIcT42dZn5bLWb4l+lw2pbuAWODsSzccR2IV7RQd2TWMpWwJmj7CzA4L5
         UtL31Dg3dAfIJeRU5LnOZ2vHRCuiqAmMp59v6qidg+w4clwSKTPMSYZFCvZ3tT7M8Isp
         h9fnktkEyvQnVd3lZ9Tf9GEnVK1LB191fHwu4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488904; x=1797093704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=uhbW4aAzLeab3WArBj4NaT5D0Z5SQVCJBF285z003J47kbMTLeJyrmA7h71ug73Vzj
         jxh7MfCOLazNxPbpqGaZnqlNY6tDS5NGQOLet+VNiVVTt7ujPaPkZ7I/47uyEMIIR2CA
         J3XxPHJcXu8vWT4pKG1dRrimLWwYYJKgnkiYtbV8lT5hFUM3s8ddPCPEIOXHiwMrhdeH
         b5Dt+NHneX1scyRWG7VzqbRlZ9LH0pFnieLtL0YvUKcT2/xmVLFhZ4+92JedaUQTEGTE
         qjLU2dtBqp2TuHhpLnCZ3OAbMsTM87Y28nj2ch37OskAQJTdo2dJO7QlvQcKR4uYU2sV
         z6Ew==
X-Gm-Message-State: APuU4Z+g5Kb9W849AlSrxUG3TY9Yg0+v4/BX3fYWcHABMVhxnnS3434l
	5G8z1KzAt6nS0033zL8MNGe4PZTpBZ+iQI4kWtwXTlY9qmEtmGWEruh20FFG2meORVk=
X-Gm-Gg: AZFdTZelLtyMtPwIzQBVFBNFfVsmjKHA4JkysmMwUSu7q4rXXCJjszpeeSyoncuwZfW
	4NUBGo/MOGRlt/Z6x619edrsHOJF6sg0OKCOz5VGY7cUu45iLHrXmggYG1csi84jKMclA1v5OBp
	zBI0gE7uwTjdJFp7U9W/N5K4Sjf81gJuGCL0zm90ZxufDmDBexk1tH2EsENC0j73XeHgwp4baLx
	F+TNgCFIv2EAc+VPlwydh+pD+FwJQZb/lDwouXljnDOUfZUNcf4cIXr8KZmc2utTjDQRh/OU+ps
	ZEYdE0ZqaFx1zdB/10du6apSVRYk/pJ4UhKtafTfUxN5+BzUadezwuviorxX8vBYfa9I4WAXZcY
	Y8IigE1DUDVUBY7QceQpl1/wG6V46trHLsZZri26NC/oXww4NVlOIanF8ZGKaNHl8/qZllNTN8o
	lvu8N6s4mTXREWLNQEux7dLeIKapuYUoAPt6AsycpOen1ybofYO797+HywrP5l0d4gmmZC77S4e
	XDOQO4/ZykvTLmT+3Ep9rVpBsySxKeBx0jF2T/njoTZ3Ke9WCK9/JOzP10LMfNS2VGlodmiilEV
	1Qvv0lEzvFuSHSc70ko0Tbd0b2vjmgdkMpHNgA==
X-Received: by 2002:a05:6820:859a:20b0:71a:f259:6359 with SMTP id 006d021491bc7-71bf22e325cmr3323327eaf.90.1796488903855;
        Sat, 05 Dec 2026 08:41:43 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm3533847fac.12.2026.12.05.08.41.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:41:43 -0800 (PST)
Message-ID: <fdb18935-e5b3-465b-abb2-67a6770e2711@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:41:39 -0700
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
