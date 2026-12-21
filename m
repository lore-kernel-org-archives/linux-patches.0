Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888373;
	b=w7IGxpYraoCV7VK7Ma61VZwwJSc0A1q9ahn41MDNfeevsZFRcB3k+3m4VHFPaJy4/9ay
	 xydrVY4odzJDS9agmV5h/vxo+NY3lGpE4sojQJqb2q+1+ovtn4YcsOKh/k8dKIto3DGHe
	 UPSKn9mmrjwG4mYQhcZSg6mO4Bbo8d+OmykC5pDzd4bQA6wRKM74vjjXAf9lUt5cERuGG
	 Hl+fnM5FWiHEKCQ5l5ITblgG+2hhDFpWynAa4RcfoRI+6jClAKkFfYB9/WX3/w7M21fbB
	 S2tDZDYjv/DQPeyRyrshcXPSDR/IVhnO/u7alWLl8lE8tobhC0GoF/4oYarfH0DWt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
	b=O9gAwboSHnQ84gc/4Nez7voOOK4+LBUhk/D3zkeapK6s1yIz6bLEaTyrij5k14R48vQ7
	 2Ncm/ZY9U8/+E1CvP1yQoSJbHcQ4bG3TpNIhK/Gnxc7ayoaMTtZghFd/usj7Uo+YGgQQW
	 mMjo5e8Dl6ZONTUJd9QIPQ+PaedtvasmZD8bgwT3EV1HeqiSYxfJ/0mXifxmMpu6cGKjk
	 eoFoA5e7W9U70somXuBzvYM/vg8KuKc3K0eg+O2EOQk0+iukPGFJiq5PrggZjwDBQ9QQj
	 MZ0T1ElJh56eTqZ8ndUthXVFDCrpRtKddpDzYY+0tb+zcc00UgfV771Ia0vPC71VSyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=e7JDNZqU;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C46606A31A
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 21:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=e7JDNZqU
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-55650fe1f0dso51259b6e.2
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 13:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888371; x=1798493171; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
        b=e7JDNZqUc7lu9WITtF4Wtt3+TDAVnhH80GgB+hiYzfpZzrsFicedtCFO8AtJjltlDw
         iC6dtY4gUL9Vt+Ww6aasyLe7B1gdBno3BFibX8yMhVSgl7+G2XTGpPCVLedooQq+YJMz
         6ftelhPTPB+amKcGXtUTI4iX8KTmfXmvPlJH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888371; x=1798493171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
        b=IO5jWIYX0uRwNPeVPNl8S6fRJpkEBn0ZOfgkh8wH3pmjc7eGQNzxCm/x3G9iKc4ZEk
         x1qYjpK3wA9PZLq7vSs6sZjx1j1YvT0Jm+3CKFqspK5ndXv/r1ViXHWo97w4mpxfN7DP
         dtEsZHb+tT58EpMxnBNzi36jp51NNdTFKn3CT6W6VVDeWJScIfBp3sxBPnOnXYI8wYNj
         CspeeSeX11FhUFWdnW4Goq1P3gdTZ4Iw30C2PSNh0HK0lXcUSWOBgmjmJ3U8tzjvgj1t
         BrC5X7+ipcbNc5Ke8dE763NUkGBfHj+kfOhsR2BecIpYzjsIeYIKaGHJSW0KJkOy8KS+
         dfjg==
X-Gm-Message-State: AB4q+uFQRQU9cyu0BFsCXw7Xlvh7r6Lk8BxX6qxp9UTat7s40dR1Xd94
	4x8ctVMCx/T06VKFWnwtqMiWJEoNmRtC9oxtGoGSbwtPxEh9utlSgVLaeYo93JaVAVk=
X-Gm-Gg: AZFdTZf0GXw9RA4CZU1Qzbu7WAbIeR8UyE9dq53MSiS4LwHdBQMfebrcpJi6A6L2E/C
	lab8IK3fIFTKIefB9MmvJHq/YlIQg7w7ENdOdZyAw879g4wkTzMbLfVD3EjSBTNbp9sTSzkP8/b
	+/t4bhCgRsPQpB+MzzBP2Wsk3hnegFgN5HX2VgvABYQiSuPHJ30AYBF5xH6quu4MOUmU/d2xrt9
	W6qN+PpxOFwa6eoL9/Z9/9CMSFP+juKonS6mO84HZMf/wQlMtROGL6yE0GHtujVfME7iE1RlbPw
	0PfajWU4ulQ/kVmHNRGmP1cBlbcfPopMAl7Mrs4E2s9QcghIDANcXQE335f5tksW+A81y+Hdykk
	ZvDDu69//4mHszMut+SWTob83dnASms0+D2Q/iVVIbza9qTzzKE8X6UsVidV/hVRQCodaTJUKEh
	oEA71VsSUEOVF/LpFM8firOzN3ihwxJxz2vLin8tIBW6WNXWeAYfCSHNIJgxBMsBLA8pOzcuVRH
	HAmjDfMC5IxsX0f2Zyn9i/dYAWrcRAkpMkMYgO3D2ekqvPesHR9KmT8GYh2mjwcozAYS4n9SshF
	syvYM/Mf02mzfd9gVY1R4lr2JihWHrRZZyeoGuSLVnGa4AWNKLrVwC8iLsh0PtBNrw+o49eEdRx
	TOvZP
X-Received: by 2002:a05:6808:c2cc:b0:4d6:90d3:e183 with SMTP id 5614622812f47-5899d3b2341mr45944b6e.44.1797888370801;
        Mon, 21 Dec 2026 13:26:10 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm5495030b6e.13.2026.12.21.13.26.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:26:09 -0800 (PST)
Message-ID: <6770015a-d992-4928-b79c-c83b3ef46109@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:26:04 -0700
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 08:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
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
