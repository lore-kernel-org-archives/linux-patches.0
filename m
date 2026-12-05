Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488844;
	b=z1/b65wxA8Xozdbawr/A6rE7WLtZrZhM9KHk9hQo/qOXOi7OPDExEP7SkHccAb2MLjbl
	 +Mpztmzw0WRZD6tSC6iWLU6VxwR2Wj0kQXKfK+TpSr/oHlwSLEhQOtE62VZile0MlgENG
	 7vS6scIpjT60ZTAFIdGuWE02OfWKkxurZv9xljZfcCflRcTrvuB3Sl+pZNvAZiJu0SOfU
	 nSLFrhf50wn/BHGiM6zvf6drZHkxzbnaES+cIY3BcnyN+2ZxB0NmNeMzBhh9pRxyrT5XG
	 yjmhGrb9DqyFcYgoJ9PJZQQKiy3tkcSpWayLpkeS0oLeJjmFRKNmQ3Eq5H+S1eftU0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
	b=OcVLCyUiwWYONOqFo1hoT0sJKdM3L4PCthBjmEWLCAcDKPMkiGW96jK8QzIeZGmUvNRp
	 qxNPUEDFXE4iJQlscOvWuPOJqx/3GLEPFLOoUeqbI2qWmrlbQDMkUQmmWu5U3AUTTrunl
	 w4fClD1STp/TkzmPq69GogBEmnUsSwGPqr2dNpJgP8bbgicqTe8I5Z74ydOQi1xI6NXNG
	 7bKospIM8O1zZKFQnzXBQiIQHRtlBs2FOxvqvvTS39ckGV9B16Ct3iSoYatlCL7qZvTBV
	 KmNxojdaOciFjBkUbWZN4UiGf/iV49zZILe5Ye7bYueXVKfjZG2nS/Vuffx30Mq/vlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=dUOjg2FH;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22394606A31F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 16:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22394606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=dUOjg2FH
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4c5d8c7f326so837692b6e.1
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 08:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488843; x=1797093643; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
        b=dUOjg2FHYJFVFMNXdRRKfRnC3q80SA4hSJ5U39cWiPxjcrLGpsWSMp6N8KGojZhZ0G
         WQBaWvIHbrwh4oTpeIywCwooKqwu9LqishWFngpEWiEptYjP6d5s541xWB48kER7S9WU
         qsamo/TvrCsQJM5lwEOjLLt5/7I4TwSVtDYRY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488843; x=1797093643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
        b=l0b5Dr7HXjeNHSZy003cHI1nJvf9YjKptCeG7iEiRhUUHx8gW6tJ52V/QKHhCs34ZP
         zpZGrdRrsCetioRxpAlpFocbeWLGTdjrXh125mz5ijJclm6vpCzzE4v27pIejBd5Gm9Y
         QxyoobwA/TpbG6jOqi3becdWZ1r9vwCnks/vYNzU/QHW13IHDwzKinmzjfdju6PPO7em
         Y8faxyqn2IjjeuvGFAd/mF9vhbVGOWeFmmFpM5YRNgEeYirBICnwgwxfdklZ6xvLt27D
         vrb0JhxZgCqi45kLowT4TGZfVpTLhX1Fwt2HsxXNaHIbGOT6acoH61WhSxeHexAs22Ab
         vkeQ==
X-Gm-Message-State: APuU4Z+IAS3lzfa5hq+QGYhZKfbgjdOCLP+JWjZYY5gbQahbiZGWGgui
	ifedHvxa+wjPV/UZxRtpb9FzQHgwAezlJ6ultZwA+nIszEKfKeSgtbw+eFtmWjm9qU8=
X-Gm-Gg: AZFdTZexqOm+cbqTbRUH7P6r3CzX8wVp+EcKf86lxaqJXPfCXG6VVjgjkU5fTxC6oHU
	yFD74MioOC0vUVIFMef+3Rr8yk5uOVLJ2CLjinzQ/CxmqoqT05KXYkVWOGv/WfoCgCdvZ3oBIa9
	3GBEllbIP9x8ByNLiWUV68zbdUB5AQDgChh28WmA3KtJLq0SikK5Z9RAvbnnszQPhAEJ9Bw2vWR
	+6iT5g/d7gcpizff1bJw1A4uKoh4pnkNuCQ/onixWMyQEDI5FLnp3yQRbemoz/HyR+jJ1EsCW7k
	1mHcLyUVKsEif0cpE8vi8I/3UG+EfVx2Iucz8E5cpGfPmg9uunTxu6zYutjSlJGatVj/XFHPSZc
	eono3sUVPN7L5bVlxlwxpL1TaNiCAX1IOzBtDX7q6imJ8P1jEcN+Esl/EYhb0d0KprCPdU9eLW5
	AGVDcHyxajLKtf6PV9nzNVZH3+n1PP+fgAyJcyGzUao+enApvfL1t6xfpfOvwx6RZq5qxdrR59J
	6m0PDn5bYhr6iI6pgMdU61MdEs7vb/gc/ZD444E95Cs/2JWEct20TxS8GrLaumoc0bMGaxfmBFh
	hvKKveVoUPp8mj31QTx6pmHcVlWjaXcT18aXvQ==
X-Received: by 2002:a05:6808:309a:b0:4c3:d087:4446 with SMTP id 5614622812f47-57f207bbfe5mr5421295b6e.42.1796488843117;
        Sat, 05 Dec 2026 08:40:43 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm3705832b6e.10.2026.12.05.08.40.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:40:42 -0800 (PST)
Message-ID: <5368723e-ea4b-4e5d-b288-e985ff2d61d5@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:40:38 -0700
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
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
