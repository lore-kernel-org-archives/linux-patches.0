Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489253;
	b=JoBbRsr2aweUcKBtCIKkPVp0X+9da6lJi24wQRhN3L5pLNwEAMjOFiR+qGO49uTUpVpC
	 qX13XdWU83DvsWhA1mpTrlIkVkN2qYDxeYmmC05F+M2z0U5XIXWy+aGDnmgWw76scAlCS
	 A7iddF3DHrPeVZ0m0FF2lRdPnBBLJgvADXFmiUiTeO5wLpurxgirsng76JVmRDQJNmVsi
	 MYfSikZhqC+S8YmAA+neeuZ/gVyqE74xQgeHdK823pl0a61OhRIwvyM4VFp6E9wOkJcG8
	 Hd1nvhEZwI7LmNVBECskvskyl8/DcB9noFWrT3xdHpADLGdglTBZP9xlsrzAOCOGaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
	b=Y4sf93hJcoTtuz98HDfWWsgkFaGYavYdVOYAnZEHd5169aDMPrl603127YQ+lXcOv1q0
	 YigVzbgeNvwDwG65WoJHZHAtFmtAOeX9GVKbiiZUH7IZ6n47dq0lADd6xsHbjxgHfZWnr
	 uiFa9sxzC95MIg+R0VOF0JR/GALCJR1DNyliHI+L2d2N7E/mLB7xyatYwKeNwiL6SBr5u
	 93I534V1BQ0FdG+gVUZTJjRviorMRAv7sfQR0swJI7J8/kINSACQRIVsErqq1Zx/oNYXS
	 8U14Yt+RMET+5AcVjBIyDB2xKycv3lc76Bj9w+MdK95NCWG9J1RMjuEYZFyFPcNpDow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=MZ9mcnOq;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7FD606A31F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 16:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=MZ9mcnOq
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-53dda625f63so1300723b6e.1
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 08:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796489251; x=1797094051; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
        b=MZ9mcnOqgKoteKmPI+giMs7rDSs31QX9xw7AxcIUz51Ge8w7xDx5eRge21p3XZRVbZ
         MLeoq8QoWQ2fgROaV50ZEQJ4BM9LwmkmUPSmKGJGX4BYwo4bN0jPUfEZwvwvn+ZZGc3d
         hy9kjGCQ5iXoQNFOeJBl9goJiKvpJCrudlFqg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489251; x=1797094051;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
        b=1OjlbRyBMhZ7WO+GryaU/aWSOzLsAoqWSvkpe2k9Rup2o/BaleHzbPDIHUjPhggvW8
         2IabmhwKyhtmOuDsdjCPMT17yzMkVmXUqcKLPI/wfyQLfky9uo5EsDX8/XUX9Yh7ztJ3
         uQZtiQ+sgzuJ1qtNfMQGadRwznRDxbVXBG/fAOMnY0nzAHbTpLJIL4qkpa9yOzSVxlxC
         rx3RCy/Bf2eaOBgDFkNc5UvkQjGnhBGx5jXNgOFLVxloF8wZZ9edVMYR3zhFh9e/giN2
         kJFOrWx2SLdk0drtIrmusTtSueU1+MvlEkJbG5gE5GmX1OKBugzsXckdMg5OxQoGptJh
         OEog==
X-Gm-Message-State: APuU4Z/WDmgnSEdZWYTuWqjakegSvPm17r8DNzoDyCfcipPeryWyeJOw
	sQ3J2rbf9IMoLMoNw9BYWwGZN8G1ry2SporGCEJ/7IxRsk4si1eL5WZLEzaSkte7wcM=
X-Gm-Gg: AZFdTZfhHHY+3nCEK0NtMoI3TfOOda2K/ITewO6P4ThbKTMdSxAseGCK8hijOq80eCb
	Wa+8ctd3jam+EJTdNnOM2NpvnUdcK/VE1q3Ls3RiEPhyqsZLDNh6d081S5FaiiznYpYhCKDGl2F
	AbZi/GysN7AliN40BhJMjNJOjiPUWbY1PT68uP3NKTRj6nkPdd/OBoDU9pHd1w0N8ERfCcaJo6h
	TcpD8VxBQmAz/vbUzaMeQ1gqZrrPE7JWwa9XDhFtjHRuufOQ7LvMzQLwML2AOSNeklDZcFJbA3l
	P/MrYrZR4Q6NQgl112pz9N29J4ZeFBtLajcKtiGvX6P0MV02/b5RjVgPE2yDRStwr2fmrY1mMH1
	E3lajj/Fhh0Qcdq6r8paL4uL+dDvunnsGYxppL50BaVmf9gW8F8sqhf6vNRb3lxlJ8UnjbzfCck
	xPXlWcpd/HszZeRWFXxRvGyDFKj6bRFPvMd9+vVs9nknTCUbBtPNHq4UA04p43hOQ1BAuq36EWS
	iOkBWiIUYA/TFMYTNBGli2vRMkWoetDRm/OJtAcbl9mRHhFTEE9Sf1xGzupY5KjfW3P5B2ddJtU
	kpdJlTDlO4pyo6u0mY4aUvg1Ge+m4qFFmmBH
X-Received: by 2002:a05:6808:1998:b0:4b5:5bfd:518f with SMTP id 5614622812f47-57f20791135mr6428277b6e.21.1796489251051;
        Sat, 05 Dec 2026 08:47:31 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c00ab0e7sm3578676fac.10.2026.12.05.08.47.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:47:30 -0800 (PST)
Message-ID: <60c045d8-e4bc-460f-a665-8c6a495a0562@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:47:26 -0700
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:52, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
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
