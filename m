Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941730;
	b=nN1jXzGoOdXAeyJhW3MP48rC8Vt45bgXETdaNcseOarjSQoXZsJxejunOE3l1DBJ3b7z
	 pKM3XyjAEQ0Zux79aOvazSUldJJ4sOK8emcYpY7wcTyUTB2ste9miTOpkSnUzSXiOLbbr
	 voO5C2HVwAGbHm7CrNM7r6my3qTZGhLDmy2zWNJ2M4JCBG06KsMFiNRTsWwepI2jFwJyt
	 N1yWgZju3Tbnc8K6iZozHoqElRNcOmjtCboqZKmCgrHmwPuZTvV4M1gO2RVeOSFPATl/M
	 9sxozF7Q609ZuJYtOkt7H87Dzd8i1QptkgFby3oyG7/KIh0rlsO/81hRA3cbviE5Ibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
	b=td0DGql9vbbOkIg0VrOR2H8tuzGyMmEacpWLkrHltAZnqAtN2RwcltW1Wq2GB9mHbm4Q
	 ET6ujWIWkAJt382NW5zERLpooM9i1VsW54zA1pzH1nK4Eaq4Sw8Sy6UzcFXFTfEKaVvoe
	 B5CHTkCnoAuKA5SIxsXtjKDThNkDNV1PYzwpScnxnHWMWxlPxBrmmEZr8M5yvtvr6KYiP
	 UpwVAzEIU3Y8XvjxDBZ+07nBDbRdGvFFmHMA7eIg43iqAvDhMOvw0limmZ11fEA8QNPq3
	 LZHbxY8sbeICXkoCb2AqTwblIxFU7TbVuz7g6oBv1U+8mNSCrDR8xDiNu4IK4UIbmYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=gcWNix+q;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A210606A31A
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 12:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A210606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=gcWNix+q
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso378049f8f.3
        for <patches@lists.linux.dev>; Tue, 22 Dec 2026 04:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797941728; x=1798546528; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
        b=gcWNix+qn2gg+zcsnSrVZaz9HZZo7YU3CWeBX0uvFwFg5KGDhEBLN1+8GFtgDw7ffv
         qfdKR4muPg9c6UScP/7732v32n0bZ/eV90W8evNQNug1hopHmosTmlEUH3Cxf/A/xnWD
         pDmcNeke/ExezVFGPoWqCbzbeyfRvSngyrRmwKefYK5zQregglAAXbIyEsxy3l0T/807
         DKvUwqzKxHJ58WRvP/z++qAHIB/P6cwsVNUchePkmRM44k7uJF+/KePB5hqKhq/ppG73
         o8yVuiwzU81K5RvT4PhmqKRzXXcqexNSIg2RMFOyVJdVdLtPV/SaIxroNJKpKDrXLwxP
         6J4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941728; x=1798546528;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
        b=toolb0sQqDg1n2cKopVTYiKzkrpG3x0j/Gv/x4gY+MEpg734zi659/0/j8I+H4DNka
         wpgQ8d0mlGnEbD9KA+8BlFrtfR+1SHrv7QwxqyDyW4cXtMknUOr7GNpJKDRwArTj3y2/
         TWd7XM1olFZIe7mcGFbXM0hlaQwozmAgjR3FI1792UyAUMyL084enysVwNnWASfasr6k
         9RYib+cFuH+anxbvwNgF6q2EtaDRyf4y9SxhteErTmriMOwAj8BF4ozbAHH5gFSvCuqo
         +cAxh7XeE2D0q48k8BzCPHmoW+IlroKeyY3+bP07ejKRSTS+RI6uxkwtb5qia6nyijlM
         VRwA==
X-Gm-Message-State: AB4q+uEMiJc5BiR34nHPnSblF5IE9Y7zuwpqUWwYLkKrU+g9I1MnjrFr
	JWaZIX7LYerqoSzAnfFvaQGNgiQpk/QfcXHTLXgwv5qhOs/j7cjLWmQ=
X-Gm-Gg: AZFdTZc7ktVnsqgd3NzUUEk5fI2vV8NWw7v5uIE4BSBBfN9+IM+V7hVdbontKfsCyTk
	ZzJHfkXvzDYpm+HO1QqA2Fdv3WLhMp7UnKR1YVDnMM09B7N1pAwWLBLhhx+wizVFpO+Kchmzs0v
	eHod3E4jTi1Kjz5xY2lHZKb3guHFNmRAWyK9cv6E+FFFRnETdHfFPOFkofRkTWYcwxfgc0KWymm
	Z6FrNjpv5s1DEgijp3UTC13Y5Mgjtu89Udy53culgifiGuRDTfcN7gaNadX+kqmRxL98dbpoFV1
	BbroAYeyheOxoRSi6ODX8QVnu77263tiFycTTG7njN40tvTH4OfsO3W5EnicJ5Q8NjHfpZ4QXi0
	AU6bF911e4GDQiF3U0gwbO6RIhLsu64VFuDxxQS89nfiR5Xue7qLcA5Vg5GBtOcRJBKWRYUfn/v
	qXnLywzItIJprSqL9w29E97Di1k59bJEn32euXLlaGtfXxJMqArK5SJCSqcPm6mxD8NBg4zw5Jn
	mJFDilDka9LnmZCxjtU5xzkO9gWI/6JLHPb02gXsdfo8AXZqg1F/XmlU15psE/rg7Ktk4pE82Bx
	xADWZ1K2pP6rAeaSOICMAgy3v+o4bGD6yNPdyUeeKl1CYkdPNfcXqsQ+VJ8SNL2mI4iSKu0tpyk
	c5/uP+6m3igrf4N4Um2W2OdTL
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr3037560f8f.46.1797941728019;
        Tue, 22 Dec 2026 04:15:28 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4a5a.dip0.t-ipconnect.de. [91.43.74.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm17025729f8f.1.2026.12.22.04.15.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:15:27 -0800 (PST)
Message-ID: <c6e5ee1b-7a72-432a-a9ca-fe9c05b1b31b@googlemail.com>
Date: Tue, 22 Dec 2026 13:15:27 +0100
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 21.12.2026 um 16:49 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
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
