Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479329;
	b=zugyBvrJEvnmishRyQ/5KbIa1pVbQoA58DqDfmPuCms2yf3xrymVZp8irLSwoX/hsEJb
	 sp1GytpobPstPT5vCArC0OIET6YDVS59c/xapYQJV0c7KOAzsBIS5b0e0hgDMn6gwDnPw
	 jHjl7VqRAfuliJynKKpJ3hlCqWW8yVLfc0qNBbin8Qr4UyHhNAxpJraI0grCtXVQsJo+N
	 SZrjqbN4RxC8huATo7jcLgGWfg9f0hQGA0oKnO88Xgz0Wi8IXZx+c4f0MGlzvcs2Vz+6m
	 2pfkIteWplDgIB6gl4lCPmWbi6ixp9ihgn7W8RxFw1RAq+39VulT2Sxc/b9ece4ew1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
	b=TVAIeHngyzuGMZZgVWDj8F12YDAOg7+hTYhF+tyT6DkAJWKgjibdq6YvmuKHPnPGjZM4
	 /uYL5yTwCS4yvd1ZCId2xl/puez2EC2A1ZLHOLEZLFw1Fwa4wdWA/1PjLhkwH0gMvU6ik
	 1+t9GbvXQbEVmR51vM1XnO6ADD2Pnkaaxde4PSx6nlIAiZBQoRsDVurQBFjXSxCviBoQj
	 p3tmxBOdK4CR3E2jLl9OZ2iUN1AUOhcyY+Ne894Xh3Sdkc2+lYe3oV5JUyZZBKglRQYAI
	 lKHf0HbSLFIQINh6ByRtvSli8jiI+uDHhOAk/JpHEoTOLClcrTpEhr0bF3tKINqkBoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=0TGhwjZo;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82199606A321
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 03:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82199606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=0TGhwjZo
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso165543f8f.1
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 19:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797479328; x=1798084128; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
        b=0TGhwjZoxnRNSsrgB1thws1Kz9w9+X0t4UTojNFovLe0nr8rdcq88xuHXnsEV43xWU
         LrvELsbtE11ccb4Bb8VtawHcU6HO8fBxTlWufgaqd8GbWheEHbtuLM9bfxP1ZXOlahYz
         FhPgdk/2mqqKyN4mjASRwPxcSLBed2gG5q2CZlaK3P5OJwkzoMK8DgYpNfULoOO5aRbr
         CnBr/Hwr4vgOQRr2JwxrbRIMoycYI8Z1ww0tSPJ/giwCBoI1iD6i4oZojJkOsU9IT24B
         4hRGh9UCgoRPJar7ySDPRk4s7YUruBKqUV/ORYVMe+EJxld+1CvVPbPtu2D+bkkwSZSO
         pVng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479328; x=1798084128;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
        b=v+xp6OdJJs/7LxhXxHi6qi1Uj4sPxT0dHRLL59dxK5bycferJJEXz1lJirkaNOOYha
         WfkjUP0S+V/zhioyttbyDFihhLYpBvv/HM0BSUkUdKldd4M8aYNW+BvUGjGXfDyF06yr
         DAv3h+nxbN7uUIe+paTIieKSDfeekjpgsB2u8EvbJiiMsoy0cwXwruV8jzJlQf2SgA2r
         aEigpDuwDZS7VxgTSeLlLtUNm6Z2GRCKI1xVhIJ26LGVFKmrv3LoAHvcOXQL/oQpBp6Z
         F4lHFxxfJQiBIuCzEiDtjivEty4wUPYbCO2gQvmiqzcme0pCnoU3KHuW2l9B5XMeWVaG
         vkjA==
X-Gm-Message-State: AB4q+uHEBvoatUSDWQI7m+PDNYaU4Hw02GD8Q34QcsAwHcoy1Jc0ujZ7
	scJ3olfy2NVMQU772/fuv6MQG7vvcvt7iYL7Ugn0O9XsGjiRbodpvW0=
X-Gm-Gg: AZFdTZfZo5/5xJ7ahkqHh/ERht19/VVclVZVVuQdjR5U1HWx4InbaLT4bPBYyvNUcKd
	WfygwrSHJEgaO9J+dcnlc0WZtvlPXS/4Q5nAG3576KmTgvxYtKirjouXFJ0B4TrR5MsR5sPkFLE
	MAyW4d3he/CeiXDRT1z9HMnTI4Qtxdex3CU+tewB7EUhOYEh8HnPilcgqnShFBWHtchXggCPap8
	RNHEtGkivI521ywGdaeGgSi1S2FciCNOpwNO0eQ3VOhf5z7U4Bsiw1umTBHPoveO7z0Ri5cBG4l
	5IqFP8HG8JJ6hceTHpmYjmj0QOPdSs4Q6L7vZMXFewRqMK9web9knG+nlqUoGw42c3itlQ+oX4l
	W2fdrFc89bnxkbIAIP2bQgJQjD9UpEfj9q2SjMCvzMilC+tvIim5y4UMcdx6SBpOZ5ci15VLoCt
	NtG9H6HYcnAdNJodtfIa9s+IUvzqzhkapWx0LObS4gEB1X/cWga1yxqnt/6nZEpYriBH26aGgsD
	JNxw6yVCkr7VYFzPI+RmJrkvSaMlMIBcOkE4yINCCzbWfTXQn5UoaPYIoE7quDv77pW19b0p4Eu
	Ma/oo7dIgpTawOiuAzDl/pl3vqc+zLPnld8JgombRl7RMBMWIyZzduqEe6P4GYR5zPI+l533xa6
	qoE6252s6vNh0K8db24oRa1Nt
X-Received: by 2002:a05:6000:2dc7:b0:4e9:afdd:f87 with SMTP id ffacd0b85a97d-4ec1f679864mr835297f8f.45.1797479327654;
        Wed, 16 Dec 2026 19:48:47 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm11020842f8f.14.2026.12.16.19.48.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 19:48:47 -0800 (PST)
Message-ID: <7b470bbb-be8e-4f14-a2ab-58b422bd0fc6@googlemail.com>
Date: Thu, 17 Dec 2026 04:48:46 +0100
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145245.998752809@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:44 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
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
