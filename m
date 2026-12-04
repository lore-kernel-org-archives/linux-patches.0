Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427320;
	b=pFD9yLAst338ScK5l84ZNyj1GiWiisC64mYefLYteuiOLvOD39u7R7ltHQKQhicn8Fgt
	 2rOH3I2OarfNPM5eRyXGGUy7MpwQJh8y+3yUlOCDw7JcEInW13fTTB/wblflwp9b4JKzp
	 d6r2B8BLHoA6SUw5fjXAVQWsOYeWANAvOETViBtqtFvrJZnyeaHhAK7KpF0Z6bKqfI/i/
	 fNb6U3ybCSowf6r2wB4nUQSH+ENKtW3WIJjDsJaYo2yZ7Togx50YsacbVME0nOPyqiQe5
	 edFJ6xSl5CqXVhxKxphh8RwRANOpAv7i+cB3an18mf/cLHlkkFNG//3HzEX08Bc9REw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
	b=ZAzuYKFGysoxTpY1xf+ABMorfW4TUOzYmpW0z2oKV7nBxFItf8Ertsik8CXY9KoMvaMI
	 QtxN+9kPtfN550Dy56JCStLgL5YWabTRC3EFC0RR+njh0mEUR5/xqX+mUZGQl3gPph5qD
	 o4yHrblB7heLF2525IYZoBfHEkmuZ1H1SNY706w6o5HeBCa6jUQ0iyRlpe77D9fkYsC+C
	 i1qYr7XN/X+5N+JuhBH3Ou6bkUasaKhjIZhmZCjqxvGkEVVtG3WgvQVBhsAUSiFTSDWDh
	 ohkFbd4xE+L959cwb80JYsDUSrYII0DUYTgQX0vaf0YjDx48SxABa3yy6puJzzF5CAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYAd1gYo;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBFD606A32D
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 23:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYAd1gYo
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-53664b4860bso15198631cf.1
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 15:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796427318; x=1797032118; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
        b=VYAd1gYojDZnW5YU4d42SlV4TZSGnaoLdKlsLiHNpYVqX6ni7jrr51of/j3MDpiG34
         90odb5fkFSTw57wVj8MTrgARUaf9EYL/SbL64JPhp11d17VSTbZe5CibP950OLQQbRR6
         v2GLMVImyNGoPbzme8MmTY99nOlir7dzWeaevz96FLMSo8TEajILDfbx1bHqeQ4JyVyA
         NujdmgVAA/98VATjBTaN+o8N4oytkLLS/wVf17t9eqFThlkUxCro/cHgcXCunbtzLLzf
         kgbBgsS7MFtHQz2Qk63gH83DIX7smjS2PO2mnI/cOrRcYwo1t5NnlgCgK53etoDIF2Bq
         5Ciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427318; x=1797032118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
        b=0LbIJl8R/v3NI+Uv4BD3ePk72zmdbOT1ONGXi3X9/77/V2yJ5yIFsSaGHs/MvV0iEJ
         CLtWh8P46cPP1uDpqE/5/XHw9LgEactLzIFnjWHFZor4JVvJ7Sb+ftpbZL4Nq58sG3KY
         SzpvgJWMK/CHfCZ7ng9f674CpI4MMn+BCNuNqjsffia5f9thjBVM3ojy/b07CcAUElIw
         Lc6Xurzr/42Cg0K2DxUxouD4L6HsjcjM6+1SzBgZGyOcFeLyOSYHGDWa7ClkPBTuqEWB
         HEXyZpUnQSZTau9iEhF3ShxRyFT2hvPH610HNIPM6GvdpkV//KCRw6hCDyBfWwZ+BFEc
         FnsA==
X-Gm-Message-State: APuU4Z8YFuOxENJnUGC+Lj62EnxPKv9Np6Hv0feMSGHycfuKhdu6th2q
	plrsoehFKI+tymOB5164N+VsN2zt5rq46W3kKYN95grixDKxI2pfpFxc
X-Gm-Gg: AZFdTZc28W+g3c8AQxg6VfnfbE+2jHx4bxxj7jpc6OHUb2YJoUf/ApxNX+WIw8avLKb
	3fRKoEcYMq7NoY3CuXLsSqJqBFysvFsuO2Zh1uS85ZClTdk2TjcTtXdK8aYv5EjwE64+JuWGSqu
	EtcM0jXs+AppOR3db7qOXFlocL5zSyyENzhu85Piy9K7wE+NwRgN+B15uHVEKk7kl5TIFKGtwMg
	6dfamum8nCTl0Kl7qbZXlBy9k7gXLjqK/6QxQbwGoTEFUj9yDFFvrSNsoWPs1Uo4bMJlxWnPeMd
	32wj0wqE1Sdfi4EiJuIjls5vPnJ4ejG0jp4e4dOXbge5uQ/767wU4bnjn2OybXIQ4go1qJr/Nr6
	OnytbTD8d6lytBWA+VLAJ4C3oygETi03p+iaPVvuiQBMvHAa++w6xdXw3oZq/oroG9EYsYxzcwV
	3x7zIIyN1SfuI2SlAK7Vw4DZMCI1Pf8Z4BMNgvK6LWwQcuO36K2128Ra6ZG94KLJF2zG736rJtA
	HM4+TkCsrKRCp+HoY4QdNpLKeNMcGOkw/UIO4jrLODWK4CcOAK1bfeqDTx12m9nwPtlaLhJ4SUt
	pAs3DNgE2CX2h+OU8b0uS2I9HbLEw651tWlNUFp65jmGPG+sp49wF9OMRpf61IRhz/ntlTfAeAo
	v
X-Received: by 2002:a05:622a:1b0e:b0:54f:783a:f8d2 with SMTP id d75a77b69052e-55e38d80486mr56661761cf.62.1796427317495;
        Fri, 04 Dec 2026 15:35:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366238f3sm31462071cf.9.2026.12.04.15.35.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:35:16 -0800 (PST)
Message-ID: <f904c4c3-e0d4-4cd5-a829-4203ed27e1d1@gmail.com>
Date: Fri, 4 Dec 2026 15:35:13 -0800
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:52, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
