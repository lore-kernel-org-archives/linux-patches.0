Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463088;
	b=pvB5TaHzkV6zva/8bzYBzhYee6du8V+ZNpr1ywZvgBRwiq04mgxNIVX8XjSKS4HNRYOf
	 EMZJxPHR/TgAjlBHfgZ/e/37LA/jMhGapBk3360kau/jwxuIKkdEO51CXGOWJKAfzptJl
	 XKpGOh6j+gA56CT8eiDoLLWfzfeRGuGO/zdX0i6ij7A9rL0jO9L8s6M1C9Pbe9gmroAtP
	 SaaQC3OkBOQtFbuLRS5cK/5vL7B7NsEIsMxaygWwF5DzJjwXZ8O2YcRrvYlQie/wIcxlb
	 fC7aQwzebmbN6Tq5ZD19PivtlHGCI3Eieji2CFnhyZC8MHsdjL41dziJs/6XASFGmjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
	b=ngAFOgswm9Dmuj5XStkRQ2pU9cJqViRY+cRIaEFMOPC+YdObj7t2yGGwoKmA39i89Sk4
	 ELGduwmELjipEUlr8CTo5TGyvdAP7OFjqqOpQ1mE8+DpKJX+zzaI4ijHGNM4+1eyikqSH
	 vLPNlqz0goAR7wCf+UgsjhlP3EWV3g/RFvMF6DQ276XO+WZYf3hP+n3JemHib+ojfqZF1
	 QEtXv2Zhd6wqzOrlJvGTdEidaVAWa1uWvxUVAGH6Vx21OWLp70L9M6qdWIyrv+IoSy/zx
	 Jz5lIFgwN3eN0ndQKouc6EG6H8C5SGc2fjkeKVOKqR53WQL8ev/WuTj47IU+IZflDGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=U1PeVb+2;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65BE606A326
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 23:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65BE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=U1PeVb+2
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-50bbc4b1832so74079fac.3
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 15:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463085; x=1798067885; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
        b=U1PeVb+2Nqm+iOhpDOmbKvBdkdb2ArNN5reE00IcbkkaEwKWiJ/G7W0R2GvYou1dX0
         SIobPZ5jWvWTgyFF5T+Raarn86MMBAI39oFIOYjVnpX9lJCglWQdhYUDieVVkJrikLfC
         HdXXpMXPxGNNB7ij0cyQnimSpLIL2/P7GLLTU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463085; x=1798067885;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
        b=EdcPYX9PGOTRfOaOZWhKRHsnfw7HHDEuXdFFHWFzn0kglnmhjrMlIPWMykc0U7jNZU
         0uVXkLaODGDkX4fnv/toe+Mvfn9ExgGHYQAIZFqhWMAG4WFZCp9lsIVta9uaYVDHJEG5
         E0YCx2DOU8EXpfg7ydXSAAoGo9mD6VpYOepjHUHD0qDGYvD1RViFlIxx9l6z0vxFVUYM
         NiG3h41TEJqBRAC6QG7VnXbQZyrd5qoIe81t1Dya8IfQbmlZZZj3BeQ22uCG8lQfNqFk
         q714Ud5d2VCVCQAEJP228GEv1GtWOZVX6NKI/n2Xl0/+WI8yncdK4nnqw0LZZAw9N0ME
         Ut2A==
X-Gm-Message-State: AB4q+uF+Yec6+wm2UXDvLLQrI9uOqgNts/IclYahvW2yDWQoA5T9ZQyy
	Yvjna7at/6OTdlggEgEokZHh4oWVj246Ij/ZrA4ufi/7rs/DlC0mfkp4SPImLrhMYA4=
X-Gm-Gg: AZFdTZds3MLvIn7R7XdtJi/bxtO6ziDSEYfB/6ltse2efJdEYPxWA0aTgu0hfoan5sa
	KXrVYIFFcDHpJx4MgMh4OD6YGpmcNxoUqjfl420jJpb6j4yd0D54czdA5nFGiSRv8ppDCAd7nRh
	qXT4wulkbVVize2wfPgNT1JWviAAybMIlLsby3JnV+mcjx0yNDIPgFzbzFmoS2lYBuSgII2lhju
	j6ae90lyMv2ITwriVdTJnF8lLWOMRbRk8KkYEnp1JfXAIzDEB/DILAiTScl4ta4mJWMb8kViwp+
	20ViCHcdQQ3Nscx1E1z37XLP7XZCD9M5XT6yPJsK5QYJOy5NazSMdc5040TRDZST5okpdP6mosE
	Q21fH4XFvLl8TGASuwguPnxLejeibaoLR2jCRp0LJmfbnOxS0F/5qejNQK2E3NiyNujhOVxjdaa
	rattWsyEtWElcfeHAaTLIsY3SpQUD4xBKegpRH3CNuKOIXGZpZYr8nPW68q3uTR6+NtGv+p5+Hm
	Kc+LURd0De3enL67QULPfZdTMyP/S/EQbh0YF6kZ1MBnVPtrYSO6kooB4+yOvarFecamFxNCtJo
	cKhFobchTApEdyewQcp3ffPCMZf6B6SZbIArQd+D+zrkzIa6FGbBSTCy1kwx
X-Received: by 2002:a05:6808:6410:b0:4f3:e98f:fa26 with SMTP id 5614622812f47-581f2227c8fmr4292867b6e.58.1797463085634;
        Wed, 16 Dec 2026 15:18:05 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5362573b6e.12.2026.12.16.15.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:18:04 -0800 (PST)
Message-ID: <e5643c1a-d66a-4fcc-96ca-81e695696f2e@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:18:02 -0700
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:35, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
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
