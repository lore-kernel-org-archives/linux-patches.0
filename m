Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025748;
	b=M7H+gg4oheIeRAmWmDeH/8MHdOiXZnSczMXrpKope1khUOJulwMFeaqgDoeXpSlT49GT
	 yXWebySQDdNruVNjPwLZvwh79c9jnIEJpRSCdIoEtnoRu8Q/YpMWDydfzJU3GETZiR+pt
	 8CjP8iuC3ZlD4fRomvtTTCc3bESMhWGiunF2vP9F2UOZl7e7/dWAajqPSCebzc6zJz5Sc
	 bKbvUefb3sxxKoJ5yEWQ3fU+oG9PJhhPEtudU/h+Lcl7oFFLrBm8BJpZhKxDrNN3vwU61
	 CP7S1snBzi1U6iEf7MPE+Afc5t6NgJnR8+cvmWLSw0Q+pqtdD1+F+k3new8Kc4z9/qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
	b=fEFDoItcnxKA8LiFossXj5oV6hrrHES4VOhkJRxbc7dMibaPrDDswBGowGLivq90gBuU
	 gBQu6ws8r+xQGr4GhaeGEnJ4QpWzwHz4wUog25W6R40uzdTc+iO9TxmmhpHGq0H7U5G2M
	 pc1vqR5c3sJYtdryTybh6jkoq/KbmDU+hsTJZF5Vs0ggFJtQ1IynD2WXObc6n1FeUZfa5
	 QyI13KC90ajGYui8plzGBg/ZPU9g3MlSSs6OIUOZoz+NKDKObXZuWjvmDgx7XknorVKIk
	 a2UGRbQhJYaR0d5Ly1suJrL7BmwPi0xOwnICLX3MQkPjJ4nP9ek3ay4yxNlSrn8lMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="uG4/Sd/c";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C61606A31A
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=uG4/Sd/c
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11494355e9.1
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 13:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797025746; x=1797630546; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
        b=uG4/Sd/cz7JdwBpJ3Isr/06cz9xpCku5ObGJwSOB6bjqZoiDN3tQK6uPpH67irfvgF
         998DLksTvXNT80QfiC/psVTjDwL7nPCQiFgq/e5I+hP1LcKXNjTeDSyVK/lycRJU/+kT
         LpneHwnluHa898McRKmDM9k9UsKYKxufwdJOWx/U1xb4I62aIdRw7kytajxcn6Fty7Fy
         Stznei05tlYWIDLekNxUgSCnnMLwV98vxf7j48JYdV7unL/dwq8Kz4TF9SFyGMl+3cLf
         FC7AEVtPfPvj/U8ZFGThPhps8w6KN28NWY4Ohmrgx53485eCd1EYtwwlhuYMeJxZxIR9
         Oj4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025746; x=1797630546;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
        b=WkveP2yLhT974O8H8Ljo5Dba4lgea7grpL/Jacg+PCAQqg4yKEI2dMjmRECmD99BO5
         dsKBFzzQOvpvZVNSdWiBuATVJC5iLkypZ8vJDriHQMyWmx31Mg9kFCt/BzCw52/cl7bt
         YbX3pmSie+j3ABvDtmzSoVUN945gy/sH/PBqGRyYwoZriTDkm+jEuf19OweV5BD9WVjO
         PU3ZamWeVXc63vEZOzvojPxbIw4YMKG+cuqYFoaWuRWEFGDTeha1Lj9BjK/aaf/zYopB
         7goc8irzq/1Pz1QoiOk9gG2hOZkN0okxWgyFJCZOd1ovSZza1FrFftVbG3ewkJwuRTmD
         CMEw==
X-Gm-Message-State: APuU4Z8xrtieciz7xWDOdGMKncyDqmIDdhX1jxSrtuRTzkQx/kodQAKG
	SWjDmnbPIldzfnDlg4dQtfcJd+HoY+IUp7ZwVo1MQSNdX4mE/KWmLYU=
X-Gm-Gg: AZFdTZfRIk2l140Z8jQkodSpOeH8b2CaIdpw6v2RTeweSs/txJWPvDeT8q1v9UgI7Rf
	7FmP5NjygQF55QTkM8h1B32+ovKgFv4FCb6nDeWepSXowUyBslmcZIVM2Bi8ZfVomgatUr/tvgp
	3dlutNvuQfetg3cu0cla9p3EjZXnigFsqQzXtss0NBNxwb+twO2R62ef3qDzy3jqlJNNVkszzLh
	O1y6Hd5IgO5QBrbgYSu72+mUdmj26/B0aSgNrUJ2AIB6Q9ZwJeL+Offj2fz2vWrx554ob6xxVYe
	XZIE8tnh0gLjjZfRyYvktXo+C33ppR3bKefDo+PLoVacJmLTnRSKf5oK539x/b2l6EPIdcF7Pk5
	yiqVPeWDeeDQhMea+TaP25Wx+cv4zqQIkgAjT8O1rs2hSI1Wekh5v1BEv3wBETLzrsMnpf9QiV/
	I/8lMTXNXns/9Rb7MuTaUzBFGFFtxCpXnzPQAoE4xBLFHNFkuHh+V9Sfo8L6uGa+PIf63cbOL3Y
	Y4qbciEfmdnCj3pKlfON7esnzFQG93STgdMEGAsxa+wy34eE/xNNyDjihu14ELfgzV02QrDMdXG
	4zwQdhHblkWRH7HlHtNoAVTq/TLURgMdQMI5UoO8wAgrNwIQ7PgQvBHP7qbl8cib5KrcZCtR1/u
	WyMGV
X-Received: by 2002:a05:600c:4f46:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bc277eef76mr93415295e9.0.1797025746391;
        Fri, 11 Dec 2026 13:49:06 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm75827205e9.6.2026.12.11.13.49.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:49:06 -0800 (PST)
Message-ID: <328221a9-9257-4327-beb5-3326c0a6929c@googlemail.com>
Date: Fri, 11 Dec 2026 22:49:05 +0100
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:06 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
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
