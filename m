Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397115;
	b=0VRuJnL3jRw7O18JFM2v4Wtyuv1HHs5kN+NRHsPB+nnepNYlG/a1+O6P45v6JAvybt6F
	 ewDb2NYtYRqFvoTDhpX9Ika1qgObv3oHl9ntdZPtQNp/a5w+cKZbabfJOZKGW7yIdmq1C
	 aK+tQvtfGgn2UF14hGnMg3da0gN1HBRqdXIff/NiMhvc28gp/VY29K+LBXuHG2gKTEFyg
	 QWsiaktv4jH4uMlPQEomUNlquUSZqGTjiEKD86CTmPzmL8KCPRdCUI6OIBKobBBmAt/Y0
	 5IpuGibPqvYY1o9xng4WXk8shyl9I++M865wRtKnhdndgWbRuTvXiquLmbLOptOaY+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
	b=5fVNlrhoJDNj6f6T99gkPt+lJo5b+b64nVfvc7vpq3gNRF8Gc1NbB9pGZQwX8BgHp6Lb
	 qxz4+P06GIsYExX3wmFymuM0FBW9JWD6aZBKc0rAfk7n2KA84iYE2nEGWX/W8W576boF2
	 7fS/fNVc2vQnHvtOXjf4CdHW8KGMV5eis/hpyqB3WM8axnowlf/Cn3gSMpbm663x+ILt6
	 OxplV1OBNpV9Wl6gs8zR5Qrp2LzlKHt6DA02rCVQkIgnvtcL6wumsuTIdvl3ZmlM2oDJe
	 f7n8l+pvQ1qmlGhE/+kDknuycfJnQl87qrCsYIPGeiJzGXV11z3xHYBZ/rexAvIJVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=STT29v4w;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED23B606A32C
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 15:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED23B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=STT29v4w
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so499815f8f.3
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 07:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796397113; x=1797001913; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
        b=STT29v4wvLQKOp3Fq3/tm+zTPm3lws5WADQafv6rLP2eblACogHOsZ1UIplqZWjFZI
         95UODpq5nVNFjcCWCV8AM2afAG4Op+tI5MV5B1g4RuS6fvQ/kC+7zQKwghDR/0iGcwIJ
         6Nw5sqGASsLxFJbZlo6fK4gCD65hXDm0Cq9bCH7MMt060dF6RqpYCXFRRQ03BuUzLmlU
         if64iOqze3E9qBFtICvBin+/sEnaUlX767F86GPAMIlyZVxgP2PB46pul7znS5a5cBdV
         601w+8tFqLLy9Fk354MupzziwLPUKXffERWZPZAZExfePlJcuMJyhUiT2r69PdgoTybn
         eTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397113; x=1797001913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
        b=q1GwxCsGCQ7lzx8Esba3GKuOIT2xpOdKTTzttxrNNwDT1Yc9BYhWY3sE7JpKlE6sdJ
         vz9N+SE4+6rChLGweSYY6TsX1AwOx0w4MHhsWO/Vmas7UvAYFGSOIB9RlEIEu19cEBAI
         aAXsYNVESz7VMlUf6vs4zzi/vnbEHuPpoDViKeilR+7b16UlAzlNRhOs+1J56OA/f/W8
         TsVFqKPkUumg8R2TVAf6xb3E4rpC65UTf04PrJ1vkHjDLBSFg7JeIPglYbDWKdUfIzvd
         YKwSjLTq8q6e5BPih14W43CNcf8PsDxKHhPfuZQb0IMFx1bNDHzGQXV49heth+K3CnJm
         MhrQ==
X-Gm-Message-State: AB4q+uHccYuPs4z1Bnuerkh+1rSOHQGiW4J0fA+t06AR3giqgrhIW8qH
	cN9O/dICo0t63BgNppD6rBY/NCueSIt0VxJpyAR+3UQY2YJ6Do698Pc=
X-Gm-Gg: AZFdTZcDtRKpBZmBOUSM8g12YhgyE867/uvWZ8c70EkHEpKGH61M7Xgr8WtV3s7QgVZ
	DLH/6kV+PAPzYdDpoYOtaWtVJQE2Yu+5z+faCDxlWvArX5Kr4uu8OLI2UxZPYHOZFjSGOqmRqVV
	VLmoPF60mqAxvDp87mteSsImsjrgUqrsLHySKG1yKBPTRRxKL4MxqN76abcPEChhe+PjeaFrZ0E
	4mvtkHSESp002OfIC4G+naF5E/L7h7HUPO/ZONTJyYsqQ7e77jus1Jo91V4En/CN2aPg61jB/z0
	PHl74RuxoQ38tBbv75aP6+H7r/lPYS2TnS1W0eETqjvS+1VB7iPmkMSMd0JRifakP8QKgi6tE4r
	L+n3rKAPZzD11Dxp+Hz4hkGLqUI7VejjkbxWAWRYXcLKumntx6UkFsHo4BF9Dp8LvPoirzp5bWf
	rTZWEBx3/+JFhBzWnHNtyi+O2WNOgW3Qd6jZvoCA6sR7kIx8VmOxqznRfHY4uJqLebQg8rdkILm
	XdvSQ62flSAyw/CC5pivCVuVXs1SXjjl7T9AKax8zX6Im3NHcyRr8FPdcL6xdXyN9EI/pIlV2Aj
	qnDjp8D+BnVdqZTBz4iCr+JKmP02FpyjFkT19RAkhfNYV74FQNounFpCD3vz8A6Aeb4Rs7xt/ZX
	i+dQ=
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr4765857f8f.53.1796397113091;
        Fri, 04 Dec 2026 07:11:53 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm5781821f8f.49.2026.12.04.07.11.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:11:52 -0800 (PST)
Message-ID: <743e1dcf-86ef-4cab-a51e-e266d8a556ee@googlemail.com>
Date: Fri, 4 Dec 2026 16:11:51 +0100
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:52 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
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
