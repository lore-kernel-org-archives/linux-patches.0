Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463171;
	b=3Fgo4pKzMk0mC4KUtSlCx2XQmqF5mTGwJJyXfSQdG+3E2ufMIN5zKS8SAkrmDwiWGxaC
	 rXhyVPAaxkik1I2DSEwIozhvewjQVwVNhAV7vZ4mUDMLEHl44CXjtZps9dGXXUOiny4wO
	 JuQDTGhxkZICYSIMmX6tFHUI1Kl/PbSKduIl9vrkB9kc6uaaOPf3XZZVP5cEHxNWNnJs8
	 7ogQyOiSrw9iMPTprK/3mvV2iuYg/XQe5vpGFvuy1wXG4n2fuTkFImKQVMgDAhQ6Xl1Lm
	 vvUdzPENrKcEQ9Sc5EZdHcqGhNsZ3+3o4EYwd7ytdDfPLi3z3tbuDqtnBfVq9q5giQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
	b=rYpDXiuKEEKOtghyhqUb4l+tthXtlfiKlRAS1cWhJiErI+4QPj6meUlMp8xbUE7OznEE
	 FsQS5MdDr6WchyEilBs7/eOCXll83W4yIS6su38V+rkZ2FK0lpL2pqUkCsMjVN7j+DiZy
	 BGFOMMm40xHefIxia7IGVwvButeVDOlCpA3Z60nWVxsW0kF/ffiM45FOWGlY25XhVQCyP
	 3QsxIgT4bUJ/fDpCmOWL2WwzYnK1ni0sGifVS8qTWi/ro1Sx7CKEaTVBH43A591WBdrc7
	 36RLE6p15aiJmz+xFpE04RUyp4saxv/O18UAFEjwiSUY9h1nWgOUPBkejJWNMd4BzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=MjJHMiNq;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D159606A32A
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 23:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D159606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=MjJHMiNq
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-53ec9237600so77102b6e.3
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 15:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463168; x=1798067968; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
        b=MjJHMiNqym0pkDWcHszjiZcaTyjUGl1iILzBH03lelETQ66EIaKdlmlfNqoMkGC/TQ
         cK+gtxE4mgqvfV9xYH/4YjRSnjmm5mHRvwGhFiT+3ahp7R+MwLwKC7xeEjCd/39oClvX
         ZEU/d81vhOjGRxKPXKfpWaf4ZpgLEBbwWjWys=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463168; x=1798067968;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
        b=1E9hooCU+WiJTncDIjAr202OZw3RAIrdz4+ry1bqyjWCZ1wPvYjBrlyFCCMSC0FuBN
         JRVhN75+veyqrwcamP+lU8kPDPMF/1AH3FBKMNafREfwhHl2ScQPZS1ozTj8O5ZzzltQ
         QSC1N1c8LJ2NPvM91hDhIDUio6a/nxNy6T/R+0/+cEkkWHqJxTipcdibBMN9R6T0HuK4
         5iNcnFpz0AAsBWj9WsGukCN8SbvGLKTsKKFyP1HCH7JcCaP5hUjGv3uhzjoWkNbVi3UH
         NjR4NXGn8vySsYGMoT93ng+rjFSoxluTK7tWCO4mk6MMA0H2rnhjBbSnK85N3zBJotiD
         +Inw==
X-Gm-Message-State: AB4q+uEk0hrDw2c510JeuZzBRgd7hW21LxTiarGo1h9kIR+kS3+PekNz
	oHXoNXtCf8GeTeNUmMUN04qbcNvoZspRZblh84qleyOYOZWkukV0Z0UBndYYw3TOIXY=
X-Gm-Gg: AZFdTZfuHcpBGNthxjynY+WjLMHcag0ljeZRl4oHnz2lVKuMzjlyS2+FAp4Z3AxvVa5
	AtZMOVwkyOuPyU50sZyjqS5Hah5vf+6Mm7XhsSomzE9M02VVDhiDDmoi5aYkepbFL2TCRXsaiuA
	dSjsJ+koUswoA02GsX/jd0s07XCPgd3CppwbT+B6nwItJyJtwmO2G3mQYmJYWh3iTkD9ggjJLPm
	MDsTZA55pHRqciNquHNs2HjmZyKeAE9FxbfzstN/Jf0UFxqtgxo1ER1aeXnVHY78bjNLxV63Fjf
	psqqk594YNMm8J1QhPLJEKA+vKivomqbJv5uQsgyOJlWXp1Rpj8XaH0xitslqF4YkT2oZ4+sOTC
	KI3Ic/iVKzXTI4iY2V/NROWbefOIj7KpJ3Tk/7vzWsA6bkYCEEzhI0uTcNoA9EMNaJq6x9H90i0
	hk8UHT/y0NRTN74dq1ahYuvpkejP1F6JQayKbPHWnIvdGd5cMY4xgKa57zZPGNi6K5EIBfW8nkR
	rJ/SHH9FgM8Tv9KDKpDvbbMxeHRZ/OVJLRspUIo6i00JZ6ZN/cUKLazQ0cs8rFp7vMIE509gRHV
	zE3905C2EDfGrLbqeukzDl5IQdPlwY9VT/vmvOgd35aiyTfXCSdqwOtuxc/5
X-Received: by 2002:a05:6808:180e:b0:4d6:9252:48c9 with SMTP id 5614622812f47-581f1f6674fmr4099079b6e.53.1797463168146;
        Wed, 16 Dec 2026 15:19:28 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5364641b6e.12.2026.12.16.15.19.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:19:27 -0800 (PST)
Message-ID: <82f65cce-b10d-4ec0-a3cb-897361d64227@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:19:25 -0700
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:41, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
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
