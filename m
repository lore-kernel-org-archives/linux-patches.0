Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888419;
	b=mvYmEJYr9kG7cA6rcYrbpDRjh1oTt7npgUI5XknHrYfBd8cnfXcXPM6nYv+NQ4RFjfBD
	 sbZauPXRbCDxMx08tZGPiwbvv9PTjf6KbQV0hgyuv8q4hFv/UAGKvPUPjvEijT+gbiWYO
	 9tos14A/bc5+XxRT89sF8NsPKsszGzt/i7+lJUIGdE7jniIXy0iJI55W76hs9YiruXF97
	 9MRcMoKZoVRwP0qs6dR6qvjI6BzYvmR+wUyKu3sMUtQ8wGkyG0Q19IkBVkoCrQdt8HLPb
	 XBdt4fw8KDdKl4oB08H/D/+J7lMLH6fWqZO2OsG5Asp13RoczF6qpwP9xnrL07DbS9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
	b=cALZAIAqJ3Uw3jMqYbGvay2Tg2J+bvyDbR9gGvHEzO/xpU0AJs0sJZzZxJZ8jcZ4Vz+D
	 Si21i/JixHpjr8aVTHRRaP1pyq6CDy0NWLcTamab11qhV7tp/arp3d5W8b56bfJN0aMOy
	 JW9ZbZm4aPtRaAU8LYe0YKv0w0IGiN3sQ8FpPVQoST6n+k7xuPAv82zGvj3F73m7EirhZ
	 8IpvnSr3zrXG366RsAnFAT7rb1Zoh9/OvRP9TVYz4ZquJJyvEu1/ZEvsxJGpsiileZZJQ
	 ZczruOIUxVmlRo1nzKzz34QGMDML2JXbcCfC7YfyoIKHRWBoAISRVMUwS29FpwSBczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=LweAC+nw;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987D7606A333
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 21:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987D7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=LweAC+nw
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-865d82bfaecso106397a34.1
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 13:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888417; x=1798493217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=LweAC+nw1hBSSuxlFjcrw7N58gV5m1Tkgywxu3Zbc/UVcOKzgufmSARvmkNhRFTDJY
         ggEdadr3ROqTa41blND706uspwVPIXdUikvyNkZvMu1zpNLrGajhgo9pqnDY6WERMWNO
         /xaAZ93rPgPx6bcPTkCRebleIZ+iVRFIYS7JE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888417; x=1798493217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=am4hXDg8dGv/dTVDjG0w7dU9lY97dhHPaoDPBX0pflj/+EAA4JlYR4XbwHOdEDVBpQ
         5UxM9SvjZOid2PNyeCIQdO5ZNsX7vyIGRo+DyFisYjovVquJgfRuUq/8FGr+spc9JEfd
         LT/nUo0J2TsXv3nbL14GWflb1/Hu2GdupzRoLvhEAW+HfcQCYrBulqO24lJWVJZBRhCl
         N25CYby1tv+m1eXMz+ohSbbt2AS3T7djHwKZAfspVqMVLgvnCDjoOZtXHb6EVzxoBcFD
         CNSB/s9Gv38mhAdvr1GxsJe7VvJNxdfwkk+WpScOFGWsr9sALC2bDdW69687xLv5zIT0
         rX4A==
X-Gm-Message-State: AB4q+uEypd7euKA3EmWclujFgpW4HmRWjPigpQpPPbu2Rs+L9TW3b8ZB
	mv0NjgJv7fgg27jR8hG3qiYGa4rH8AHm8n9BH+vKE5fxjAd0OcPBXrJdvI+EhTencEM=
X-Gm-Gg: AZFdTZfMmwIvg1/iujV7oLcCVU394d2mBinPnNTonGnUgNglwFqOB9Ke7S+5yZHYtLB
	La+ejvPOEgwOikUGQCviRRcYP4hbxgqAZBYiBJe6/VOgR6rMbtyhYVYXsR+xImqKMQj2IDoO/vR
	IaWwe6GoYlO2w6B9piMTLQ8AUrXWnIbBzBK63dRz0ORZ6ZHy7kJfj7Y+7wKvQJ2u/kx0FlhQMl4
	kf6cNpR1rxaNWXz4aO79RDyyZgNRiMHm3B+gAsVnm3jvVYUPNgIowsZecihrSxFn+vQQQZeDTL5
	zVGKOSEMmOZ8Q/jZvwRyuk/6uP3DGMzmBLm/2pk60Y5GQpxs+WACfIJd119vZt8JKALuR8/2jzi
	dwcj7UYBXn0f5q2rU0NFNZHhnBZiSEfJbtBJS/MeHDqYNrNRe00YTpL+5A2XBpuxDXyj1Ll6X7y
	68fVecluZt8ZpCbHZ5K20BFXKw5BjlatlrSgvoW5bOXru0kwHNv2acdmpBd4K3o/XAbJfmjiDyX
	Nc2TpudwTsGrI48nj8PT2PsfhBSrXeRE5MCNydEoRZjR9IS7RBjQy5r1CYITAG6n1Ps1RXhR94j
	49OdNeRxthfFxyL0UgriGqXLNu0sJ9edAYGTic3cJFqINCmbdW4yTo+EEpgO
X-Received: by 2002:a05:6808:3084:b0:574:54c:4dfb with SMTP id 5614622812f47-5899d7b3ff0mr50600b6e.15.1797888417502;
        Mon, 21 Dec 2026 13:26:57 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm2181295b6e.16.2026.12.21.13.26.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:26:56 -0800 (PST)
Message-ID: <71a0e463-458d-499f-9c23-8b4c964c8da0@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:26:51 -0700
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 08:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
