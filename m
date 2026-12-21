Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893588;
	b=xH1SI/w3x9HcrlcFcOsmNkhPTecsF655dR/1QAwoeGpMQCowSkbTr2zPlX+4y5yMj0ls
	 I5YPKWu9Hk27qmkQ3obuFUZVn7CdK4PNh75DjgLgwLTZCh0jk8taEEC+v7ynMhO47R86/
	 KBmcu6s+a1V/rvzOb2tSWBmdb0CyY8gjjt/WJc/c5z6rv3vr0L71FguxIOFf43bhjDaK4
	 /5QRLFZYixBShX94RaSCxUVVV37+oy15KrS5vaehyOa0bTgNhEUjZ1+baD/7HOpq/6Kqg
	 d/Hr0JS9KsQXR/E2ox13sFdKZDL+8bNKI3HI0YQQqX6ygJ81/0zAPZCefhyNfHc5nGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
	b=Az4EY+Szr+INIrjd/W4XufbYuQF0rce40rxI1nVw5TT3TdlEnxIPf0TnNDK1+dWmq3i3
	 Mfye6A5UmpGeP+alqLMktQZyqKpRq35LMdgxE56MVTZJrupYhqTpBwKIsTk6iXSdD10Ke
	 Ux+uTTWdrQ3fs22PgJkDl9vq3ry1aRTKRal1Xf1b/XBNelQ0MpHOk/zeVz62rlIOu7jE9
	 bmSBdQKMnp51iFuxsJkSZHluHyHAAYTMFi0Nts2dc2iP1bAra2o0ryn2/5R8tHTwy088d
	 mdNxqLx6GZkb1Mi2VYH7dJQec0cL+u7P6R66P4OGmgAdjMRQplHkgEvuV6PdPQAiU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJeXN6Dz;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050DD606A336
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 22:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 050DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJeXN6Dz
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so294810c88.1
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 14:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893587; x=1798498387; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
        b=eJeXN6DzJXmZM1smwLv1cYfWR4C6l+iILbBOV0GWXmPaAEfkSaDFeuNkJKooGzsHSP
         dWwy3fwg+zsY2X6EyDDnK+7hn3gwArZbu9Af2F6AiI8ZQoqx0pT2CBd/BxDkpvwEToL/
         ct3RxGQXvMq2I5Oslo+AhwPsMlNLoNvBrLd8lJWZbiaIUtJxqzYfXrrYJPNisjCbh6WG
         qBEsCEyOVZEprueA2QNz77trxcXFYWDnR6VIezBk7CaheRfCe9epTPtpXFyHd8kjzpjX
         PMfa6pZVcZ+bBXA7L3KNJvZ9KZZy7En3mXogHLZepn52ZIfWEI+Li/KnGJp15Ofjvga1
         4Atw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893587; x=1798498387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
        b=0G07uKfhxi0w1Iob+06XaTnKrab6GBaZiOdGEiMhH8eJTXADn5a3LQjwXqP+s2NTOv
         0jyOoscIaRUEBLW+zlR27rO8mszKatthwcai50gdztNsyquy/O+RvL7Mm0P4PWDzyZmW
         BsTzbExkUGswdTwGYa5K3bPMS4d4J9wXLwtRHA0VJKqRmrKoOjxxB+4h1/fD5aVufFXc
         ErRCbeYf4GqvJY0FTDpYPuBnvx56pbviGsLQsQC/XJoBUSMOogAqiEKn09XwLUkyHlqe
         bEsYk/64QPhjI/B7jGAeat2qXB4iKiQcso0Cmf4zY4OfIihOJSGJ21qmuuDcmVpWfVie
         II3A==
X-Gm-Message-State: AB4q+uFCgC+yjhmFNjSHO7fPaHJfF5Aw3sEoxn3bPsro3JZH1XpBdYPq
	ATpZX5e3zjAXIPE//FIKH/GvjpHPaEjysB0Z0Lu7rnBo1YIGoRnalQas
X-Gm-Gg: AZFdTZfMClgOPI8bnqg/RvmcqeJQiXbsugyW8eWEaUayVm774pmj7gyfY6+llYpMNsi
	i5ZKNFAGplMFltnTxWd53XvY1XUNE5bzxY5Onj4qmAgPQ4x9+cWFweM3xOvLsQT57gDC5SWKCDP
	qXFx2DRvo0H1R/WJworPCCImYgv6CA403CuL7eZNReYxT2GNw0PrHD0rF816rAkCQvYbEQg1a0D
	k7XOYNPWm/R4QqO0fWv6YEBeIB0kB6Eky66+bOTTAjya/nI3VpTFOgxD+VnalIBUaNuJz++zmzI
	0xVly72uTG5R7bm1mdWcujjJH6nEzEEVakpv5I7R0INziYRmeKBxpYO3QULGNeEnGgWq4CM6JOg
	G9G0QSX/AGX+ht5XtHDH1Pp9TI+xoUOu7hD60ENBJDqJ4oZy1tpMHY3I1d9nAcyyruD2B9W6Hv+
	5dtXilXNYO5NWkOJXo5WvBqDMAqH2HBKO7AU7hqHfGC7w/wiSem6mRgPTzoW6zMel5uI70Ez26Y
	18FmI9EwVcgepB2sS+3fmV3GfUuIQ5Ickk1oX2jEjrXpYc5lplUuyKK9fdI0t+izzIviBhCHQ1s
	Z13EmF+feZl9c9sCglHZCoPSiGUtFWcjlC88OvfnaM4wtbaTVjP7VwMVpQ1BE6WLiNDKAE+tTdx
	TDA==
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr42291eec.24.1797893587089;
        Mon, 21 Dec 2026 14:53:07 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm27695256eec.10.2026.12.21.14.53.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:53:05 -0800 (PST)
Message-ID: <770aee70-940e-42a5-8d6f-d5cbffc16169@gmail.com>
Date: Mon, 21 Dec 2026 14:53:04 -0800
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 07:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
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
