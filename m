Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025346;
	b=nv/zx/QTj9P+XNWs0dO3LYlZ2No4Q+x2Xz6tTrwTuQSN1h3Q+EpAnIPEMnwLLVHmD+Yu
	 +Af0H6VZ0o2CqZcN9Z2atl3Vjf3TW6it9Ffi1W8ay7yHI4Z7YinFUtwwtCGkCPPOxaKLk
	 pqxvKTff9UuEZ5bhcWpE/WomVrjuKw858x+0/G1gcr450359IDdKaKQMP1X1JNSy2eJ3Z
	 0B/KCJd+6JBN0QT7cLcMYC3UJysg3bSuF7hek9aiUVc4wNVxHqkWqkUrCEiZUWMgdE62p
	 QGxYbdMLmNqgNCiR7kYfxVMuEM/Qo5pKwYZXykfWjUq1p6dWyizkcwpx8++ggtPJpXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
	b=yZI30zkbeXCUMtRIGeyYDA2KNVehxx/p0r0KxOEET4WPjY8xZGM3QrcXmDqZOHm4ymBj
	 XK65WPoJhqEDYxxrkzi+/vcSBtkz/nRFSW0QOIpmxFvLB3WJ+3+kDrPshNyVnpj9t4gmA
	 yi7pSwN8EIkfRbKN4peEMDzsN1t9uEI8HM7gI9VFwuERrcXMZ+VGKWTYm2pCFAkq9VU18
	 d857hJbKTgUYYJl5HE3Xhv2YPEeiQBUKKgnCJewz6itEYzjYdD0stASYk0sQ2PfpBKnjS
	 xO5MmoyZwIqfA96cRpmoOHsJqFJghduO2eQtoOFGOY1j1L8v3jzeWu/oxg/Er5W51Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmwITtB0;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66496606A31A
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66496606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmwITtB0
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94a440c3a02so136153185a.2
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 13:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025345; x=1797630145; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
        b=PmwITtB0KjzwWcb6g2HB4wj/33neBb06MtsmOr53wNJdhJQnMbI5I4X+z4Oh24pKVT
         I1ePc/cbGpJtmzv40FAdAYDOoOquTCQe1gp+lNmpqk9PKz4904+LxkBW4gNJgJGa/UUt
         0iXEaIFJWCECNuG+R7GtXytIn1HmLixtvVhvkhEI55m/MRsBfoHhoY9Fx8EhfISB6R5V
         8goNuSbMDoTBvqZ4aCHVnStVmFz4Scfb235B3CFXhd/6aA+1nnKKUVOY18vGx7tYCXPv
         E1eZqRk1s+CjpiWo2ZcoilbQb0CQFKS7BRy/VOeEZRx2fcaA4B/LNvgo8QBXCkNHo2gs
         tn1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025345; x=1797630145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
        b=kK0ecMZqdz3D+T1OHHXe1rC8PRc/Bt4/KBdti798yjppNe3+DeSiAxt9/5hIU0lT6t
         0zlNYhLUlR430NfYrTyDTIpgq1zh6vUg0wIayf2pc4u/sFL9l4IW4L90MA5AOi28xyU5
         Xzg/vtITGqhRHG9Q5e/GfggHbiOe+Wru0Z5anC5J2cpwQARF4i6xc70hKbRcuFOqN/sf
         NZsh09v0l9h2VPJrPCrkYSx9MlTYWzWI6LGkCgvDrvQbZ6k0+pCldvqq5aqHwe6jH3jy
         6p8s/1x1Y3HqkGupqfkstGkZS3JLMpCIhRWCM0q316lGgiRn024y055iYxJ4dN76xZ03
         dJgw==
X-Gm-Message-State: APuU4Z9AWAyeEgholu9MI0D/P4n7kUz/69UmCbgB9dHi5n2fkUkI1H4p
	a7naXXSi3qtmM6oNLCbUANOlXWyCgRp0pvMmPJebE8SRcZ0N0jWKziZI
X-Gm-Gg: AZFdTZcXvEPP74TPOkDf/3BjqkgoBCti5Jzwz0yrrMkF0QwMWBqbB04cKxDbKW1lZFe
	N37+S8+Z1KkLMoXhMiNG1v/F+9WR4ZlCyTbulOpSKUIab/yPcuvKfQH1snnFUU9lT8p1OquJCVk
	KWNZTPqd1EVnLdS07U9iEvA/c65ohVebbxCAWzp6K58LTOu5YpPUrf0iWgSzed4All/LXbgYn6R
	mvYatPRBY7rXUr+1+IB2LPUReooU7tKqDDCvg580lLgC4rW0wCYJVzjPaSqKORS41jIvi8H7puZ
	G1FcudvPOUdltRm6XcjTBRJp2dG97DCVoE0s2Zx50FFG851+5AgVBfwlfnJy8EumYnQmQfs6+dx
	GBW4zUyi+Zwt6VkBLICbE1N/qXOGDwAX5AeDnhqFuHMJ/CvulbzdtzAxa/Y5ZkKvRLJDNZNGBTV
	tKOf4HUwktFIE1bt2mOsT+QuuO6hFJilRWCgg3VxjnL9OwFpyeH0EAXsLFkdtWVnnfMoCw7IPn7
	oGSCBTal1f3lyNhsNoOqmN5HPuRXijofHLIv6oYy3yawbC8/7oxV+bmcGK9W/mXBHA5AT1zZK3e
	xHr3xEf+vDKKWUDcNwNohXdkP60rCuLPaxbmdH5DcaM5RLn4KucvEpef
X-Received: by 2002:a05:620a:3912:b0:949:7502:69f with SMTP id af79cd13be357-94ae6e8df1cmr606478385a.78.1797025345347;
        Fri, 11 Dec 2026 13:42:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c7bsm325900585a.23.2026.12.11.13.42.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:42:24 -0800 (PST)
Message-ID: <ef787975-fd96-473a-bc7b-a3aacb38000e@gmail.com>
Date: Fri, 11 Dec 2026 13:42:22 -0800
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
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
