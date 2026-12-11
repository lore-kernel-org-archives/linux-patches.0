Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033381;
	b=l6AKVq/axoao+tdJ4nVJfXqZEIJGFayu3KkWdQfXL+EPOJeBjm7sRbLIK2Aa61OAVXEP
	 +eO+WprkDPb62TMQfpX9De/0ivnqJQq4spZ6V+SZnKQ24Iy25rI/Ggcuz0Zy3ptxqDk/D
	 pszZTFn8NopVQPnqc7uWGo33limB2n/KeLrH26h9XsB91OlQpf3vlIH7Crw3TyxxU9VtA
	 4I4B5hyglaz19auqM1zBiSGrk5g7jjzMcBA8+Ktc66dgJD0Itdfzw7AR5Lji5iDHYcYAz
	 eEWLGokNR2MX6wHxSvmtLad/l/62C05jtvIFT1JSMSGAXtrGzLQVO7hWrhuiw/cW5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
	b=wIc+B2X7C3XYo7/i0v8fzbuNVQrXTBCbHdfDkMS1Jet/ZARg959TFqnbSj+AYh8oaFv3
	 xUycXqvBjAZSbAbRsQyUvpxXY2GfQCQo5VCKfTGCuQ8QiMRjsGZoHAkseh7F7UZ1UI5s2
	 P/bNYQEpqp5kN9hcEPfi9zCX1UMUUIuYGZjC/vUE5q0hCgrFJs0Iaum7EeMJupefigrmK
	 3RVY1Y7wwiC7b7fC+S4ZHcKCkX20Hlku8ZY2J0Uh9n57oQRrmACi9fvfqU2wszb4XH1Bp
	 yQQ/BOeKqG4UaFrzFbFHxtwWFIEDOfTMW0vzvocpw2vWUqcBpO7HjGll/z4OGgjlCrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Od6dknUx;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C371606A334
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 23:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C371606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Od6dknUx
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0621eec70so14268425ad.2
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 15:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797033381; x=1797638181; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
        b=Od6dknUxQUSqZRWJzx3PydY1GM3ZwGpjqaVlci3cuw6VYra6vmRc2NqZ6UShH0juTM
         6kfrBjFpXRy7kTTWzjrgX+MAEtSccVCO/bv5M/S9qEesALrmmceQcsrAMkcmh+6arPd/
         S7btedpY/kH9JGVciEzdwvD1cmxVD954DTjRWDq84I4iqBFusPDuMMwSyN4upSy1HSMB
         JYsQ2oZAo/2Mx3qkPl9s6aI7SJ5Udi2251sXrDddL41cmu9Mamk+N9V52ioS6dxH8W0n
         aV/djVijQ3EG/sfo9fiGA7BymSkkuxFU3ZgcG7DV1J6fV2roBccOiPm45NKCyKOTruXr
         RLXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033381; x=1797638181;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
        b=l3rD3uqFpeAbU2oEZlropQXNtW0VLuVBDc4tCuj4XDp/MpHm67J3/vZdtfO3iOoz2Z
         20ng97l0Wy09kSOQHj0X1Lvsf1cZu7gUcjWx2WZRuOb2q4YdLIrbmrdmvNRVIF6yceDP
         SLpMqLCupCCrKhkLEeNalZyfZHzMbbgyBkJ+futKeX6VBPmiVT/qzKYbZkzZfuoefvIk
         cluPId+G4AqUdHkrgoRgN8lJis66saTKb7s5IbnX3BPX1t4lLZaepE64ucR8ck+Q4oE2
         KqvaNjxE43flSZzUThzEkrJqbF4RkkS4phSfgqvHb0CwPPcX3kpPtpr8+pWxjp2bmU2r
         PJgw==
X-Gm-Message-State: AB4q+uEr90RIf4H/Lomw/fyr3nw2S2g94DAHiSlRohthC89F8rekzzbY
	YWUFitooB1GDJoRoWImX7lnndUbkL8e+Jo/Fo/5DBG4uXXEPkKwMTsa6
X-Gm-Gg: AZFdTZdzMDDVLVKHDe5phUmn+dBem4/V0df8lFjAuwGLiKMTF4h+dKxk4kG1dyd2fPK
	+OdL3TmWiNsCcf6UCAqdyxNdsU4v25sy1U1X0PuzjJ1/SVTmhw3smKySEItmIgY4J4gBdLNEJf9
	BUsHzuqH5qakhspwPNwK9+QdiATVLpll4OgMKEVUZ23lunFXGoAdZtqMeEJytPztT+pDlwmjaBR
	PkqLOJ5URaVL1yjAQ7J8m/EIIde18skj+6WJ0cHhuAc+mzpm6vOjm2KUoehcBf6R5xfvLz9FjKO
	Moc4ZDrnUASbqGfx3o1xSth6o8xduKBwu6huFgcF0oAxtvHwJ8UugFJFv8LOP/93migXukLM5CL
	U8Ghvw2UHupMH3Ke6jI7bvf4/uc3z1jTRWLPlHhz0UMAxPb4+gqcIoepzuPBFn+9zK+TAMdswAi
	nIM9gCy1KFAhjyTiXJMy51D3PM31R8qJ65kdyWHFIoyk0pnoRqxP8D8rjuy/gO+PXZFQGa7q5Rn
	862TS/n0UkKAaotREagYBEukoITGDfN0pZRcuK/lxewVzxkGdORW/t+TiZ093bA+LNKxLwtV53t
	CWnVzz+BQprHQwADdXH4jnOA2KuT5GTUEg==
X-Received: by 2002:a17:903:985:b0:2f0:313b:3fa0 with SMTP id d9443c01a7336-2f49f55aa3amr1721585ad.45.1797033380685;
        Fri, 11 Dec 2026 15:56:20 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d803c4bsm28712525ad.0.2026.12.11.15.56.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 15:56:20 -0800 (PST)
Message-ID: <2ff44638-5d32-45d9-b981-cf9d2fac6197@gmail.com>
Date: Sat, 12 Dec 2026 08:56:15 +0900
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
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 20:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h


Hi, Greg:

6.18.68-rc2 successfully built and booted in my system without
notable dmesg regressions. However, an unexpected EFI stub warning 
appears from GRUB, which is not observed in 7.3.9-rc1.

EFI stub: WARNING: Failed to measure data for event 1: 0x000000000000000b

[    0.000000] Linux version 6.18.68-rc2-myllvm+ (user1@omv-zenbook) (OpenMandriva 23.1.7-1 clang version 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/clang 38624ca5ce5105706a6c3f4a4ed39f29638117d8), OpenMandriva 23.1.7-1 LLD 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/llvm 38624ca5ce5105706a6c3f4a4ed39f29638117d8)) #1 SMP PREEMPT_DYNAMIC Sat Dec 12 01:46:13 KST 2026
[    0.000000] Command line: BOOT_IMAGE=/vmlinuz-6.18.68-rc2-myllvm+ root=UUID=52b2b584-3bd2-46a3-8459-cb0cec71ef2c ro quiet splash logo.nologo audit=0 rd.timeout=120 dm_mod.use_blk_mq=1 rd.systemd.show_status=0 systemd.show_status=0

Distribution: OpenMandriva Lx (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin

