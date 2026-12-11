Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022815;
	b=cTvvCttTmbSrI5pkuknRuMvf3lSv/98izkZUp2DiOu5+QTgrvGA7tSIUEvbqC+dAS9HW
	 8a/9wjb+gzcNkEfMJGRnh0um/Eifvza9cAng7gLePjfGokkkbLAY5I+KjEad2QsgNETyh
	 0M63QOLrtiim4O3h/Um1M6t74EX6Az62B40gadOSAMt9m8t6KJv5+l4283xu5PhySBDaj
	 Xkwz6XfBSEhfNV4Mh5k3DhwjYA9P0HCa5sO+5u7JjsIz8WAn4a6NO3Pqjc3F3J+xsibRZ
	 sOHdrexZiIrhjbrjbSMvCaLOzt3tHNYNjlKVXvpOX+0SS4NcobBSGGgCJ/c/sRdSFzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
	b=05RNrUO9UbJEy3eGD4Lym3wG0iswautTQw/8b6JDZVjO1WJMuq0ykyH7x6tNqdN7HuiR
	 wS+D40siwKDz0sGbv0l1lmXPPnjv1uI8PLMj9GpHkPfnClX3mp9eXvVsXN05uMJkuo/O2
	 7E/AjRqn9+YhPGsbYQWeq7NhHfdYVQNhCcvwXw9jQaqp+/1uw7KzAGPlKVgzLzi2pbSLu
	 Z41X+8gNJGyrQZoDDxq8KUMaWKYqVfQrEO+kbKLouohU+vQSUlCpYER/wwyQEKWeD3YzR
	 R9T0Src7iCHuCy+w0Nmrj/G5Ws+CQR+aMfojgIqKKjACYdJFcbitkUpvRa6UvTCH6vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sy/gDu+H";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA58D606A32F
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA58D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sy/gDu+H
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d2d380f6aso11897051cf.2
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 13:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022814; x=1797627614; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=sy/gDu+H8JB2ltKQy8AU8OwhIcmASms2hOAdF08SDG6XpNx720+Pejukwm4vx1cldK
         3pkfmi0hCEf6hCx81ktdDU/zShiQI5CQhX5cCJzjAc7/TF2fQzWR+m3nXIwNax3tL4tB
         +fQqC09N1ft+avgWnIhVl0ZzVBpPrSb+E95rCX0t3vv8ysXZglaLN10lSjE41XWwRWq3
         WWXlYiXLKtxPiJeVyENssqEPAcK8Yg7enuBMDNHWHlpqoPXbdlGNgtPj2LXGd9XYZr0m
         VSFNjUKwlg4/OhE0sor20ZQeTbeCd/lpNkr9pSxxT/zh52CYGseyjw0vbfl3TnhZwLwL
         /F+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022814; x=1797627614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=eOPO4D3WCJjtUniwxarQYR5NJ5f0DrLSK4p/EDKrbr6qnjiAKU/0cAEXlJ9PzIp6pp
         CXwwDHBdclR7GTyOHsc+xxDjdg+s5xjbNSyWEEcGQm/DWKz/uwCR3js6oGZQh6AdrVsL
         3RDun4a26tcyS/pildJRMpSOfOb285p01Ynp2G0BRbd8I7tCqapblBLYi6w31wMGrOsP
         UNbGfbECTmWSwwkJXDIdRYJgrnAfshPe02sKvyrMDzxEyIh2WIIhD3kmEdkanBnmPwgt
         WquroNoaxsHsi/Y5rw+h4Cc+1K+VKvnpEvzU0ihr/wj1gScsQIWWjIBt7KIiHlGES1jS
         gDGQ==
X-Gm-Message-State: APuU4Z+zwTljqi9QvYwaJCUbXg64jxPh1ROBi7j9eO4EfzusF8XXUTFS
	Dcp/WwCeClJii5W++BoUnsupkFw7V+MIwclarfp/UV3pZl3ncCXIC25w
X-Gm-Gg: AZFdTZcjX9D6cCEienATWuoXvcMehvbiCkm0tBOk3iwbWPBYTPosCsWXp1WCAIWEDAr
	AVP7LnlpxRdM1oy77EK3DkpDlt4CrPFP0SPNd9dtQ09/3TkMXDzBEWJI02lwH9+Ynh4XgzznrGU
	KwNUR6JTyeRs5VHVEODPfcAScyTlhQGuxRbL4egfnWC51GmQexxW+FRgNdpbVyxQ1oTZ12YmN0P
	tb+eBt+1L2/eHGopwOlcpxKh/UlQyVh7D68aM7kgmW+qtzsonriTA8oYx7vH76DVmoKoYzvnVZc
	yCxS7IQS+s/W8Wdl/+Sb7M1O5gf0Wz/dQZ323dOUHp1ldFNh0qUYZeJCpdcl4AD5I57lGRAH4D2
	q5ThVtHlzYT6foFAXKyljRsAH0ANCcMW2GxRb9uZR4G9KCKNHiyHEPxoy59g8aWXOk+z/6bZXq5
	Rtdl8H9vsgPvg3uEjOJ8J4EfJM8YB/lkC4q0wwAGs8KgXKjm+mjUPcryzlP9p5UHOXDrhxJRHZW
	m3DayT8ZEwmVadoweeawhuJYaQIGearGHLGuPbOGMc2UJHAoZYrmihEtjoGtrV3teCKU5Hv2jK1
	Ui6XrZIFHouJOpJLULfGBOeac1T8qYE5u75ZxZqlRDOduXC2r9ce2O5I
X-Received: by 2002:a05:622a:507:b0:536:7bde:d29e with SMTP id d75a77b69052e-55e99114d0emr66487941cf.35.1797022813532;
        Fri, 11 Dec 2026 13:00:13 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a776d2esm24639461cf.20.2026.12.11.13.00.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:00:12 -0800 (PST)
Message-ID: <470b11b2-539f-47af-bdd4-6a7b770f55c7@gmail.com>
Date: Fri, 11 Dec 2026 13:00:09 -0800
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc2.gz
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
