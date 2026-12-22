Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921277;
	b=vZ5mjatn8NGyVioqMJZKXn0/FUCRNU//3eVwCcwP5NInGOMyMa8uSnBmKmC0B/d9wt2A
	 eCoIrrjey7G08vOhVxstDduHIorwcxYJE3AHWV0sCsPJk/271Vq2p7UKpyZEAiGm36rSU
	 mJe+7cT02ULDFi+9G1eMbMVkzFTT3Zo4tR8hQNxcPO+MGtyiCXWzdRvsoYBkhvN5AVayn
	 PlGPv82ouJKxCd8YHG21ecnKKJnnvgh80QwAfF7YoB0zvd1wld1g0COoObkdQV/Ot8+QT
	 YLbqqomyaCilWTAEy6RltoFKI51od2A8gtedB9EtoyroUQ1mnx1TQ/fqQv2xuhgPMVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
	b=qnLHmFaUfQLzUJ3Ye/QJ+N0QF0Ub84xswKSZFjxAlOQKgRT97ijZ25tEB89f/JAP312u
	 2QNP4WbM5uEdv2spb0A3om0G5E9S+mbX6GucHs7lE9FRrt9P0+UZy7qm4sT8uPSxWUgUa
	 GM9QqmNHReU2fqSesfiWlc7+Z0fFpHMHkU925vHCrkbmeiOhJKPid7wI7DUY5PBuXgHL9
	 /WKa1Fod6Szs/QhHIPvAkaPrPul2MgDVrnf12QSVvzDLlom8E6lYnNhS9L9jAvvKv9rJ8
	 2/pqVluQwfw2Awb2OCAdmIpT7j/qa/w8HvbLnUdYT0KBlXWmw01BxUxI0NH0d8ajmLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I4J/rui7";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466BE606A31A
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 06:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4J/rui7
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso270185a12.2
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 22:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921277; x=1798526077; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
        b=I4J/rui705II62AdxUHNJHxKKR3ivxPqOwmxnJKShrnjJHuZGkJ9uOYytSPHZyjZ96
         M5UOCsYIqXZa5EAryK0+WK6dDYy0GQgSuycL57l+4sv3cZ1KqaczMs/2Lu6Lxs6H5E/F
         6ERXAFgc36ZOsu63OvdbFHXMjKulfZkgxwk/j0OF3T6w1LPDKPkJcrIqR/92fqLVv7ec
         S0oLp2qNB/o/0REG+641QS5kvwcF2P+M8yIhkF9xqvLj3JK11+D8NP0weujSkvHBtkY/
         v2v2NS2E+qzFt5TetzH3X2Gq4oxYkoeJU+j3l3wg6TE0GMQQ5DSERVtDdv+Mp0YFRLmX
         wRaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921277; x=1798526077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
        b=JuNPRs/1nPIW0YJW/B1OvhoqHhwNRTJnjyBNEe4FIEDuSg9fZ6IFzXPMWjbU9x+GSs
         BwHQ6YKUWZKjY5r1qqaz1scrNEL8rV6P9i4It/25LKev6jih/aE0bHKFx/nY4yNAcgIx
         wdhsBJr+mi207+sTlYb2lmxsRgtANR3jvRwW8TCVSPNoh2PzgOx3lC+0afqEOnsSB+Qj
         FS+YpptI5nhZQOs56IvFC+MPL+bmrGG2NzptWwIB0mp+TpUlEPGYImC8b95GedzE/ZH0
         YjmN3sEstBuS3XC6Bv5sln9AGM9xv7TdwOOQV2YxFXL7/q/JG11J8tFhztJgYlHrvawv
         J8oQ==
X-Gm-Message-State: AB4q+uHuhFmqpeMpe6tw4yJbxbkexbF5a6rprdaCXniO96ighoGdslmX
	8WtjGzRJ+mdoeZL9qWNADuUbyI+v9ZPgG1EgHlJbZBc4UhQ6GSuF1nkV
X-Gm-Gg: AZFdTZc4oCJDFOO8g5BcYrjMWFijzdZba/knMcZYg5cnx8Y0+/WbBupEKmJjJC2mQXx
	tDkl2Pn51E4TamPoLePlpl9vyzLN+qOUQ3Gpsb6MWEZjuquG9DFlNk421l3JAxevHwFCpwfl1bb
	EEz1CdkADrZbAhUvgmzgfXXnpqHfDcDQ473x4m9OdCOsWS2eWIlu2/w6nxoY6+JtYbkwmPjCjEF
	gqHb8Gi5BgKKSf7MpBrQruzmnUcAcGqa9WNuBu/dsFCcqKrxGbw0AhdfBAlEMzQqNlVtX+cPswW
	gHfvqx43OoV10CUqW9+irvjOqivvp+fNxwrUt1sZaBCpDhDyDDKIh2nc2FrZpIhsoGcQ9gZWm4k
	gMCGPxsVpaKY7/JNKhsh7e0L7ofLFN7UKpLdjQP8Yyvk/Qi5nsbiay8Y8LfStQuUCKDyZ7xIU3j
	Nuxx1DLJvbGHyBtnKJpqeWFpTX57xxGHfpLL3fU+fim4Sl24imr+7ljrFnT/Y2HeqJtnqfRr2u2
	LBj7rdQcWKowoCYwRZanarLdUmcZsnE0THdibZdz9aAG+r1inY9c5Wsfl3yKGZYw6aYZZUAQZAw
	nshSGp+NK5g9iJumGP4UbMcpQzB99GbSxskTIRt460UJyLYjDuJpEKH7aSCDawW3Rcgv4e4tu1K
	O7tbZB/v0AQ==
X-Received: by 2002:a17:90b:4403:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3bbbb7c79cbmr1116079a91.50.1797921276515;
        Mon, 21 Dec 2026 22:34:36 -0800 (PST)
Received: from [192.168.0.24] ([118.235.40.120])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm7325871b3a.30.2026.12.21.22.34.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:34:36 -0800 (PST)
Message-ID: <8ab77af0-0e4e-4c50-a188-d82a89eca0b2@gmail.com>
Date: Tue, 22 Dec 2026 15:34:30 +0900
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 00:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 

Hi, Greg:

7.3.11-rc1 was built and booted successfully on my system 
without any notable regressions.

Note that the dirty flag is due to the omv-specific kernel patches.
(in order to build with the LLVM toolchain)

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

[    0.000000] Linux version 7.3.11-rc1-myllvm-gf81e55b84457-dirty (user1@omv-zenbook) (OpenMandriva 23.1.8-2 clang version 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/clang 4998b793c17ac742a8b30428c93d882c50fe7fce), OpenMandriva 23.1.8-2 LLD 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/llvm 4998b793c17ac742a8b30428c93d882c50fe7fce)) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 09:19:18 KST 2026


Best,
Joungmin


