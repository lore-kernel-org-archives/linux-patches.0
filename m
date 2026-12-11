Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026012;
	b=nIkoBopCzNjICvUJ4p2Kp0Z/hehW2201WcXwi57fthWviykljPZqQ5EolX1OV/lEO7ZG
	 9IAvZ/7IUvEJl/pTy5xUFYh2TkyzSbv49eXqnGT9O4WMnfKUituF1H+77HyiL1F8HfKu8
	 roJIG2GVoKCNC8N8V/l1I61SfEBQosPCce5g02fP2znk9fKGNFHoBR4WSvbtXFiiaao5V
	 nq95cm8pWDzzAL7ZXWhumbpZs482B4blvjrRWOFQCk830Xrwfm6PpLLlNlGnqjt5ngNUt
	 gPuH9JRSsW/1Po9zk59QhOv4EPsJvVizqZYBF5PcdrwU4uGU++05Gu0zCdMgCHkfntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
	b=pOR0n4sX7OzkJRluLYWmniB66yih0JwuJhaOiDLZ28uoOV+UqX0w8pj5x5uMRXlDEj5O
	 0tLFkoCX/iaZWHHQO9YPlmunaGBySrEUi4Q1CDiSe4my7zgFXLkL2IyIzq8OXbXKeMSkb
	 jt+sWsChFeWg6NNDvFDGb8Gfxl4wkR6Ywhq2nSF+CNq1cHIur/WCNJEmCxWkkJcj9hAaA
	 FtBPa2kZw/wpPFtUM/2X1G33UMI3VYH6NsPwK4vVvOEWiKtWXxuQxtVxquqxO4sNHN0gh
	 suZiPxt5f4XNBaHgI4nzHuwCiFlqRb1E92/fYdA+5iFbEB9ulgek4fizVACQVo1JmRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JG3KS7CR;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F20606A329
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F20606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JG3KS7CR
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2763721c88.1
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 13:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026011; x=1797630811; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
        b=JG3KS7CRxyCxBlHsbiso9o6cw4zC3FS6M5bfaAxgwF0f/NPQhjdGyd7VFjs2V3DI3W
         2BAjm8QZ8IRLqB+M6EgT7Z41BrY7d+XxSRTM0tJfZh6m2kQScrXuTLQhAO8pt0/vFsbR
         Pdp9zQhZhHFKM7WdqgTTtujp+omDj5v9H8n+04Hja8Vx3L+alkl1MDg/DLySsbZ9HisH
         Zj4op2Z42RNemmfIOW5/SWwEcj7I0KC2wRUazkvg10TI/n5YR3UXEiyBLv6zFZkQP7Y3
         /9VA52qpWQWB1sZ6XvK2di7L6L5ZYFR45X4RwmCB8hmIXucajvlN4j/TRs4wOLZBJ7Gj
         9MwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026011; x=1797630811;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
        b=W1kTRpMXyoZlLu0VDXUxEVo1TYY11AHXidpomKObPvitQB6W8cFDgvuH2oNjtb9axg
         OhsmofdhgyDcDvXfOS7Ak381F6SzzmOm4my8uB0Me6dWlSTVWu9I7P5PIZGMfJHJy0BJ
         qd4AhPywRQWrfuMwWKI2Z6WZ+Owc4U8qOkh7KrO/lOROSo0vKd6yc1BJoa9/UDh5IlrI
         l8oMy0aKg1By51WeTZjksGTltsY9rfwbcAJYbqoTJL2Eat1JrwVAPcVzfRQcR/mQ7DkM
         NG4wtZPzh6E9wKCXPhw2QbQoreH3WJwxU0rkCLPA5H1PRX73BxleqBXPhAe4R+wwZBXR
         sv0Q==
X-Gm-Message-State: APuU4Z/gKqVj0efeNNzbSLWynKwhvZK/3saspkpnPQdieRHd0HwKmMkL
	11scK1uLSTWFn8xSeg6BblP1hao6Q9pjCBhjJe07uzhqZBvTq4TcpASk
X-Gm-Gg: AZFdTZe4AOhLqPDlw5slAXRAwwo+VGtX4anF0e6fdlcys8b2aoLxASwI2XNbnO2LRZz
	DPXFOO15uhfBWjUP9tyswLNAeLu6qv7LV73fDX3IAe3G7dhpkVA6rUC1GMIxdl0UMPoDkIzRZfQ
	ES9Y8Z3CCjMsBjYW8wzvWJTKSRp+TYe/KCfyCuKfBY7pJTeQRwap+9GS9hNcUF4qWKv7wlW7GIQ
	X1DrPRk581hnHsDLJxpLQfeyyd1RpOfgqqOP/bjMCFq4KTBJmGbOKs+lCgxVOTHaynX8hjkkqnM
	aAH1V4fdJPlJ5ogLVwaFOSvQSYT8kL1pY3s5MbJpQ9QmvLWOCfWqR/JuvFTN3Yu0DtcGu8xxtnh
	b5SBi3e9h0WzP9VT9oKmazrxuwa5qBSgq7ckJ1mB+VUzLBddNT1tcEFsRLNct1U34bmpkAcy7Zf
	+o47YEf1CODdSd/A47Ri0KmRkuih8zsQqDSjiXIhGUOei07HilujTQyju/21Hoyu0yJvLUyLMJP
	J/y8J469/D8pSRpdw6hMaskcEhUh4HqXKgOzIh060foiiQsFB+ho541sVg3IozBvebyYb5sQjCn
	QTaAa/bfJsgGBC+pZ3z5PEl9uBpnQnHYsueQ7JcJSTJBd+uW5CF26HQE
X-Received: by 2002:a05:701b:5d:10b0:1b5:c3a5:3f1 with SMTP id a92af1059eb24-1b621c0aec8mr10370c88.38.1797026010827;
        Fri, 11 Dec 2026 13:53:30 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204caaf5sm1191169c88.9.2026.12.11.13.53.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:53:30 -0800 (PST)
Message-ID: <288127e5-1f28-40c1-a867-573557012be9@gmail.com>
Date: Fri, 11 Dec 2026 13:53:28 -0800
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 05:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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
