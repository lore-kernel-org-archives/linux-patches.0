Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958963;
	b=hexW7A6DS8FYWxTrfb/amerlQgcUlMU9IxuGsNnV3uiNDEgi+sn6asQlYCVz3LHUpCpM
	 ZmFaAz1kwfmTAZJph3Evy9GaHA3etxXaQbD0v0ytJYYDpBDmwji//6m7XFfialM7FH+nV
	 Ch4arbNFdtKravZvNcQlAPpPijkoRdiSlcB+CgW2b658F9awakkErycV6knewf8UKuKgA
	 wRQTA6lu17vdIXF9A+4PbsZT4bhqzPYZZ7ZzblAVhzkl7nJNdkLPY3l6UNeVH5fFZzman
	 8gjIeFABoULQpUEiGfSgMIhv9a2d6uje3c7uGUQYINwA4ZxsR59nODWa+57UmYwm0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
	b=XhO0tc3funeoFHEbH3XtiuDN8YuZuqqC7h5Cpb+mhKu17y5zpk+F0BjL7w26g1nniyEp
	 kyXiNgPXWE0OJxD1yb8VCnNHkJqPNXMvM5C/0grWk66J4QbGIoA3WBW5EGsKpmUekl8NU
	 uMUlrMCNVXXe2a41+WnXRx9ySvVSEGZnv1/VdhO6xwWJOAkEZxebUE0kB0MqrO7rJhJVy
	 H/671F8atYHwUZGyPxHiAe7NLD40F+OGevc6YqjZugHh7jUAasOu9YMlqfyj1HJHVfXHH
	 mhb4wCSUg4EQjAF0AgjpMzVkfLjCp0WqdNMpZL9t8NLO170ff70lDzGk66DhdnIIu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frVbMqrw;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96541606A337
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 17:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96541606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frVbMqrw
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f156ce1844so557019b3a.1
        for <patches@lists.linux.dev>; Tue, 22 Dec 2026 09:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958963; x=1798563763; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
        b=frVbMqrwx8fb7dd0rg4O83f+KwB5i+zyZa1X6GwpbjhfqEuzevGzWkhPLPISW8GatJ
         Dr/xyhJtOT3ObWJ2vJKKK/vcrYIcS+oaopi0yCnxH7ifg+T0vbU851lSEODpcuieyKUN
         MfbsYEPo8zTkwwUa5tU7HIu1ppt3s6LgwDdK6HlubD0rNs01tDqVFSg5Nmol++6HjQ/g
         GmT5H8t3zfi06SpWna1bWTsxhs1dioiVTVeKihoS/tI21K8ZTgBNcT3vRSi+R48QNIP3
         HC5TpoRionO5CRkkofz9PzkiJEMjmD6QSaypJUflBcL/NXdAwsRjdxzcDLrhwetjc6nK
         GW0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958963; x=1798563763;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
        b=lNasLoDir9zzrmzLdColYvdaKKSYcZnM+nVtKdrC8XElJRPFqYNY5hyIk3tXMIi4WV
         zTTP5k3EI1iOqNaMyGTLNDCTZzVB55CNHhXeBPRhKfgPnLLdUAQu4Srcj0JR/cIHCRAS
         sFVxGxkem80Ung/Gw2LO9Ip4cFji9k4t528cxEBRPMZud9XtdjZel4PoNWQ2tdHzdCHc
         AqEKxsofrb2LTQ4B8PfbRFzOFcW4gXgbrLoLZTBkpkbDGu9aKAyyZp6y9ekIjm5zNWWo
         dTXPyxnBMGZWUW2IOzLB76JaKO4D2WikbaMpubChIQUDTWPQo8HnJgj+YpzrkYpI5bUY
         Q22A==
X-Gm-Message-State: AB4q+uG6jsmCXppOxEBts9PkN7hwXqezaGWTJH9NtV9UdY1nDPkyOu5n
	RqjdcfJzqa8wMhY9MKo50RLmG3xP4N141vo/KpDsf+6itmsFx39jCm2S
X-Gm-Gg: AZFdTZdNNTBS7i6zuVu3veWRoXdbcuVj9B9hOhG9OaHEPMDzyDgmCxxSzOLF4dqjAhZ
	OPsYcKecNCyy38N2GI7MSf6CDTesdc6JvUS0J7M9PVctS+J3iFBYSUOqaciDCFRl0cCYCYv41Vo
	cCtwBj+j9Hj5A3yV3bgfU+FErFUm9ZKnTcRWSVvsiAUtoJr4Ta7Zfihn687cnoYOs9x1pojGI7s
	Ezp/AEaqzQRRndrSV4+tgrVgW4Mi6+GRVKFJSRruI1GykrDxW32F9X7x6VXJwPmpFNftqwUF10s
	I9VNg2M9GhlRA/nZ0xxNKlIdv7kTwHY8lu4+rmnCr/PXhWlOfM6JnnbZKZkVQVaqGp50Ebn7pG7
	WR2ysaOawdmOiLSJkB0ww6S7atFwAcFFlTjPu0d8dbaQkef5pDSeRBq7rr3UbabCat+7NKsSdLn
	tQPyNQzKPez2G6nGwvH/aAKHuRV2G4SnRHDqfizojKFu2kw/OslDIJBGlDRwQKzjHHz0wSKUidb
	ZUDhNxJvh/q2a0DRzyn2Pk7IZc+2WKLuCXarqakecXMvZvc5aL3ylRro+YIv+BaGMA8So0R9JRp
	IVnX6iPnZCtgamcDhtXwJtaqqKjSh+iS0n3vuWt8fG2TC5L8kdtdjIlxz+debamVMICO45LNSA1
	ZLw==
X-Received: by 2002:a05:6a00:4396:b0:8f2:3cd9:c30e with SMTP id d2e1a72fcca58-8f274e1df6bmr2088854b3a.45.1797958961369;
        Tue, 22 Dec 2026 09:02:41 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm8684023b3a.3.2026.12.22.09.02.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:02:39 -0800 (PST)
Message-ID: <c35dc3c6-1252-46d0-84df-30b8f052504b@gmail.com>
Date: Tue, 22 Dec 2026 09:02:38 -0800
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
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 07:48, Greg Kroah-Hartman wrote:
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

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
