Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996463;
	b=HOQQF3Zg6kqDlPqsfjcQ6+u9zOMPIIiJlmR9vQxIDIrXlxdwd29olZzhoAkDGVxJ20/X
	 G7zmPgDiIxZVlqPhqS9n3WFf1FnP0qpXwoFLclc7lY4ko2bQxobpKYDZMfdfME4cCmHV0
	 YPu8onVdcuzgMdvmzuDk6/r0K/cj+I0uks8PoSS5Kw+xryNKNMtFq28+pUO6P7CRSvbyH
	 o5GMyt3dnZGG5hkQAeARxL5nQ80lDUlXXy6wMMfHUDcz3kCotypnFPwV2d5HkMfp54UcK
	 TyZM2P2wRPntCIroOtpqv5glRkH+lCgoZy1MdKNOxmQrDm8Te7lGxf+K7Mt5TKOOd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996463;
	h=Received:Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+aTSJrnCvZxYL9wHOUXWKobZfb4wlbNK4K9bE6N3qU8=;
	b=xJa+MHwX4kSMjl2qXsT0sOCiA3d3WIRTdRaGPeP+Wof6+cyeGQSYPd14Kobgd6ullPz6
	 +e/fDoV9qEEXdB9OYaNjllELSrOjri5/Ky6ZHuW6QvO3Dj+Gx6BLhRvQWr8iPEtvBcgT3
	 o/EOLGz/qnt7Urw8sXNRLg8ZZhbLqLXWNM/Ve1uv7TXu3hguiTQ9kJm7dlH+IoUBqJnBV
	 WSjwvsVY/7oHZwP4SghsaoRl3veE+1D2+cvdsO+5vAqOYWDNzr9ktMdyejWd29f8erMM3
	 vN2HyeAC9aTlg8nhwgGbsR0nPtNFs/3YXdPGBjGbig8zrXlx/dUSGAJ8K2ZrUskQbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4994A606A6A0;
	Fri, 11 Dec 2026 13:41:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2C31F00A17;
	Fri, 11 Dec 2026 13:41:02 +0000 (UTC)
Date: Fri, 11 Dec 2026 14:41:00 +0100
Message-ID: <165a6432861a1aba5136302d03b16cd2@kernel.org>
From: Thierry Reding <treding@nvidia.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org, linux@roeck-us.net,
 shuah@kernel.org, patches@kernelci.org, lkft-triage@lists.linaro.org,
 pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com, linux-tegra@vger.kernel.org
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, 10 Dec 2026 14:32:27 +0100, Greg Kroah-Hartman wrote:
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

Test results for linux-7.3.y (stable-rc, v7.3.8-510-gceff6c9632aed2)
    11 builds: 11 passed, 0 failed
    28 boots: 28 passed, 0 failed
    166 tests: 166 passed, 0 failed

Linux version: 7.3.9-rc1-gceff6c9632ae
Boards tested: Jetson TK1, Cardhu, Ventana, Jetson TX1, Jetson Nano,
    Jetson AGX Xavier, Jetson TX2, Jetson Xavier NX, Jetson TX2 NX,
    Jetson Orin Nano, Jetson AGX Orin

Tested-by: Thierry Reding <treding@nvidia.com>
