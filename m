Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472373;
	b=PHwMd8AVeTDZ8Q/ipd5DQ4sv970VkTGLOfruMUBDcuMGWPBRJ53Zqj7ZJmwElVf351X9
	 tcqR/4/3ZYrpbm484dcWI2ycco4bZDE4MDoW48k9ZoYwMcgiSLLHwfep4SJrkWmJFOI2r
	 64PSH1rk/NQ7/dxmlyFHDR9jtLXWHtTqy8+NyJPnjRFDNaZ72O6xcIdwO1CqoQO9D+zEg
	 RhAZqbR7gRkUDZy5vrk1qmaFHxvuSespLyUbE8pZZEaFX7WZ1Rpg37PyYTxiz0Wj19TrI
	 2LPiZEs7peRDDisbbwHfPO7k91iFW6U/4yPfHQTYPrfSabSKHlDQLi5ptMQ8U2ei/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
	b=Dqj03wRO6SybQVOl9Al0oTpqt9EYsqWrY/lkVijjPVxq4jXSEKtRBwiKOHBpig0XSVIQ
	 9Uks6OLUWeWUbZIeVPxo8tdXmDiY0Kj3NKUzRE9hfksK2R2uEg3f9d1p+fLV7YnMeV1It
	 vBR3H5bBKecwmR2KHl8imAQjix1X8461MCUNwCljJTsvztzzTBfOmfla3x6EJSvfVs4s8
	 lyfHJXqEtu2VtEWbP+2ZVWpBT9Acw1nUNe/5vAXA1SPBVdhRwFrgamuXHFjpYwP8I/7Uf
	 PavBW/SndzYhndCG6KlFXqvXG2Va0zInjTCLQeLBR4JoVoYmI0lPrWuIfnxoiQ/0FfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHgzPGr5;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253FD606A330
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 12:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253FD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHgzPGr5
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1372461a91.3
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 04:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472372; x=1797077172; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
        b=gHgzPGr56aKRWtfoKhok9qDVraQEQGFmAzBVRr/KNVbKUCTquN42I9PhY+sWM+/R0b
         I5jxSwvec/k/WUgTgHFx1zLQgTBl2CXymrJkhjyXJ6eWLc6O6J9TxJKdO9ojjIq4zk5p
         aW3I79+vwW1vwGTsbskQ/H6SpflqbPag3b8pNWsuJnp+uwMfYbU5T09yHLiKrldOonRc
         8O6phdpVE4SUOj56L+oYPQIHAiKMI+6Lq+lvGlJjCsgr6OUSrKFCQ/Qi9QEutQX0vh/i
         ZDnR1mkqCBEQVWFeKmx1YMyzsiReWpdKuF624m9nn8XJ0K4g76LgXuZvQ+vcx3ndQ8Bm
         mp+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472372; x=1797077172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
        b=A3OzKKOXDx+r9AlqOqwmHHpXqrSBiIsm3PoqoI5aErdaaR+L8mfyShvClypTYtF8Wl
         aG3KFcOKm4jbl7oayAqv3gm1vlVsWBRGarvZaoKUk5fv+ktzGlYYWkwP1CjbsDRmeqgH
         SJvQDQ9n07CNVuvK9zuMrCOffRQjqJEP/EnurVutalvh53lV5n0AoblVbonQAW+Jdcip
         /2WHfjAtNa/kBfLhuDSgsSF/GD246Mrfuq4VSavoHlsQfzwiWuFhxcHcyCeAHWidPdUZ
         IKvBQ8HJoJH8vgRNds44TVHJj2aLlMYz4oc3CeZBuJxY1IBnCpe0icf2GbEHY7HUxDBk
         REXw==
X-Gm-Message-State: AB4q+uEQ3v3ZE5+7+VwaJp+7Zqj5lSjJ/npvlLkQsvvkSfDS/XUCLTon
	i22neOlIMOM0rwg+9nchJGcf7fYaQRKpX2tzkCHa+LgHsG7r94TZRvUY
X-Gm-Gg: AZFdTZchxglySi3iXPio5oniWMeJkLtmz0sYTo/fCrXX96iHS0y+vH+cjlj+oUQqMpr
	rUK9bcnhuH9ujLcUPK2A+HERmFBaKy0AOdPPnlXBf7LcEWcqMAa5qCKeu5lwV0G7kZgxze0qkPq
	Okt+XUWGTkoPg91QSRwJ6ORpNUCfAm8O7oa3BMBU5OpgG1qpVjxD+d5MivRVsLIxTqV7LlzKqlc
	bia7vXKxGUvWibhNnOCUQZv368xQyCoro+vWttsCYsSlRcNw6R8IXvYle1S0e6UXTRtBwI9nRuT
	VAvMfSTpN2GjcU8fkDCDbaSnbJyvnwOz5yrefEzj3XtjiTR2D/JvWr6TL8OhdHHLF+2p1fa4/cf
	tDOzjUqWJIKfcHrcJe+UrZ94WL5MTViWYzMsesNB7DTzko5oU7SzAz+fY1lbpmgfFWgmbjKs7R4
	newtko31WU9qk54Lza+ke7CErS5NMeWjCL4JcRgsK7MkD/zgNwP7k6Up9fp+0mlHYq4y9+qY0lZ
	ewTRX7UYBOq3w7vR74nAOfHzIHJ3HK2KPdP/hgTgoDCgHOfIWlFWyWsvII1lxcHgkkphNkfyGsh
	WcAqQsTwtcn/nox9gFvyhfQpIPji/2jy
X-Received: by 2002:a17:90b:28d0:b0:3a5:147a:3b63 with SMTP id 98e67ed59e1d1-3b5e0549095mr4205243a91.8.1796472372401;
        Sat, 05 Dec 2026 04:06:12 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm8529265a91.16.2026.12.05.04.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:06:12 -0800 (PST)
Message-ID: <b8e50538-b484-40ef-afd7-7f17eaccfa96@gmail.com>
Date: Sat, 5 Dec 2026 21:06:07 +0900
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
 achill@achill.org, sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 6:57 PM, Greg Kroah-Hartman wrote:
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
> -------------

Hi, Greg:

7.3.8-rc1 was built and booted successfully in my system without any
notable regressions.

Distribution: Gentoo Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.8-rc1-myllvm-gc85c34bac7e3
(user1@gentoo-zenbook) (clang version 23.1.7, LLD 23.1.7) #2 SMP
PREEMPT_DYNAMIC Sat Dec  5 20:13:22 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin
