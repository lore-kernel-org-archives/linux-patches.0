Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471864;
	b=VQpAygISFRGAJ62tF1ISxDF/SiLIJZjT++kdo4Deru9MhX3CtIBuKNi3qfILMlpT8r6e
	 3bLLAEV0KDu5qRpOqUY8IXFWL5HP1DnMQCXUfo7eqajZkWYOErb64UMWrTMc5gpzZS4N7
	 uwWPCZ6Mf1x1Mw1MbwbDjX4LK87SxwlrnhekauO9inGMBG+cr02kACi7qXHkgmw1FH28A
	 2tzfOCcwGaFsDpe+7PNJjNDVUAuEv7sdpNrygOeKTn8cwRI2nHEnXTdizg8GH5oaK6tif
	 2lwdJLj+LLofHB29yZnCeSDUkPrgLxC1C65KTH6Pucy+ZGuFOY/I1DKlqKQX1SNfl9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
	b=4uEfLoSRLleGV1S99Umgz7Xveuf6zqYB5TbOk5Ax4VumxrVc+lnHTL5IGMVViwEeso5/
	 FRJldAgmMz5QY139JteZcSnLJZ3AQa8fWd569f0rl+sIL2C3V9v4tSR2zJ76+Fh9qBCXP
	 QLsgIYpf2YcnmiigilHogM/5yRfe18WP1E3ZezhsQRf1RC4GnGn1NZxtYUpP5NhPMwC/j
	 hTVDloHH+u0wQN1WlEaZB5hWt3ydE4JCWW7TlGaPhn6CLcWX+UzX2iWG5Kep2Rel9e6Sn
	 xiyQ84ZLNVAx4EIzU/bG8bLSLpYcTKkqPyxt7VdKZxjaySyvagBZiH6MUnt7fhiidlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYE+rFpt;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37623606A32F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 11:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37623606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYE+rFpt
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0918f9e6cso7789365ad.1
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 03:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796471862; x=1797076662; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
        b=JYE+rFptOwwIaLXU7+1YFM+j6CicKvz6Lxd2X/LGHRTOZ0GwN5LfTixrVkx2wnpJYx
         gNYCWO5d59GT4/u18Ht4RVa18+pYL/RD0NtjhlzF8ApyjWbS8dq5YWKyeXchNZzcfLB7
         x0Oh297PEwI7Xy0fkiashnROL8cwKR3phvn9kPfe29furvKUPyC7RdYLMUpUoaxeuLtS
         p4LwbKq/asOcD6pKUGz3/tf0LgHj+z9guLrgUJGpVFEOgosC+pr1FdCFFExQ2RBLnBt8
         xAtJ+a+63qHBTVRaOILYVJfGq85fZeFM43THnVyQYaMtuExaoJ7gLpfIGsNmH4NHKMjS
         vwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471862; x=1797076662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
        b=GQMdjsaXh7N3/kumwyyxrooPeayoYKz3oJV+zZuFLIZNMjW6APYyh8s35h2+vb3llN
         li8L3CbBvvQ4lkabJBolWuGXRN8DSBBe91FwsACygSnQdkrKm9wy6wmNBmbFFKpohEX5
         K32WRirSgEA+BR3pqXnLtAxFWOrl1wDtr0iyIzvFXrJgrfGyDXl3HuBWOzgEr/+Suco3
         mzURy+PeXTbuKgqnZSjoeJ3UY1EHYhv/eKAiHkKM2Ts2+H6eMijgBApfyEu8AmKbebAt
         SsJui/YELw8hQGVr+J7og/4vjywZZ+Sp4XcOFhgza8FjuNbmqahOSmOf4fky3GVRbnBH
         wFPA==
X-Gm-Message-State: AB4q+uGMYcC9todLTE4MtoIzZN9ksaVykHHUOLPhnc0LqkloXDdnUNWL
	YVStdRocBFkRvh90WRso07ieH0GqWCLIQQgF4pr8t1mWq/S9EVfUFAih
X-Gm-Gg: AZFdTZfbuHVfK5aa2qo5TQAJh61dWqgX4cFboiWsJzYewFov5E4XMMNFK3BzbW0aH4U
	wT3mXDD/28vZroc674K90su1bqxWrWRTgadMNWeM79YcJAz4dP35HQBGxveaLKOfmc6Js91hShn
	DXswXa3qkqT58shDi10NGjyuXCoHmPQLS5cKXnDK7Umj+Y6dk1finfGDDcgI3JhEFqMidPz/M0j
	rKVauAqfNfPlJ9brI0R+rE+/SoQDY3T1vKfWnD6sfsBfXjnp3Wk5Yv6PuoM6/ocENhcrGSigIeh
	+RKFxCZA8Hstmp2vJImR9I9mQXC5Oy5XbqzAHcfdJy08YaWEA5M3FaS/qBUv43qjgAdVttG6/Lb
	UNKlcGwsGFkEt7TpCm6uEKE3hqAkkIWH4v+teGrE+85Za5rkCd0Ax7mgYumcr7sHqJzcxZPoTH9
	yuH+KpUf4Mo8u6wkTsMelpJ6q39H4AohdfeynyA4klRKMtHBEkN1Xv0rcBgGNR5L1ePLfn6Ar/K
	4AHjK/guej5HbwzzXj7/knxulST+D32XZlCXFp+DCRajqmW5OxQGbfIKASi/t2GuxtaNTVri4SJ
	Y5AVBEO9bcXGGfQxcW67gOSwB/3t153T
X-Received: by 2002:a17:903:19f0:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f1ba100270mr43382185ad.28.1796471862472;
        Sat, 05 Dec 2026 03:57:42 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm26281565ad.46.2026.12.05.03.57.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 03:57:42 -0800 (PST)
Message-ID: <c6a76b91-1a92-42b5-995b-67c56fab0e06@gmail.com>
Date: Sat, 5 Dec 2026 20:57:37 +0900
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 6:58 PM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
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

6.18.67-rc1 successfully built and booted in my system without any
notable regressions.

[    0.000000] Linux version 6.18.67-rc1-myllvm-g9f3b1c30cd02
(user1@gentoo-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP
PREEMPT_DYNAMIC Sat Dec  5 20:34:32 KST 2026

Distribution: Gentoo Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin
