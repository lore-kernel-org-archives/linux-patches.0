Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460882;
	b=JhowL0NglAvAO35B1+PamQpC2FCVBQ/ft0NTNVdQu4HpVDEo023bzh21suW8LT63w/rb
	 l903/OUTY6dlpa6EKeEmUNAwHQeHh25hB14HGEXoLxmFB2ql7uZdAjLNws5QMr+0i95of
	 oRL+Qo6KgxrwwNuqBLq7MkIY7QBYSNPtyd2ThGgqPIqa/Uqukg+2N0u5mfwCV09YdUX39
	 Emh2X/zNeRggIyM9RxvgE/DAWyRir9ZuFYhAlsP9A55+BU0jmczyjR/IA1tZi/gS1PJlc
	 zXFCTvZ6XZVG9vHG2X03beI+VegaQPYY8NIaT84zSIJNFgidPUyRVKP4ByL5Sy+BCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
	b=mkPJJQZEFr1d5f/pRRUTmUAqx34fiqJdBf4EgKo8HoZ/NrnxiEE7q2kCYNTQXLxpH+uC
	 uWU8XNQvZXS1DACfWNej0YaxFbNsLgJZ3eDopQE3KAe2bLW56psf4dzxIYisgOjyx6KND
	 DnHJUtwHh1HLbuBlUSRmxOkImDlBp+cxmAJduv5zmC6t0qUppn72Yde5NiYm+kdZrLDZe
	 QTVXCBkuL+nukPaAHW4VzDohhVR7gfcKgJNE4rTTFK3t/2JrjZLYoRj9wVEHfd+V7Ewb+
	 OhDfeKK+cwE2H7IwvZiGH8zG8lBP0ZldtM8eB0yo7UEg6B/KSQI3wBoPQZGyyDeUR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3K+7R5B;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6E1606A321
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 22:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6E1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3K+7R5B
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56031b4d70eso1463901cf.1
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 14:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460881; x=1798065681; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
        b=Y3K+7R5BV7M0jlV5CgTaPE4scErzbRiH1NZoZng/4QVG1JD/ii8DNp9x8/0emQ/QWL
         +Wh8YqApBuSdNyPDjzNgfH9BU3fRP/U7cy7xZEsJv3DRvXkxm2jEvV9+gEOXCyu5YjBt
         9S/6SwWMwFxYIRvSA8JJn/L8XWozmVYdlJKqhz0dwJU5NrrqiwBtVOYD0005E54jjyWg
         xTCWBtcE+aUpcMLHmcL64Udy8vxRrhhNZEirH3ZRlT3wApYhLF/l3P1t/K7g3XU5a8pn
         QZRqvGkUWS7Fnz/BRchZ0okHINXfnKfxr+C5odb5VDxNBzQo8wJGB2C8ibMk6unCmeE8
         Nc+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460881; x=1798065681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
        b=hn450QAovZ3hnxYOmkWJG5Ncql0Y0vgWABdxqlccoD7JZfM4H6a99nUrWrpORA6z6T
         84lETo6ZhTD9WrgxWVNxtcnpay5E4DHFo2Fcppse8pBi6embF8uOmwCSaI3/S3GdSzpL
         +szdd6NAdD27or+8UBG9d2QghJKt9hafroiBkgAHSPQd5fdfSJJPFfs4pkfIOVvOQQiG
         lmoCTGA3058Fk7KbslqdGW7s6m+SeSRCtYoeUMdFo0/5TSzl4vtBxK8OXQ6RQF3ELRZg
         tJATO12SipUZiQgye5U29Ksj2YDer+ftstW2Ysrq5L20ez9SEdGCzXY3ahZW+GNd1zPI
         VtgA==
X-Gm-Message-State: AB4q+uFBKj2+Ldv3DgMISzowq98NP5+/5cc/cu9A/M1bRo+kExCi/GWg
	QF6wx9mZ16iSZ17dS+ezLHQ+SPHUXm4Hn0Z/wo58xuq2ryx2U1x+LDg2
X-Gm-Gg: AZFdTZeLabQZyCBhKKsu+9WABh37p2HcAPAHYAfk24ZzTFoe7F2ejCVQhwUwDzFxwh1
	F9XrkSofAFIrYrpDSlnrcfeGhzHlj8oXefOcGxjjhsqbvL8pvMRAEhGxsXZ7RgzIBw/bfdnsGB9
	Uh+H57U2GX4jUr1deBGQn60QwVfEDVOnSNOg2SzBy8q1BTaM3zz2i49KJN3RqSbwQ9OTcKhR48Z
	rwAMi6sykpbMRAHpuEW8Z7iC+2kowcEQdZtSiyR12yYEqUoaGuZk+xHjHxob1nx4WV3MSmGLx2a
	TaKa0hgIyxB9GUxxbpTCPkRlgUx7u0ZnjEYQLuAQHuP9f8YoCv5mR/2rTuWuIPohzjCPjCLPb65
	NBG8HCE1wPgfFasflYbWHMN55xAKWhdM3ce3VCSb2F7Lig1wQgvKeqVQn2QFnSCVVJZE/ciOU1p
	iu3IXnia5X9Cyt0FqFcDfxMfD8Y5iyznh+qTNJK8dYNQpAuxri+xsPvZPCNbCKTmKAFDJbr8a4l
	g/qfpOOdC53MQovAXLtP9vzQJ6c4rOSfk/4eygPwccXKRcqcWkrspiWOWd9CKIdU0HGqyelMvWO
	i407z6N22+kUi9L2kIZQL/+BYo59mzRpSyVmhrzGTOhgZYNspmXChulQWYIcFeFTKZbrwK9WgyZ
	cOQ==
X-Received: by 2002:ac8:5a42:0:b0:55e:afd7:a73b with SMTP id d75a77b69052e-5603fe1f92fmr59066611cf.21.1797460880433;
        Wed, 16 Dec 2026 14:41:20 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ccc85sm30181921cf.24.2026.12.16.14.41.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 14:41:19 -0800 (PST)
Message-ID: <7cd4b300-8302-4a41-97f4-b05afa9f8e35@gmail.com>
Date: Wed, 16 Dec 2026 14:41:15 -0800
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145245.998752809@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:44, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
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
