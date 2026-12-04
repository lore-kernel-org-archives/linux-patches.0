Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411514;
	b=WUDrUfQNAvt6eK4JUegrUwsMXW9xMVACbvbpbLufleqarHEyb0fr4HUeXfbbKHqimFo2
	 h78SOXCfO3l0lfI6M4l3Cv3MMBxmN/WLqnoQSW2dlGtTA+lzJ3TXY37GIbQEsPMqubLVl
	 dNx3CIhAJsuELA47BBnnLV09K0PgE/BVpCXBdiCa0y4RuPQnP9Iv8+KhCQYB6xZGYyDdy
	 FVV25MpU/bRxFuMZatbHf4xYG+b91sdtl3zhyoowR2xt0Cx9gOa2arMki2xYyTYhQN6bI
	 HT3jHoxJFI0SbEbQQOhdGJ8GiJr/td2D0ACO6U2JpKqxtd3ygtYx1mZK9CQ5EhIPfHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
	b=5jFXXW3Li/awmYmc4hhPrIzPZP4XbKbiH515L4TsjCpvhkKY3VtAPupHe8fvi6xb1zjS
	 /E6v8oUc85JYL7gs9755xZdNR1fnXE0OuAZlQGCTphaWLquB/VFEWN+1O2MblESRIdk6j
	 uv+8JqlBrVB5crgrycG7juDJHNH3Y6IBibnVoRFCnanUlVr3fzjvpGHwhUreX51+yGQb6
	 dHUdnvPxNHnyZWIE48OKsvKBmrUHIhOTAopbQZ4V8Gxqips6YCunzwNe4BpRN7N7N8td8
	 eDoNIZ3hG31QUKI3OZ2ddbt5dX/qSKoRDMtTvJSdbQdP289Ksm9npGBaJbt0+bdP/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=wOFpyde3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D614606A322
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 19:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D614606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=wOFpyde3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso11842255e9.1
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 11:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796411513; x=1797016313; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
        b=wOFpyde3u9pGAyEVIVwllGpXyn6yBXjHrYg45PiNF+genlO3pFcRKka62UWbOvBTSf
         wk7oZorJvDFIy7+yBzYMzW1OjRQMXMYax8VhHb1a634fbXxsX3XEz12G2aZ8y/X/TyLp
         tVK7NtIhm6Hsj+VIv2766JKq5kplMLjdbZm1UFWF3Ao6gvRoc20vD5ynFd0++baii/zh
         3q9PDU1fqGK74D2yUewlvae7Ypa1TXfraWEmAHHEFG3fROHGFDAvXbPaQDkLuVldf16c
         4dAT64QhND9W3Nj9yPqha+6ThN90tiSPvDXTcbspxe8fixjsz6xBZzAoTxhXnkhfR5DK
         63Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411513; x=1797016313;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
        b=zQMlBBk4CC/71wZc/WnR0AP2GhzmQbOOPv4Nf5ey8pNBubMqE+b2+iXGsCFoam8Ti+
         BUVDD56LNxlCxn5BwK5Cbipik377cc4LEASsfavnFosw3mYJaNxMv2H7Sx0ZAdZEk5tY
         bdc+QagY9knGUYOr65O62TzfHKRnuHjnGnAnpJlWjhuf7DiKTfFOaFCOZ0R1x6QyYAf+
         vrD6CSbPHcGSKsYi5drzFxr2/56vCCl/ZJp+7BQypqjgaTtYGgBUxjhdF+4AXOjeuZSh
         pfZqv6k5ji16l3EHnXIq+/poVWuCkIrX0C8VwhJQa+sIdBJKSWN1YxqrL0Rja6nqU161
         qAwg==
X-Gm-Message-State: APuU4Z8wwjaNrWcsTW31lskFSt16Qw0ScTynSmpPRibEarWrNRUXskY4
	/YYW/oV+vE9vR68z2P9r74ZvBtXYthe4EV4NYStVDRqVwpqr6APavUg=
X-Gm-Gg: AZFdTZdhITpkmfIOB7BgyNWUXjOwe039xpIgksTTNvZT6H+KXkRZE+bPsVIR2kuAFXl
	HiJetou+jYNqm/bWCvC06Ble+I/5m1mprCXvWUese31pe2geTwVJq7yOpXinCgo/2bp2GstTbfy
	j7ECg19IRsbD+YJk8AoBCyZk7jCttms6GlyKljIwP2Nf9D+V2cdxU+ZLnJyA9y/s1lEKVL9M4bt
	XNx/8BAEyTwDG71BHTtY9DthzI+lImWjFBEVkJo1fUanaoIdA2pgqjYHMcV51R6hsuc/FL2/+9K
	Zg0bFlnQpEKln2PzmgF/cDy76hxtCesKLHkq/8FVxEg3Y5/aSQYhKaYdAUwFYoUQ9cY9C9UjHHn
	C0sPG9y6Ghu/oW52dlrTHZer8sO0m2YW40beNvN1eOG9zpccKCaoR8pjCDf350jFQdFXJx/LZFY
	HA4djkfgu4Y2R76ZwnrDUs7nODAm23WRkX6D30LAtcSRJTHTdXn4nMq5VLkSuIVzCBKY3UYCJ8A
	cUM06FrAZMN6qo7TYJdVquPIPRfdUtqQD/k3FOAeqvs7TI0uUqXyFsdjetxS6N2K3KCCgJyri27
	yoVLrqw1rvdNribe2dXNapUZOQEg5qnvwS+oX+4S3JzSdzPNcBfwo+tJ7zCTjPsyW+h9DAYml5q
	5cR06
X-Received: by 2002:a05:600c:6219:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bbeb6fced4mr57528045e9.1.1796411512881;
        Fri, 04 Dec 2026 11:11:52 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm184488715e9.3.2026.12.04.11.11.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:11:52 -0800 (PST)
Message-ID: <b74874e2-55a0-45a7-8e8d-9c3452c58068@googlemail.com>
Date: Fri, 4 Dec 2026 20:11:51 +0100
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:58 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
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
