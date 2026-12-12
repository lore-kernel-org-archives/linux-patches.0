Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033851;
	b=DK1o7/E4D+va8NNiXz7xT2ix1IzgdB2/4f+KtmhXC4yZcDNNRZ44h/GG1fe+Ysj+00Vz
	 J1TGbmphnZrgXm6F9XeHEDv9GvEIMgj/UUADbTG/9X4PAFOXKadkQ6HuIViwLc4+eVk+l
	 lAMg1X7IymVOWM/ud3QmcfgekEfRXSYLrIT1jV6xHILgi3S/b1YndhnYkLKScH5ywWv28
	 pCUARlTg7j3Fe9PLrFQeZ6bDeNl3oBfofRfHa9cRmZ3uYN8qcq379pOjLDeYC20vI4Vo2
	 iRfM2rqTTAynzAiV2ENG5o0X07AnTtIll6RfQUQKTF8L053+C17HiNrbWhQSPD/1yTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gP0wIB3tPwo9B/LwD0MaU3TpCmo85J5ISqx38hgwlPE=;
	b=zD2F6k7P8wmfNqi/LoJ4C9gosfBCQ4V432rULTxNeEfYRUG+tRheQuy643QXR5XUh2La
	 3AKxOcC65wFba9Oy8oly2U+f0XKwlqgHpKPjZi5rZ7WpAdNpU015mBh//ZhtzphmcWZEe
	 6+xQnZ8Ujy1lnNOFT5nVwR/v7Jcu6RX2JU5BXLgmfOEuPIG1hog7ayUT091go318S+leM
	 2v1A4itw0QQMPlNxw1/vHC/vwfnOmLdGyOKe1omQgECJf6dIsRIOI6Stp5IzJatHUfU28
	 7KBCGkEEPVLHQYU9gKZGyp8e+lKKOaSz+G7W6nWW8lJKHBYA2qKWJxFs207/+GPQ4og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVKAPRXx;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A07606A31A
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 00:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVKAPRXx
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso799867b3a.3
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 16:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797033850; x=1797638650; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gP0wIB3tPwo9B/LwD0MaU3TpCmo85J5ISqx38hgwlPE=;
        b=vVKAPRXxW/QcYsLPbfeolpHUumk4eXN8nOPNq/A6ByyvYboHH8301vo5XUuVkynx1F
         l22VAWYx7u8UHmyzLt2UXxKV7TcHLPlzVzdpjEyq9Jcw6H2dTIOTPUc9zm/3vLTpYYRR
         32IUtO+Efmrbg0D3UvpyN3i4xr17ZJtmLBQszPT4vhSe2u/KLql6Byi8v66ItA7CJuNN
         2qax+B8/GzqwdDgIc7g+zvTPDnqRZ57l+O+wBADuFYp+ClZc8qklqQgVFZS2VaL6DDKh
         /xC5jZroAjWyLCcEvS9n2/KRbKHX7XO4L9NU3h4sGn8J0DDsSztj2ZFKcHjj+edtSX2s
         lHsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033850; x=1797638650;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gP0wIB3tPwo9B/LwD0MaU3TpCmo85J5ISqx38hgwlPE=;
        b=H/1kCESUw0Im5fIzZfl8JRkgU0zEf9kuE8AkKbXiaxG95CuB75qUn1nzPqCz/Nsk6V
         sxo2TayjDyK7+yug5Rf1pd4zjOLtAlZXuVbNIODUkGPfeic1ua4NJvvAejaf/z4kvxsR
         1iq0aRzXYBH9W1NSr1E1E3CDTYmbjloeWfda6+j10dFyQyudWscPJvTCS/3XCwDfjzeC
         7uKkfK3GZNiFl1w5ifdpIE89Dlc1OZlmzSmZkGgitIBTloJfOrEJfmXKCbHrQGL0J1Xx
         noxzBCk6BU7o//BxSn0VWLDM3zNvIjTjLpz2jUX3h8aV+cSuSmF4eC15eq/r2GYM/ueF
         jgBQ==
X-Gm-Message-State: AB4q+uFtMLpZlW+5xohPUjO51W+eed/gjRpqHwBSyC6NblsoJTnASyKd
	ESsANqP/s0ud7YIPvf3QF2rrvHtNj9gV+xBrxNpx2X4dWgGHdeiCcNzr
X-Gm-Gg: AZFdTZdzXja4oq4VwNHnzRU6aOr9Rcxy6OGv69h1tqHNHMuXpUdKa1iNtJBdSA3fqjq
	xa88Tb06FQhWOaJsBl7joId4tDJ95htj2ONU3sfaka/8Fc/hzR4tjdx07lA2aSJEMgul2LrVxRT
	30AXo3l1KDpiZ8wJ3fRxsUKgWtCnObaqV1u+rOrfyxMAR6t2ec79Z8LlNtiZ229d2vQtIgvMQq4
	Guyum2yUEYodvyqLwLXRRyAAKVYlA0RajpvRyANQJqRI5/d1Mt7ZFIzF/IbT2547AIL4Vc4wjIl
	0c95WIne0gSLAaFpWASmA8eCgNfvyq5BhAMdY4QmDetHm+aOq0s++mmSuM2kMfH9gIciKnCyjaa
	li2zyp9ZHNJHUFB1j/rpTV9PBKiC8cME/9LjeycV4GS5hs9B6Gvca7F9lMx+wm/RQwyK1q2oJCx
	EC6zynCyfWU4W+374X3FXW3rgaIoizYpqn7ToiV5S/HJ8j2L/nVEYbo4gcGA9MpgU3kxWdbFIgC
	7vBc+X4uCx3f8GD2zCMY8AXhAW9bgABo3rjpEREF8r40795WyJeRpIpp2IOkn5Sj31vfyAzZJa+
	t8kLohwHuBTrUykn5VqlFwfJVsWM12iNMQ==
X-Received: by 2002:a05:6a00:1896:b0:89e:9c7e:fd56 with SMTP id d2e1a72fcca58-8e7c4e72409mr4393680b3a.33.1797033849717;
        Fri, 11 Dec 2026 16:04:09 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm2686825b3a.55.2026.12.11.16.04.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 16:04:09 -0800 (PST)
Message-ID: <51c02ee9-e5b4-4379-8318-ba2f07a273ed@gmail.com>
Date: Sat, 12 Dec 2026 09:04:05 +0900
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
From: Joungmin Lee <leejm516@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
 <2ff44638-5d32-45d9-b981-cf9d2fac6197@gmail.com>
Content-Language: en-US
In-Reply-To: <2ff44638-5d32-45d9-b981-cf9d2fac6197@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 08:56, Joungmin Lee wrote:
> On 12/11/26 20:06, Greg Kroah-Hartman wrote:
>> This is the start of the stable review cycle for the 6.18.68 release.
>> There are 583 patches in this series, all will be posted as a response
>> to this one.  If anyone has any issues with these being applied, please
>> let me know.
>>
>> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
>> Anything received after that time might be too late.
>>
>> The whole patch series can be found in one patch at:
>> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
>> or in the git tree and branch at:
>> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
>> and the diffstat can be found below.
>>
>> thanks,
>>
>> greg k-h
> 
> 
> Hi, Greg:
> 
> 6.18.68-rc2 successfully built and booted in my system without
> notable dmesg regressions. However, an unexpected EFI stub warning 
> appears from GRUB, which is not observed in 7.3.9-rc1.
> 
> EFI stub: WARNING: Failed to measure data for event 1: 0x000000000000000b
> 
> [    0.000000] Linux version 6.18.68-rc2-myllvm+ (user1@omv-zenbook) (OpenMandriva 23.1.7-1 clang version 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/clang 38624ca5ce5105706a6c3f4a4ed39f29638117d8), OpenMandriva 23.1.7-1 LLD 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/llvm 38624ca5ce5105706a6c3f4a4ed39f29638117d8)) #1 SMP PREEMPT_DYNAMIC Sat Dec 12 01:46:13 KST 2026
> [    0.000000] Command line: BOOT_IMAGE=/vmlinuz-6.18.68-rc2-myllvm+ root=UUID=52b2b584-3bd2-46a3-8459-cb0cec71ef2c ro quiet splash logo.nologo audit=0 rd.timeout=120 dm_mod.use_blk_mq=1 rd.systemd.show_status=0 systemd.show_status=0
> 
> Distribution: OpenMandriva Lx (Cooker)
> Architecture: x86_64 (ASUS Zenbook UM3504DA)
> CPU: AMD Ryzen 7 7735U
> iGPU: AMD Radeon 680M
> 
> Tested-by: Joungmin Lee <leejm516@gmail.com>
> 
> Best,
> Joungmin


Ah, this warning is found to be due to the excess number 
of kernel images on my system, not due to the kernel itself.

Please disregard my message, thanks!

Best,
Joungmin
