Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015985;
	b=eHST8bS+clT4PM/3O9zXgz7AGcl0uVHnEkdq0ckHOdUyqbGkPC1Sj8OlIFZaJKEYNUfj
	 OffYlsMZwZFRCdxFxTrLQ2FoxwLx2EvVa2OfDJXYvKXFHLYDcfYi8vCUBnE34+Ep7qMND
	 dOsQtIdSlL2J9O2BOppkLjvlb22yIayZwxKiHc4r6fZbDwRTseeMpnbgISyRwLQnOw+Q7
	 abuBWRJHr43TxeNV5X6nIFymo95LnvXommilgFkK9jwUzcySYMwBKqwmWvmpr+baZQXGQ
	 852LSbX1Wjwv+8G3w1jZn8T6N0JYxOrReEab8gAI8OWuzDyL87qiDXG7Or0aQMFUolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
	b=5qD2MomERSm/nQ87x+ed3MUlTXz0eoJ28kw2j3I0PdocRefWnY0C3tn8Kw73zqJz9wBD
	 Ca5ryButKOZHU4ztChSM4iIIG82gWmgW6OPGPTCCf5Tt+4cEzUbDsfvPmxXz8BmsGddqX
	 5F25ZN41ylr1BIn2ny5uTii7v/OUNC8iYWcX624r8WMH0z/ghiwEMtAVASptdXabk02ld
	 mp0QdpXIYCABlOZgSnUzJbIZZ6mE4wXxAbLdJYJjbjNCX+iVn2MR3syjxrm2ytJ99mIxC
	 OgKDCfBjRlz1cB4+wikaeJNSAFjs7LPK59CEtvS72ZP+K+KxlZ6tUgfsH0rpNgtNK3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ASFLzi37;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A81606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 19:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ASFLzi37
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so952375f8f.0
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 11:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797015983; x=1797620783; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
        b=ASFLzi379iZ9kuLZkkJpOg+MuEZu8pXwx+oEodoHzSJmeN4oeVXLkJCJzoNttWGNoy
         LkkZ+FOhEvGNXkbEbPcEvSN+FS/zMMC8+QSBGJ2NBJebZR/27dKBURukBFoiKvkNd2af
         RU5VP0Zq0ZLZt9XUiyCzEha9TVhPTTYFV/MLjaX/3dhrr1tQLlCUvbUuCi/Y1f3b6x0y
         AcYvMQn/p41DKXx2H2n2Ah/85YN4MBvr/sJAQAafIdbbMdWTH7mIasNitgKxjLpJ+VIh
         ecHGufhX0PW3EgI427lAT9ICWZ9/NzJgOams1y+f+oNnWXRgXBVEoGnFHxg4G1ilPfo0
         K4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015983; x=1797620783;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
        b=TyYeoi8INnW/2NRiFV7ZTdIJIt1ub/Yli1Nud6TPWSAlwy5p6O4pitYk7HLcLY94P2
         LZtGUD6Bzu4OSICTqyPL1/YxSyOURnfGkceIxhMvGg3VvljjomcZKzCiBLiL4K89qOT+
         aVHdeVkAfafRkaDnuXEi7TwZfDvxVkrZrATvvSvBOvFJ0VvPmw9hm57/Dm0UwB7BQYfc
         Puae285DsPgcwMJSoVFuRP+XgowQ1iZ5Jwv7xDOW2rfSzeDKwDNBP+yubq4WtIWBlvoj
         jBtQIcr8b6qGuQihmXUQma+Hw+bHFJJ0gUMXkVJZT1o9mG6uYgjWq7zUfsmRZ/wb64wY
         ESyQ==
X-Gm-Message-State: AB4q+uHvzpDAFca9fFn00ozIMPYjgryht6+8G2YPcWUNKxyzK6/MoRza
	6Qfiv2b8UObkwC5rTILWPHSh/B2yQ8qQ7h+rx0dCGfchvtzpp30sLb0=
X-Gm-Gg: AZFdTZfgTrZbOyL7/YKgcbcnSDI7iSg+uCIwGoMSRFJSj26GxnuJ6jBYbE3NJg8dMK3
	AXzyVq8Wijw6LJMZbIA1AQSBWVkwxUITeUAGgBuuf0KM24PbtkQIkv/Idg3agZteI+OHt8qCRtC
	dahEQQfBFDgF5T6a1lMBDLu2JbXmqEZ7tTeadkezj/qtucowYXyHPt8QsyYNvV5YtSh7/EnJh8a
	rMyTLAjV6hGBxGURtOv7mxRaQd/uLynXsAy+JgQimAbdB+AW6HwH14Xhw6Erm40CDrjbIpmOpBE
	TQjFLHERNMTJPLXrDGrGX7xNLomFWYCPGFjgSEdVtxAtZxWWO2ihMxYMDooQJqegDz1pGz+6z6E
	PA1w9u7j5iVDYH2wApjfz63uHNz5kJSUCxWhJWAI6I92xJEu6zmTaQoOfDh1TYptO4ZVv9UYYaU
	lCNlfhdYrngH1uvd916iWF1AaC0AQ/V2meydRrefYqAlAZF/iAhBcA5PJ1WGbu7Ia/XFy735sbl
	3nh6N6N+zDXPD6Jtwch4w7Ua37P5QfvlnGFqJ86NAkVR7gJs8K2uzFusmqOyP8GTH/vm/s81v8K
	MKLKhbdIuc1cMIYK/5PvXEpBDB29MFVXnwhPccPmFOxnKTzj0/eIjU0Pc+b5x7S/Jw88tBdRROC
	RGjnB
X-Received: by 2002:a05:6000:45ca:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4e33ddecfbfmr4925665f8f.14.1797015982909;
        Fri, 11 Dec 2026 11:06:22 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9596sm7152710f8f.7.2026.12.11.11.06.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:06:22 -0800 (PST)
Message-ID: <6e8c0bb4-4ef5-41c0-9454-6d96a559081d@googlemail.com>
Date: Fri, 11 Dec 2026 20:06:22 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:05 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
