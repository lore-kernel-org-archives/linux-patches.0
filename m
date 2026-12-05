Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428950;
	b=vlZdS7jy+2qHiLvoA0k0rVIQ3QJrzEjw23GcmQA0kMqNbiJOkmMOXn26+QZAjsREImBn
	 HJSlmOy6UgSAovF+nPR1kShTpyiievAnuOwugPu+mvyA3+FgZufYbpp/m7ZbAcJu3bovx
	 9YAULwKaZDszqVJDB0HzITBqsf07HQGI3EmlrWiZqs6scQng1hUHI+3ZJ8ft4f38U8yz8
	 qPyGszJu21j4VcF4a3ZwA1L47P9aUj2gPIU7RlxVunU2bI07xfqsJYr23zFeNnN+Q/o4E
	 Ke6VcY1/T8C4bojffNUNPm0k+Ivp1J5NTiqOZKvg5igDaKSD8o5LzT8rsHkwHQxDWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
	b=be2TO8GvzQ9Vw8zdvT1RPy0LSH2WTzgg6TdzQ3oE+Xr++ujrLbynbs0D2JFOULUJ3duS
	 MJmrm8ydP1StkIgfq6TpMg6bqaflRCecgAEa4Tis+6PuK1KjSjnKQD4+3AExaTF2RHW9L
	 XHoPNZu10E7IR7c54IHSPEIEfMYWk8ADvV1LYST56KAvbVLaF2zLDfeFDaMufN1l2Ijuc
	 T8UXXY7SHQIKxbVhjZUjIeex4pWSzP2SdcEpbd7wVyPdg3qJtJe+x0r6j29pgVnFrJ4Xh
	 XdCuDGLvqLasapY8M5EPfpm0xr7R6/DV5o274llKjwRkJhDFSpEzusOUg4sE53bYOaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0pKsH+V;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21666606A32D
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 00:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21666606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0pKsH+V
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55d2dcbb905so14641921cf.3
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 16:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428949; x=1797033749; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
        b=P0pKsH+VIdbwGwVzZby6jWHhwGcyVaRUADPtL8IqicbHzdAaRS4C9VP3O+9oeykjft
         kGGBQ6WpXbUtq/B1+RStAHI04jK+0ltPBrezwEKeoz/CMk4uX7vSyZSvnbxe0G05mgkP
         gOn0TC684bMY7d3HdjxJOVtq9s71c0wvuxdIOQq92V7exfqEXqq65WbuW+eov46vNwWV
         ZZu1mHnqUTfI/25BQVlb9mBYj4h9iJTHlb4Zgbj6CqbSw66cdayTTQ0LMx3+UoEAaMYC
         A7gHBaUU/WiSEu7j+jOBGwfZ1ynay0Y2OOntwx7gq442DlnUdZWRfcA0jJ2C6A4An/tD
         BRTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428949; x=1797033749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
        b=Cgz7yQQiZsTG9awb2grCPqX+xvAK2Z43SNr7w2ceDGCpIQuzCmGVXwtILIRfnYdZ+R
         8dAgOD3QJQd9h6Xhp2eQ02BbvfZb0pLxkDI4tK/1NM33FnbPZpOhwnrWnukckHLxwXzB
         SH5RiFTMQuhzo0ZVtEax8lPeA/3p+drYZxVw2GgxROz1SkzhqTSM9ItjHBz7qlJMDk4R
         9bt2S1+rUx0Ncbfrykp1hEqFES1G8t6x+/7Ji1KLT+E5JxwQKyVlGcSmlkcn/IwCMz2o
         TnM4TZn8EVwJ4JiU7LMPHelLIme+7EIOOA6cDGqes+lVsQkkog1Iyz1Sgst1DQ039w8s
         G+uw==
X-Gm-Message-State: APuU4Z8AYZhyadWtibdjOJvQC/evmvdgzZ/G9xaz2QLMctWeCtQvYKcN
	gXKHTWY/1O+eAhMtZ6x3J5/nNzcekxm1jxGir6XlyAHHd/x6QdT6iQQA
X-Gm-Gg: AZFdTZddh2EbVR6OB+AVis475ceKW3sYe+aaVGfZpay5KWHhpRm7y5gEbI0Fy+b5ymP
	V1i4NBynNZjWhdEUzhjv8I1QLAoVzzUSvH88YbHPhIQmarY5bkjEaH07DsFNujIXSfd8FEdvbSx
	o4Aq8rWFE1elgcDysmvAlc1kCNhDwpXAwIpXd7J6ld7xaGYbtuAOUcpWFDDk6jF3ul+lwFWYr90
	7T8Om6sEDt6z9jKrbxdDCYc5wPF/QFXCNJpMg+721djvRhPXOk3OzOews52LRV8NIII9U9axM1I
	WLLE45CxCTXa56bU8OmFieCHUCjOsPxDGv/Y39RO9bCJ9IL7la9cCQ8CHnWbkpOHU3rB1gugdcp
	CoOftOsF1vdIKsh55UXW2ofRkPSTSB44UHQs1o0MgWHp0zwOGt6FJREPFV46Ad04IUEwwhcR+7/
	h4SuJC8VGT7aVNRRWUVTTdfQf+wMHFEDGo0FV0Ag2HDrVe3Xn/Q8FfWXCWmhsOZ/156hZb8XCsv
	fgGsva6LyobsnKQihB2qqOEezfC+OxixbE7EOAwuWluqrHhGxoN9Mp6BISy3Jg5PRApGFc3RWtc
	KuDJIwUTdrXNOoRejAMIlcSUOs59z1EcsQ28HB90vVeibTW2n5/hSrA=
X-Received: by 2002:a05:622a:1f88:b0:536:8e69:8fe6 with SMTP id d75a77b69052e-55e38977300mr55911511cf.14.1796428948928;
        Fri, 04 Dec 2026 16:02:28 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm34544516d6.32.2026.12.04.16.02.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 16:02:28 -0800 (PST)
Message-ID: <c0d5d96c-a2b8-4c75-8965-9afeff5fb07a@gmail.com>
Date: Fri, 4 Dec 2026 16:02:25 -0800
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100702.047403948@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:50, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.164-rc1.gz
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
