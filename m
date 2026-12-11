Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016201;
	b=1zRT+hGBlWM3NF49rqEBmXCkSioskBoVVl7NlDZ6s26dOW39MX44AsoOcgYYTJBgPmAY
	 CKtG37IEZ9rWUobthUw6XEMcDZn5BmLOsEiYZkvSJJFz+jy+3fnBgAImb1xfrVgP6VmeL
	 L26YULzS1DqV4bCbwP1y2SGT0Ebhgax8SeODaZtXsPPkOZbHW5y+Y5w2GzsQYtBI7bQZy
	 1qN/o4ZtTmE0JgDNmYceZHwmdtBOI/qZZ4v9IS9XBEnUsIOeqaOyKoYCyU3mxBLq3Lx4S
	 e0mj342Ghi6iVxpGWG3u9TYi11r05Ob4j2XJAK/EXazUr3OSwewn2/hpzVcNMyHSa/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
	b=Jl0KIrUUX2oG+DNVbI+b9gbftfSSfJaqlOkiKoHh5kkKBe9BB1pvK4MMDptPDyNjcS/B
	 TZmsacSYMddfUXqTyhoI4NI+T6rCuJibfVhzOqi3ap3Z87YZMAqKSyILnld5PzZdrmlyN
	 hloDuQoMorunFFJOy+lFbmybByn2EC+ZLcToRGCht1u5LHhM1HvadHRko5ao70Tb8xRRR
	 iZ+niVkx7xK2Rkacsn4iOAXR8jlijep0vwhhPCKX22zZXeo7vLTTuPBXrTlOpkIj0wU2+
	 q1Tqel7YsDLqwAz7uoOGaAJDYews546iWj+j8+uCd52N7nP6yQ7sv+FLq5eZygCp7ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqHhpzUU;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB90606A327
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 19:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB90606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqHhpzUU
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so914899b3a.3
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 11:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797016201; x=1797621001; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=bqHhpzUUR8aRz/YDRWOjO0RTy6qHGWN0cEUSewNI+gf7tqRXzTYAu8iUtWRHn12iMe
         Sl9on/k8QlJSKwJDEAHa96o8XssGNuj4lslDQFEpHK9MdQ4MBVCSdnk4La2QlNI38JR3
         te5ICM+io7yuhkRFP+mHU+75F/TiYKJKgLcI28OEZG0AYP7n9bBrk5CveeI3vxjy2Aey
         wmYkuik/HrsHBEcWBOGKsyBbF+4skA/A3z6zQLjEktFu/1DBFtJbfw0C9VSXxfhXxKqx
         FL3XVe/vrIYKFVzSyXJh9UBod4qM7NpSSunhNxmbRaypnlCAvOGbuL+cPfxvIey+nn/Q
         15NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016201; x=1797621001;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=kzcg97q2RXfUkAl/YugeNBLOjQQHf7TSbwJufXipIwInNNuTmckHGP30pe7IB0wHh0
         j0mcctY+x6dvwPXWmAqf36zu6AzsddzsPh46/CqO5741IQ8PxXAkeea4y1OWQRaQedB2
         47QR55DDGv6d0QOVlnlAemkd4oN+bh65JrR1hofOk7cz4o5t1K4g3DbMCXq0Anu2VKcB
         NTr17NWGtcI9GOJmdU+IZFt1wKmax6G2xWROBaeifAYYQcfPwu0oJsncNPa+r8d9bhd9
         guRCPkbku8eSHiweVrnW7rrNfPcZsSad1lHLhitlRw46kApJX50l14/w4tG7q8akhMIr
         8/Xw==
X-Gm-Message-State: AB4q+uFcusI4yh5R6GIK2gOxRDHsG47Nb/8x7pqrX+nUnH63KtdxtNWO
	ZEnu1htPu3ytXVSInRM48gVCtj+ev88wlR9DvcKWAHlGiF3xy24Qsynr
X-Gm-Gg: AZFdTZd7+5W0qIeANUzGew+HuwMyM3X4yrIlJVy7TDvRYZrB96woQ+OjFJjt4B7XUUq
	OnJiMo29IktG0YBVOqNY6vHpxrPYIT5vrOgzRiW2Q3mZo9rIMnKVLZv5NX9e3z1pne10+bpG4KH
	e0FBPVOmBsAfwHzWiO8/xnXnpG0o9vP4cpWPfb4zXYoUQK3TDhkfUw7nl//vNfrk0zuMZdpG64u
	wDYtUUSbiQZ/WY3bDdHNRUqpIwVTc/PxOqD4wGiWlOkZMCTPYZJd2cJT0cYqAViXU7hr0vrdYGy
	CrreTBplZUE7kKy0oQH+agieFSg43124wymncgXLOydrc+i5a9dWR+90ecgUHdeAr+IXVHeTt9G
	hin6UNkj2RBhPNx91Gg5CQKN8CWm7NPbA5gFWWY6nI4k5iSRnXuEeoAfgEHKSjAEq4zOnHqjVlx
	TT0hh1SygoYJe0TjDKRWUeHwH/vzBOLJz0wS4/X6bt2f1QBr6ve3N4xd1lcopruj25I4/QIl1or
	87jKao+T2ndTPzDbbU+DIj06rWchs/T6EENcwcLHPb32NAcPjfZDL1ZbDIQARdaABgZXtajou8t
	M/Lihx2DZ0TBvnJYQ8Vzb9eqZLAy0WijjS8pPfQ/tAKMAKYatR9N1n/D
X-Received: by 2002:a05:6a00:2793:b0:8e4:d84f:643e with SMTP id d2e1a72fcca58-8e7c4895caemr3821792b3a.9.1797016200676;
        Fri, 11 Dec 2026 11:10:00 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm2366579b3a.55.2026.12.11.11.09.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:10:00 -0800 (PST)
Message-ID: <974899c0-cf2f-4860-9199-96d56c4f9380@gmail.com>
Date: Fri, 11 Dec 2026 11:09:58 -0800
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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
