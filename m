Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536729;
	b=Vdu8stk539MMOrr6cwKybIsBAAztF4R1UrMnfcFqj/tLhAd4+veWLEqYySl+J+bXuaLW
	 +soxsbADeiw9lf1cWef0p5NHb+9E8SxveSfrIKba7XjP2+a0dNKectDAbcWIdQ5IuQ7zh
	 ESGXkZqLDPIweo9OUGXOlaZkGmMxrOKCV1FINW2RyF1FpbRrLrMEooafw3ERp7kUrH69U
	 E797/a/P3vldM19cR18VClsPDhqod6tqf6kwCtWHyasCU8jUNa/Uo5bTBd2exWzuDzmCz
	 R8lqkckvnDEYh67m7V0gXitOMaGFDwB4/DIJwn5z42/rTIz/HYSuzHa728U/791yQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
	b=DVolp3eHPI5wnObboAo0IEvED+/B2TvNMl0I7RvNRuPKMet5QK2KKvh65FWrKbQE0Q94
	 VQpNvWYlwjJlbVTZj3Yu34Xcv+LrVyvupE4O7/BcAaY0lFKOcj+EWpUfcagafiytACbmi
	 GyTthOY1ZYj2pQe6yQnOlquLAq2/nzaFP5ixf9fcXwruCxJ/t7iF26g67M2r8sS6KN7Hk
	 ZjVK2ueLUXElqTURtPZVvS9mWT4iUEDYeBKOB4pMHzckx/bFk4ZAa6pmxm8sO07HjIzSV
	 YwwTDLnJ6yJCEpKdQsDZ0kajBt8OWXPndwnpW99IKwFlDcudzNwinLgXX3QoKn/n8wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/J+LVsf";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33B3606A32C
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33B3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/J+LVsf
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-89d6bd67045so551533b3a.0
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 11:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536728; x=1798141528; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
        b=c/J+LVsf0kX7gkqo2c4++OJSMkOEn8kyY9IvvFNeSAGXkK6I8/bA1m8El70eMraoHn
         /UZ+4JwDcK2etjuSMm7E1CJlaoxpIz34W2UESzah4Yd40XR9xQCpuzATYcNPTTEIYejL
         dvXIDMD7bc/OfjEQVtEfPBDZsZH1byuFSexU71gkWGvBkxCbe06cj6I9Z1HGxXhHhiea
         wX9qJjCdGSi082mUQxv2VN3UnFw8QIo+W0Ne3dCeuTeMGMkDGPP13l1b0mGIUwU5tyyw
         6IcYIfmYUgspfIBq5sLLE+hZCBmlhsntB1+Fy7nNkhlBID8a+3CeyVRGPfDwa0mSTqcr
         JZog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536728; x=1798141528;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
        b=D9EVKaX3HaTeBPXo48QN0ja5+bq/4RBI2iPoVpfq16FhxONjeQQVPbuL3hcgjKmtWW
         AU/i4utZYu5jDfiiK/sRY/zO9vuseF7K5V6TMyXYBizZroG9V92i2D3ZH3egiP50s6NJ
         FAj4EZcfmR2OsslWWKRy/q1dl09SlbcSTRQ+v7dyXUY+WNLdMgIAFoYXhK7dfURCa8Vt
         8A3Hf7HODV35gZO09ZXU30ZYFs6Ha6fnn6bupipMAkitXn3hyXOZm8G7jpXY8cB7xwJ2
         +ACM7OCZ2eO3aAqhTEqG24gj7NmL8vU+na/pg1zz071DE/TGqaGRON4LZ/L7Ony7wBz+
         iTQw==
X-Gm-Message-State: AB4q+uESGUrHPo6N9VLM8MOp5jOduJNTyRuKhkpZMHpuFUiBLGezGZvS
	cU/eaB80hPV+HN+IaXoqqGOa4H7gG4mbLITq7N1Zfcvy9l8HOp7dREHj
X-Gm-Gg: AZFdTZd2ocUVQZIaAwJZnyNGk7YO5AYZvvYQxciHF9jlPUiR0YbgtnPqj8crCUwW0vY
	RMHsD727zJt9hHsnGc8g0VXxLXCaKCdcMpY/+9mKmT/4FiFqsFfObMJ9Nz01Zq8EvsGLZGxj8jT
	TlTxySbez3KGeDnN6QyONv9dYKsMgWYUUzSzCw79K6XpLlLTaS35eflGSCOqxOnGte4dJlwAfyv
	Lx9u42ae36U65gDFRXecE6O9aFcMpM0yuHPRxnHRHzr76IAcJdTB1vkJRr0U1oDmWDBM65jSQZc
	BtLZKr0ccPzk4m0D5NJjwatAxS0w64Ds6+76PylBKjcyZ/cVLCMRuOlMZFcM0rpJTVZqMGWtWN9
	hyV+/ugTG2lhWS39mbaSjgxhHaaDVAI935IgK/zOywYNK63dhNlmZBNMRNmMMEqucYqve+7Bc5H
	avu+SQgniKFpHbZLuG/0uyq2l3IEVDyXGNhuorNCdktl3h290kUFDmXmN2dT6lPtV9ZT+t68zbs
	bb5OcCTqj80y4jFMu2MY7jk+B6v42wy3Ro5eU8oTRcLjg/AP40jkJVi6giDEq0bh9ho8brN1IlV
	QO5WsarALw9LBS4lbMxKYaIP7nF5KPKNOnwxdKM2gCK+Hf/fNGTrkT0ryjKfEGiEu5ne/45yryK
	oeg==
X-Received: by 2002:a05:6a00:6c9e:b0:8b7:6ffa:f201 with SMTP id d2e1a72fcca58-8f1888e8842mr2965011b3a.29.1797536728005;
        Thu, 17 Dec 2026 11:45:28 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f1d20c3750sm3219336b3a.27.2026.12.17.11.45.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:45:27 -0800 (PST)
Message-ID: <85a02a75-58c5-4d8b-8270-d0bdbbe6948a@gmail.com>
Date: Thu, 17 Dec 2026 11:45:25 -0800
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
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US, fr-FR
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:41, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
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
