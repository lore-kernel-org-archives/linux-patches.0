Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957568;
	b=dJTNxYPajrJID4zM0WJKlj26U5SSnn+jGkUXVRnQUatkctEnBmNvIA3jCuKfaw7AOKGc
	 tIM/8i/ap277LMKs4T8H64wfE3vYEGCYc/Fede03rfC67n/C+qLyT8GGP0hidaBUggMqY
	 vzOBM417jIiUDj/iZyEof2sFbE3QvZK8+cSO7qf6oE+kUSt7jlckcGjEaBPfTwCxZZ6vO
	 NCXibCtKu9NfzJeDsAVhSMJl/uqv1TzAssmkCcAQ23a1QROyrnGvKgPDS9RrQEENuqh4K
	 ymg2LB9zDofEcs+rSzhaMnj2Tho1Mvz/BETCmhhSGgcMYyUskrj++kA6Is/rwPtlmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
	b=NOF5jJsvP5Ppzfvz/RPlF/Zm4oeHffs6mykxhr5qX/ES+DcfHXlX4q7nC4f+fojkcusv
	 xrBQdhyoDFtSkOB+gf52uEbagcToSyRX2bQz5wf5IVAalwc1oBsUL+dDwVnDFM6TfJovg
	 0YnYOtuY9JLnWAmjum3U9PII90Nm7kLBi2nEiyDPJxUzBz1hpIDFpU3sqdic8w6BsUFRN
	 g0RM0U66ec4+nPTTNHEk5hZBflOv+NXuoRojvsWDhwGCZ5vVvtVJ++dYl1K8LckT8XlO8
	 HM6O1HIQERp/8nfTCa2FJYJwkXQ+6FXqUGMuRHbIYVDnIiiCysTqmEyOIr1p/a8YspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8jfRRG7;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AE5606A33B
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 02:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AE5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8jfRRG7
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so88453b3a.1
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 18:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957567; x=1797562367; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
        b=o8jfRRG7n9u18iSHht2mbK7lczlKF9aIEMj8JY6NurvT1tuAXk/BFNZRekESQxmpPv
         hYYXBhemX3RULyAvZjG5aNgG1QRfYJpOpWfeOFKc+cfvaTSAl23KM7hIN1puJBNTdml/
         Tg9IjqUcg5sCLSaQDm5VdCB1KoThQ9X+G17KojZpsP+IBcBarsJXNsHh/wbvAj+9l7xX
         MfLHmKHL3uOhKOS88Mej0IIg9r5vr7OWo5k9UzqekO21+Kxyjx42ojc4ZPA73H4y1bfX
         KLDu+fmuK0LfmmSAzSW63rQxxCzJpZx6asjwsir1xM+vOrZnTwH0bmTSnVyrkrWoYnrS
         gf1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957567; x=1797562367;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
        b=kKkxazaPgnVVTGBzenLbpCrdnGmUyqHeh/Caw2Ywm9G9S/oC1oHafadDOUKynTHp7P
         7E6rwlDsHBMWpsLKy7+hyMTt6Oi2lQDqQEdyjODs+LkEwzeZSnxXiJdhGQNy7EUymOgz
         Q/CSRPGjbMOSfvd07IWpJL+av7BVtcN01Of41OSi31XYc6U1stZ4k4BqoWxVvRDplcOM
         pydNLvc7ivvZUSqYEYqWoMl+xMUz2BgysdTUtlzoIzV4O6qoGlNbRWAc9tyPxzppi0O+
         Rzowyeev4VP8GqUWdyBXVRINOl+5CQ2rC8rW7phgO5TwW7W/+qMM1yPzYi6zTEKmCdLp
         q2qA==
X-Gm-Message-State: AB4q+uHRdjhiouMnbY0cg9bK9/YwK6wxzrehZJYjnAqMEDl/c6JLc/3t
	dUvL+kscwwWNOsKPOSBBgGo7eYIXPy2lny2a8Vwu2VfLtNtdgugswmhU
X-Gm-Gg: AZFdTZcQ9S2XDrjzOJFbQeDZDkIWL7rL8rX1xFnXuFcFXBfwKcTKnIRMmfyc8F4+9VX
	nNSWDP8CS7W/ZcnlLEuxmtPiC841mhTcz4B9v/YqcbunedzoVHE7vSVDsz4IsqGBeUM4m4nTJL1
	aQGfEptRKnKqP1syT9Ih3u3RDIEo8fRgj8sN/V7yUFFuLQmUiEx6jGq3QlIX630aRjQ/dqFHsVJ
	18ri7XZVZvXOe9mf5fdmpRiC8/XD/jF8sHbcM8Gqvvvx8uJ8fjWKBWqXf2+ir08Df9r5bNW80Fh
	XElI9izMsdXZhz7uw6/p7L2o71pbyEnHOP7TaCIEtn+5Co/iN2fpYDEMoW13/fUtUe64s0eoyq6
	SeSqaYypwPKYhHk2wMdjrpxGYfEiCoFS/ExWqZ5gkHFJy4AK8n0B1HZRbxOmUwYJBspd1MnPRip
	op1Up/Fh6bcawcQs1zwrxSFDc2SfK9G8wuLfyhRZOXu1lXe5IWWrEyhYexGybTbE96hFd98Cjso
	4wsBnnujuooU1t2XdTMGXmxE6W8W2RzGu89vPTfYJfUzx9/4dNpgCoSU3LmUAsz6gL0lJEG66Wu
	eZwrRmE/Cp4AIYTe3k3bDushSeLzVw==
X-Received: by 2002:a05:6a00:138a:b0:89e:9560:fc7a with SMTP id d2e1a72fcca58-8e7c79c3cdcmr1307843b3a.29.1796957567063;
        Thu, 10 Dec 2026 18:52:47 -0800 (PST)
Received: from [10.222.0.150] ([59.20.222.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2308sm535798b3a.17.2026.12.10.18.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:52:46 -0800 (PST)
Message-ID: <c12e02ad-8642-49e2-974b-13d4605ac02d@gmail.com>
Date: Fri, 11 Dec 2026 11:52:42 +0900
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 22:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Hi, Greg:

7.3.9-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.9-rc1-900-myllvm+ (user1@omv-zenbook) (OpenMandriva 23.1.7-1 clang version 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/clang 38624ca5ce5105706a6c3f4a4ed39f29638117d8), OpenMandriva 23.1.7-1 LLD 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/llvm 38624ca5ce5105706a6c3f4a4ed39f29638117d8)) #1 SMP PREEMPT_DYNAMIC Fri Dec 11 11:36:03 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin
