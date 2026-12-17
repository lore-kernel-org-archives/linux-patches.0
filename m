Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484322;
	b=nWby5yGamW6c1RrcCiQlu7Bk3t++THqEID6r+I5cWAQn8mRVsPqtchBKzcm+4FnnKSgx
	 9Af+scurt3lvMFj8Nol30F/QUPydl318OBZWBCF1d70ZIy0tpvfZsQTEOwD8lyKZ1F3eC
	 uXX8LIlDioDxyFzGTwMlwjJgeTYSa1JFkLOgyhpptT83ga8KVMqlnx1sHVi9VFyv68zCB
	 t6ogrB3VZ2CtDJsNtMesVTDIZmgHygOqj5TTdnzjCHxY2w9X8nT6jVpyQyw+ms5hmzjb2
	 W8DeNQzeMP6ZFTH2ni8ydxETaIWgWGKyAruhkagEaKnvpLVId2QXjxwkXjdfWjaM2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
	b=JXWUVHcWfpol8yhTUDIMSwGEr3848JesDf5gE4GNn79j5ArNsDlNIpjt01rzNO5R9X73
	 akFpRaz5Of3TlR2IePMwACFnTaKgSSGqPOYembFTDRVWsBCHEAOCtHE+W0agvMSSsiWsZ
	 dtxo+zggePj+FHIDFMVvyA8xVZwvoBFuf9v+UG023Nu4XTc3hab+5pbdX2JeVgye+QGHy
	 6ouCA2pc/b6tL6ggw+iMX8u57XH3lM6jneYZ0Q/GzBVfzvW1LUe5+U0Xobam8u3cG1bnr
	 q24Mn/BdpreeHWzBtLBrNv497zSJubdGyEAsgyoEhIaXMrsFXTU/xI4STwaD59Tpp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=lYrKPFn1;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E004606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 05:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E004606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=lYrKPFn1
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec2361c706so83877f8f.3
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 21:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797484320; x=1798089120; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
        b=lYrKPFn1uK4Vrk1K3Mh/wefqF/bBb1mezfVtj7vA5kqIbnVG45o7lzgSnDp6RKpfl6
         aaXJ4n050qjrPYKWq6yVC0D67w4zV4gzdNKSqPx6maq0+MFWG6wUvNlHkaNejVeqZ5wj
         u13l5DSKkcdmZX0s1kWz+bjcyg3nmHaaZLeh/UaHuPbuAEt7Ljs2i1VxTzh6EKxspYKA
         SncpUjyTYeg//sPTyJ2zb31CCTc0BwCa5XrXx6v7eQSYFbeciS1YmYWlBEX/3U7X8Puw
         ruSLq7Uzzrnd9DhTfPSk4eUI1XapQ7sm3m3P6OyU9kWYmDmBP61OhMN0gpCHpO/RqbF6
         +xbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484320; x=1798089120;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
        b=cF+z4bbsgtLecuAOYE3tB0PzXjLebUk8sVAbNs+SWSLq0ozA+Y2qwBurkdOV5IayGw
         AFjHJYXpjB/JCx518CadOSBuVTl5MuJ7WB93ArFVzBJ36ARcsywxN3W8y5SntypfwNc7
         yvwRONb2L0zdfAhGt4RR6nJOllNXLI16wQtqBGp7IE2qHCtxkHVXxZh4fMPC9ZlfKiNL
         iC5HnEGIumDXh9g+uhB6t9EG9VzSwFjqbySdpFJmeL5jMQNeOsa8dhuD2IUJkCsHfM4l
         gOaNxN8StPCBU2nmBL4iug3zT4QxAYJfb/42BvIWiYakFxYo73XrTGywOSLX5yVnoUWy
         NkVA==
X-Gm-Message-State: AB4q+uGsWswO6vsspnA4M37QAivr68hc90LhBVp81tEgmh+3AWEXc6FK
	8hm9gsECOgwbEsLoDaegt77RmhF06cyVOjdgulpxX+YwgChAhzoKRZc=
X-Gm-Gg: AZFdTZdvC1JIOc8eTi6o1McKCwlpMwVyrsSrm+/3leSGs29HOXBsKIeWY3mnPVk4p+2
	cM6K+4oso86QZgXA5+3vCqvqH0rxa6LdelkqS4JuplbxjSrWyBCop6LYwJzRX3b81ElvwPvxqZm
	s0EN1P0Pdhr1ICO+LqwhyQml4vRNDX1CQSUoQ1QCqYq5odRYwONGx5idRJ1cmFFaFGiHvx5ObV/
	wOlAs3zz6S/AffNptT3k4P8kj6rbOl8bF3PbN0xuJjVdGdQzZN/4jk/u6aTG7w5Cbfhtzk9ewB8
	oiuHJFqaDfSOotrnJ8UeghBFZHTkx6lGQZfir2BS2yOwWxPN+Ik0loIoZn5t+EXvVQuk0uIH7UO
	bUOnFx6RcOhDvtp7auw/4y9LPl8eGnAwUpRk0nouEmXuToLA2aFPUGX5hGiAE4cr6P71n7y/wGT
	K6IEqnugXZiy+XyiALu6LJqau1khqpfDy2Pux3Z7YwMAXEYWZEGRxkXvfxWck5lkZqUIHBSeXGy
	4DLD+kJSnCd1Y0c1rFwMERn4EPMnXmm+W6UtZ4cev9KY9xXhV7yjQI2ht30D/OvmLCDzQUA7GYw
	cPxdNPJz7qTJsC7jsgnkvCOHgkD5IyIQ0QnZoh5FC9D8lNc3f2/sJaKq7QSRNe7FflmSKdh5+nK
	RVrYssWvBg1BJnIY3UMUgXeG2
X-Received: by 2002:a05:600c:3b9e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bd9e1268ebmr11683915e9.31.1797484320156;
        Wed, 16 Dec 2026 21:12:00 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm193023025e9.3.2026.12.16.21.11.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:11:59 -0800 (PST)
Message-ID: <a05a354c-7fc1-4e72-8817-a914bd0dfed0@googlemail.com>
Date: Thu, 17 Dec 2026 06:11:59 +0100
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:42 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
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
