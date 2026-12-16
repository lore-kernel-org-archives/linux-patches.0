Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463135;
	b=mx/l6Nk0LtgAjFP4QaFDkPxdgl3Aft6A8bbdsn0ECLboVPDHZ66DegBvjl9WZvhiXeoh
	 CxQr5JLmneDNJohQM7h8Xuw7JudISW41BEGHPJ7jPjpIrkRr/BgvaCR703bI3ipb+KfXb
	 6b11S8Dfy4jxpJ0SBr6KRfqzKG33hv+3lPKY2kBByIK0MFWby5YAQTF0DAqbV4M5s1lDw
	 j2fpN/i1hr3LYJQV1Ckx+H91So6hdwWtzAidD18btZWaSbXj2edZ7xHFaHxNwtyTRBwU7
	 sqspZZhYR6WxH2wD8cv3Ktg89jrJZdjANHhQ6Tw79gtt9FaQ8j5kydPIAkCh8eq0+QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
	b=Yup3YekvBpe7XTI93k7Wg9F8/vPvg0+6abNVUCgA1Hs44ZWKGjU819rG98P6nbCUrDsZ
	 u9e7BZh+YeFrZrqCyTyS13TUVH4wyJ2l0+sR7YAOiTV/h7t6o58rFFpO7eggJOsdaUHr1
	 1dla62OgQMCeooiO8AVjDL4PvoTCtqXG+xi5rw4jhzqRP1Ja1APjspj+L9VdIHEgrGK0J
	 pnVA9Mo56rKwG+dj/iuvPIhnVGA0XQERKqg7lQsNHx2rj9XV76VH9s/Fo2wqjKClDnShB
	 z92BeuN52cRnCvtglLscTvsluulBNZrrJmnFg6WszixGP5yfw3VYTbqLdq0B+PdptZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=flVtUVIr;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C25606A320
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 23:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C25606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=flVtUVIr
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866154e7ca4so42515a34.0
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 15:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463133; x=1798067933; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
        b=flVtUVIrPHAiVfM9zyYt8AZKHC/7yKE6+6hnVPAsUDNHRz0JG3mkanIrqM5U1JrjZv
         LADxGOrbQdvCzSBcA/q0vxuYc+cRy2LK0gPfU5GXj2WVHM66B2SFe2Ja5Yi2jjt2Ubaf
         nUTE7nfR8ylc6dlbUODpcPyNlFyzb/IiOmHws=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463133; x=1798067933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
        b=iY1N1YUOGz4N1kTbewB7yj4iezi3yXFZr/w4gX1R9sp70T6YDqrdN7zsMbxQPHTKwi
         /5Jt2obb8WZD6qcyruVMu+BKF2BuT0ft/lFMujLY+EaSdV01rOzl5rqqiuF2hn2eRRyT
         HNIS7MMD8jq8recvr3wxxpZ+2JyNidpdhKSIrYK3FmD3esBXNuWjxieeKXTxRcDKoGss
         8TWLTdVvGB4HxMLzpEzrTydL/XTBlIzDhL1w0OD4/kO2M4aFGlpfZZcdsH6IZUK15NSK
         tEbn93W6bp295FFLlBi7ECyl5QTbl+KN6f7CBKFEYo2aQsA5dXsVnw8VSFcA0Th3eB+Z
         LYAg==
X-Gm-Message-State: AB4q+uHcI9SYTSEZ2Vhc1QKugzvTdSQg1WCdxT9Wu7BIAP8I7j43njzS
	8gHEeTt8gkp/ZhEGn+prUoY13NK3hHUsGzPTMNupaAAitJM3gdLnja01u0pOEmQhbhc=
X-Gm-Gg: AZFdTZdnfe/1a3psfwlmUirVDsBQ/9q96YAwPBZzpKAlWUMRPeVzEr1ZqfQU2Xmyglf
	K2HMkk0At7LDRwhZOYlat6Q/voe2T2T8TX864/UGWIYWtvSXs6n0Kb68+xg0nhESjH9rfq8LpwZ
	EY9gotvq5rU2oYyJzzpWCgQxrIIrA4K2YzDvJ0yQlU2gYRvW0I8au3Ct0NSBcvjNgB3Wckjb4ND
	WuFd6OpDfEt1CWxAJWRx5Dpf8idyfbYdcZUaPAwQ7neSKwX2dMXWVSDpp5U2US00UdxWFZ2abhe
	pWkbkVrvxL16aTAhfQW1xwU7atrxbb8olDlkvB87xIeJp2p/JJCaFyxVpRGtRaIxXGPye6bo8/7
	2LMUvZWkl1uNR5ppgMC3u5ZApum2hdkdTHH1JqodTHZ1qIDi9/Z4HOsg5VWXOslnCo7DlH0BCqp
	rI9pwKkQmzuY/HYYGrNp/nFE872sDxrydgA0eXEij/NseiZxcu4TkT/GZ7cjaW+jkDgibcELsY3
	PKB4x4LGjSd7OOM7BTGpBTaA//eRpn+Hf1fhv7pHdTey8/PHz/d2uiqFLt7fUInWPFjQSvPA9YU
	AEjbG5MxRzNluXeDqRiIJpz0YahdDlVkA+6aUOFd4CWaQWEwMFPVbQvJBZsg
X-Received: by 2002:a05:6830:4387:b0:804:d4b0:a36 with SMTP id 46e09a7af769-8663043d6femr109986a34.27.1797463133500;
        Wed, 16 Dec 2026 15:18:53 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm7231685a34.12.2026.12.16.15.18.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:18:53 -0800 (PST)
Message-ID: <890c63a0-1bba-4b2e-8a37-fe3e015a42fd@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:18:50 -0700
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:37, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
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



