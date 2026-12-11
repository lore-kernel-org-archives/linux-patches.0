Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011143;
	b=ElNqia9ezNHRZZyrvFadnubRcOxd8JJ+R68xxwf7vJNiDQomMQ6h9vBLOOZgNCzsARvE
	 CfDqqCZr5Pr824QZzw127chffh501o2zuLLPk6RtlerQivqgUeKhefMQFQJcrth8EsLmf
	 /uQGtYD+JOI5MDi7f8pEYisGul+A547VEi7sVXF1sNy2+rhDLEbmrxCjljrCOvtf/u7IL
	 8pk2FHrMsRYys8oCL/LotNQ/34ax/4mnL4YS5ORKj0vW4vByj2KwowubfUUD9OB+xCbGT
	 uIgBXToEzWJCYEkfNXdTj9fuy7/YlAm8CLLLxP0mBeO4ZuaczbwQMRwd6R+oxA4vyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
	b=jbAlIrM5QfbuIkuN/LTYafxfu/wHtdej23cjY/IlJvklauqdTvJZXRk8YtVCNZH+BrPJ
	 6X0BIDuFA4Od7ETyLbOjZ1VOi9E+7zE36BlgGb/sVNAph/nYxB4jwrk2TNwoWF7oHKdlP
	 lJKnlWNQw/ZCnWTHntWJQ+5gB0zJDpqmey76D7KPnN6TQa5BQ7598oGhe0lv3cezrafLQ
	 GdNmhU902lJCXOaqHsqEoIU299k+6CZ6qaooiUCeuozTo9MtqHYYxbEBwC3vsl2cEerhk
	 jgYyGQAs36rEyHL3t2y9CbvTC6XwFZLTRCucnbdvTfdLljlFJkAqMvr/OgyPSsajD5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=UZ7ioU6k;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A7A606A327
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 17:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A7A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=UZ7ioU6k
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so626901f8f.2
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 09:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797011141; x=1797615941; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
        b=UZ7ioU6ku+q5tP2O4ZAYfSc+RP4S0ylTK9dKS2di/u4yZnE8sK+Zfuf3m950wrq8G6
         t4Swm0xX7ns+a4ymkltkC+dl+jMX8VyfY+KFnF2miB9jjRpzQclzvGDzrkk4AfH3QxKJ
         OaelfP25OVBdIEyZ5fO6t3rPQW3nfcV6FCkpuvUu7dsVPmKlY9D0rsZp0gjw3E5+IWn5
         0WoIBjWlt+DNXd4b7iHVvpPo2zu1CJ/cy6PeH56GbnqB1jaZNSjz6905vJ9v6GJG9IMW
         ojdfAk3X4b7daq4ttz6J68ym57aTVv9c4mbbwdDdP6ga9c7afE1MbnydiT0jBIPJTmM5
         lX5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011141; x=1797615941;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
        b=OWbGvF8AgmfaSjTp4+LcqzHzW8OSPMBdJ84mv0QtYCPRy1CjrVuEhbMYQbYfM2/8aF
         GSRxEsJse9XgVLNemFiJBjOkjTS3k7gXnzcM3ljz62heUcXg69KlbMMmNqyu4vZFxUh7
         j1CNaai4QcSx5HUKLGZUkxVs3g9S4ybjulsVnXLPW5VgxAtV3+BTICNtfy+ZZhSRowHo
         buJNrwGIA6Sb9PkQsHHkTZXEfFtzbSE5FvmMaJ0fer79o9eeBiOu4DacF53NYW1znp/9
         qIiTxAD7I+pjaPEvW7i2wHcXxkh7mAA+7JHJbWtj/qd/RHenZt7zhMabkfYJJvt/dKes
         yRKA==
X-Gm-Message-State: APuU4Z8/zvofhogZP5g9tdahBLujkB/28Pqb6nQUwh7SGlr0NtX2vKbu
	Z8QMqvh1uQu4FJBbXivfD5BLfypPcO9ZaX9PPeEdjmMXQzH8Q9qglPfdG28h9Mk=
X-Gm-Gg: AZFdTZe3+DLbAQpRPgIQLrmxM49o0FNrya14h5iTyCQlZ4BxrGPrcHWsNMbn2vVwlbq
	x+n7GRlEa3+3YtLJB5GV7qpT3c/a/0fv68tE9AT03NnhQkFxoa39E2unzSqwWksjg4ul9HyX3Y1
	/DuMQisdN3u/LTgeknQyZDxIKmkzl0AsjqZ644lM58c0pYxGQiGWag7xNVflGOLH3oHXddCVp3q
	pzYO9B83jZKzPzkQzcX6+ChrcoeYznwOZ4M9t1nOPzp9oHXIJx7tkb8X/PWX8UheEOIB0KYfPD7
	JC/LsZw76OmPoC/JRPyjMVkXec3TSDyAWj0NI4Y+UH9rOZFpsN6SKgRg+OZotBZTiQemzMSKMlF
	iF3wJ/+SsZ//dt4Rd0dg8YcyqfwTH+FUHP/gfnGPoLMuS3vO+FXjyZgFCQCnywLoZCFWQmtbkjW
	uDvqPWVHOZe5sUx4KlLDDrhULIxQQQ9yPtd8hgt/sKDsUsakZyF4ED0v/Nz+PZOO/ClyrmQ2noM
	WXdL7Ql7OglH0fUSIJ+H0evbXz7Berw9O544lJgTRblo0SS6GH3V0A+gJ/EEmyrYPfiAT3bkJup
	qlunYPH2/FqfvnBARRfXwxaugH3CRSC3FO592IhZmGlU/YVGrNnM1sPk1eCsmPqKhY2vKg6ZbGm
	jQF/1
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr70352365e9.28.1797011141327;
        Fri, 11 Dec 2026 09:45:41 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm49055845e9.0.2026.12.11.09.45.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:45:41 -0800 (PST)
Message-ID: <77824114-bc0e-4116-9eb3-87e97ab45c4e@googlemail.com>
Date: Fri, 11 Dec 2026 18:45:40 +0100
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105151.464985274@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:05 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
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
