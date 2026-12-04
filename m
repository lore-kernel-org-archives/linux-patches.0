Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414590;
	b=s2WEtHtzB6+SvvOxs5oNKm1QNFJYVny3RPVYrvyU04kCqbfbn9bvJfGHfJsvoIvHeG4g
	 If4oRpKiJJ64cqpIsSfnyLFEdESHAPFgiZAcIHooVY2w4YAzmkAhIQw0LtE5APgEWZTle
	 vQCsmo2zFrAQFXaii2W+dlRPFVmvxmIN0JgRKDVMMuTO7F+B62Q1kyN0DnQRVfo8PGk2H
	 dOjf6SfeKTWwM6S055juHHDlqJcKxjn9Ke5kQkuAd2wo/eoOeWdqsdtqjlq0aESqTntDb
	 yHpPF/8Z+kwfmzNucCwxIwmiLKOWPOMtkjDtaJg3aPN+6Ma2r0QQAaml7EfTPPAB1fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
	b=ok6imc2p2OAZU3dk5V5+3rOM53y3pAdoEp94So4+M/u0XCJZ1TMscUo09g4z275u8bRR
	 eU5gU4VmWUJS9tGy6nlBquwxy3K5g00BQ1Wzh0SEX0VJA2+v9R+qJVxK8Va0iAV/7CL0A
	 Ox5bPc6EPUHUSakp9Qi3IT7dEYKUsk4pVPnHBbkyXLGjC7Osrpaq7fDlF5ojYnFGZxd+a
	 7kepW6BB79hI6+HiVU2s+QQTxYtKnlwcxvHFRpK7TLn7xVd9pN1yfLUPrmbKXU09ifzc6
	 0PP+ZpzrnVL1dZ7SNNp5f4rpxhcPgUEjU5tEBb3SYKyP4+Y4IZx6YeUS3pkgh5Pme8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=QWJCXfLD;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A026606A32C
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 20:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A026606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=QWJCXfLD
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo950604f8f.0
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 12:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796414589; x=1797019389; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
        b=QWJCXfLDmVGJa27HgVGX3p8P8lLYduP+gtGr9tzcJmla8JhhW8EuxVhluG3HD5/HLD
         L9CgdEDTCLw5giB3UOwREghXTGkIXorI2qHMy73ptvBra8MxHLiurldCDGKojMgaV7Hj
         V7MdpyQKKi21X1YCsbObQh26AGc8swS/yucwFlXQ48XKQVSOZpwJNC+fQlM/Es2EsG1x
         5NhOQSTUI8DQqW6ftckwO5SMYGaLEbLXreY7ULUxWgUZZ+xHPtUIEfzuJUeWQiFJCxkq
         FT3Gz3TOPGZVr/TWjrxlwrEDnatynT/CD6o3c6xoTz+rNOBH0A/iBPBoypQRQebqJoSE
         HEzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414589; x=1797019389;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
        b=AXlu85EZ5NZcJWY8FAtb0xFl/3FlhzIB1xIEzhzbkGRcG991z5ilX9j5YyLe3leGDX
         D7GAZtSGFoQKZT0jaDnkYwxTjICQMo0pwQUjGA/2GSohsp19QrOPlvJTkpLUO578QCfW
         LEJR/fDIn+mTvUUlRS2kJbg1nAkPk1dyDPqlTlSjiJj4ocMKZX7caN4/Xa+CL5UPv/LO
         wuHnBvSfQfVAtPH8zYtWU8XFKxoECJC5BJbGj/ApefJ8avp0EWCU6GdGCdi/lh2VN9xe
         yaY0UlHwFLPhumNzafKnTyCxes9QtByBPZNbwUW/SYvVoUMx/YvjZakjgzj184+EY0Dq
         CZOg==
X-Gm-Message-State: AB4q+uEI0vQPc4VkcFRJv5DD08tlH927TQzmbFRxuGlNR5YqCHvmjiVp
	SgUsSsV8HDsOBwczXsurq9m+FrmO+0cE/d5xa34h5ZZVJjOJRqT3bvc=
X-Gm-Gg: AZFdTZcENBS0VU09jDHDERInCyakkVN/Py5cqV+ih5Phv06mSWriQPaNKpoqK/poxkO
	rbwZmKe8BcmagAdCxRkWZNXFBUOCdkxffaUSz8p7zzbkjMIyJKvlfWR5v15+t3p/VRrJ++Ww7q+
	NcvLJWrjUA1dnQF2RYh1kcCkSXjECJTMwKqSu+UiOoVmGwpnYAI7wm2RwaONKHoJfRu8CYF35Vr
	181nh5uNQXABGJzF8bZTvVI6jWWpwhMNBqcUax4L16wNyryYDjACvfnywDNt7ukHeNwzW9fw8vx
	pwojq7Ptv63BxdPbXPPzjBYpWTS94Tf0bpBF8fQ0uRbpC51HthJD9WG5+Y34u0xvCxo9thgMa8k
	TnO7UNRy4iY5tQRNLznKwlgYSXZ7EctxqLh5sYa0EvyKzKEs9GKod3cKf/PCcxmFNsofdIFCj4u
	ikCWn1IO9gNtJSkzlWoThS9TizAJv58R0n7Losu+oz4EeGpj4HavhfJM8UWmFNzI5uZ80Uh00Qh
	DzPu/rQ7hq9Fy5I26lZaWifoJSh6jDRbZoSU3E0N9xokttU6KgD+4rf1V7Hh1Kzb+UOnJKudGA+
	efgpEKV/FIsIy1meo6RqEKbjAIDF6sy4ZPKnVose0NGP+HcoG7et5xDg5TPljWM29++XvLZNCGb
	RjRg=
X-Received: by 2002:a5d:5946:0:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4d1e8dbd243mr4988666f8f.7.1796414588736;
        Fri, 04 Dec 2026 12:03:08 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm6911762f8f.19.2026.12.04.12.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:03:08 -0800 (PST)
Message-ID: <cf4b651d-0885-46a5-99ee-c20e0b4fadda@googlemail.com>
Date: Fri, 4 Dec 2026 21:03:07 +0100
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:57 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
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
