Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480905;
	b=4BU6E9ITlJcNFWRYXQ0/3T6O+L4b5tnuhFF0xXwq9VaCjhH/mcADi7+Y23NrXtcMv7Np
	 zflLpUifWSpqbwG5IZpUiAtMHpvuJI11SkOLewkQKQkQk9CfHRSkFg3qP1peqeTyFzHkB
	 kWNtcd2C0kV/qBFxvQTyHRVusG7rfsohTcKEwrMkApumad4YWe9DwTiqDNRwGsjh+5Szd
	 ZKNqDbQGAC7q6NvUcDIWe4G9RbPjiRVSH3bBzawgmt4K6Er/eZ0XJOl77TqT68XGhdypJ
	 kLy+uTj4ZPGH9A0DoklMx+j/E6Mg4LhgL18sxoS9PHUu5Zg699JAmTrua8BLVNC18NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
	b=B7NoZemw1xlR4DW7XCPH9ViFJaQf2UEUSZAhuPj/IRk0p2xMaWcvnw5lf13BSODjwioB
	 ZjCKmrRp+bk7nmIeTnoIh4QcWU/QLxSKaE+VthZGAIa1LhPzBuKwUDU21KgXBDWesV6pR
	 HlNlX/QtHyDF7gAKHGmgGPX2ewYNvxRDeYzNJKQRFyU3PMc9vZq7wUsE38E3Qcu2TcTqG
	 swWUdWDCGWqtfch4UIpH+qoKsaUYObetOdOhf+4+LpesYLs4tAWtJOoRJZ52AXbJQr966
	 COR/F4hs2UQRKvY8IfHOXGFyenzcesvuABiJpWnzCdQC3u/16q5qtH/ImseNYG+f8bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQSgIP0A;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70485606A329
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 04:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70485606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQSgIP0A
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso121493a91.3
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 20:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480904; x=1798085704; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
        b=dQSgIP0AQB37rq6Dv9oPzSeZnAi9HovhdfkR0R2hiDaU7erGpBwmFRF2UJbsM1AsMg
         7Mybb2KIW/fL3/VdaT8lfCNzfYqry4q/qikW3Q3p28/zSGV1zCxo4IBxk5aW098a6YHQ
         U1J+WQv3DfyH90ongUopb669YtFhOTwFfAN6GDD0oqGFEmO/qDby13qmTt1ThfwA3WVB
         QyF6vWpqEImCjPB4D/V/U7uc8GNf1PAp0ATUJ72bG1xLJPgQ7z+O4dNUC/yZhRSVsa5m
         y6ONZsOW0KnMYxYWjAy66LYQGylBUiTwPcoA84FpAvJuv6heXD6+Fwxf3ef/am2boDqV
         U4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480904; x=1798085704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
        b=Ux7Szc7wP5ZYeZdg5rjALoI5sq3Gw11XfY8OlOMduBXhkCbW6OcOrn/lqlhmUMrJUM
         evDjoPpeXoJQo2ltgRRcZ7taEUTlgrZ/IIsXdgau6/jLs722q/SwlgDMLcBY2R50e+IS
         cnS51GYGZlwbmTu0jTfFLa8rGGJmBRDhFw6kMOMtg3vAvZEze005b1LjBaMppZJc1QIg
         zyeF+0Z85xsZXRQHoz94WtlTDhZ0DO3eAURz44s3Rk+ta9+TuQCAZt8ObS6bLNCj7yN4
         WPHeOt3LEH0GgtYfFPSgQpAVBPbJTNmPBw5Z8UL71LdEX8JYg+PbQue+t5gqrw5CQ59D
         64Vg==
X-Gm-Message-State: AB4q+uFY4bztDGbvddmG6WHOifHBwSWsOPdZ/WuxQz6n40aDWB93OeIq
	1s8NxII13y0OPLUQzu2QWINBvQt+MG0aCzof2/k4f5rjs+fX4pdvxwOX
X-Gm-Gg: AZFdTZcyG9lZiQWDYzOGZvtavZcfmNOIm2e5VV0UcKkhIyeppviZE7JHE8+LYbXUUEQ
	d0+Qfqzhjla5ZNqlpg9SW8HT97kBapGDgGsVBFTZHH8yON5Hj5Ine+NgBzGtaxfXa/q7zv7FPE9
	4Qc97cjGWmc7H0CB7xXTiRmcqHbT3JtqdBZyEdxqr8h1YofPWQr4xN4jWn9YfQ2D7PBsYyAPhmK
	XGaqV4f3XRrR9CbZVvno/LaAJuvtuF0H4vbTSvXNlWqYtB+zprORbrIQOEiP3JRcHhLFnQDlOk5
	gkw1MQtSavLkh0/xqZUaEC9CyFTWXQ8dIUHKlU8mTicWMTkop4fmModk4s/Snot5WUpOPJ3++FN
	j5CuCDIn4ZpHWabPO5pH1NForbYuplRsJmYaxVZ+afOQIvcFoKyDnHAiTiry5iHxO2UgNu/mBP0
	tHj9ZYbuphw8U6WPoYF7Z7zILkPwa9juL7ZLcUo4Mw/CqjxxcowES/v14uIHcAbA6Hv1D5AuWUk
	YxzvBubSEs8XUE51iQRn9CLpev5OvfZlKc9S5Nwxp5aUB3xO3dL+ua5HDB1pFc4sBYMpmj9vwPi
	7JtOukfuifo/HUtz8R/FXwWjFCxPTgT12l2ZNwaifIxoJqWJBErw80kGYOV5PccC0QyV0bdwBq6
	IoLqwmik=
X-Received: by 2002:a17:90b:4c87:b0:3b9:59e5:47c with SMTP id 98e67ed59e1d1-3b9701a473dmr398126a91.44.1797480903655;
        Wed, 16 Dec 2026 20:15:03 -0800 (PST)
Received: from [10.222.2.168] ([59.20.222.203])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm14083996a91.6.2026.12.16.20.14.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:15:03 -0800 (PST)
Message-ID: <d2dbbe44-e481-4980-9905-8dca2124b20d@gmail.com>
Date: Thu, 17 Dec 2026 13:14:58 +0900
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 23:37, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------


Hi, Greg:

6.18.69-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: Arch Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 6.18.69-rc1-myllvm-gbf93d52fcb62 (user1@arch-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 11:57:32 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin

