Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913031;
	b=PdrdyIA70EWc+LzrvE/M6uyo4KJY0f7V8LiScNnxrZ7QiMJ4dNkw20hSz8f/BfhZFe/V
	 8oD06FUClLc7Ibv+DWuUY3GYKGFHeAOExmqSprN73Qvu+tOE34OJCmLEIR/7hPzrThlCR
	 m7JlxFdGdVfRqFea7bSsIsDtSfoUSBJKb0sLO20xS6edZzosv7i4xe+LpVkmTPCIw1RyM
	 AWZ6k+8ZqWX3XAEX0Go7w+A0klZC22PIIHLLLLkLRVHIyktS5XGnNAdz7AOcuY1p2ZN3i
	 8897s8xVL50Skp/oMCBCb+ARZd1tExbYbn863Z2Vh+UEa5IRZCE1yJC91cUIO8Y5ePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913031;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=fAP5yxNsq4Lgklu+ff3RsQ1fhTjpN5P1gJVOPXGrEPQ=;
	b=om/on0AQKes2LLiQt8auvHjDPAe9vRVApRuIVM8EmGmcKivPxxwY7eRYeeZzSi+fF0Zx
	 vHmLedLLnJuyIzqaZeWT6JlgpAz79hDSzrFwrY4xrq0Pujrb5eH/zDU9B8JZba8hTT/Di
	 vqhpIjXqzwypwbW1cV2P2GwzVuyBEvtBJCWl2hcmDt65ObUfwwt29Af/pH3rYrCMCZcuF
	 JjVumnJNY26SUwPMAyhGvILK345msD6YL/FeY1wRZfgzhHWfvoGUe0+oVNYO3zBrYy6gG
	 s374mAqurJsghEXNxf+XYB2jJFEp4eJBqRCR7IGG3zIA1++WVY3e9cJ9go5QL0IfeQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GtiZXRUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6B0606A33B;
	Thu, 10 Dec 2026 14:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GtiZXRUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C15D1F0092B;
	Thu, 10 Dec 2026 14:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913030;
	bh=fAP5yxNsq4Lgklu+ff3RsQ1fhTjpN5P1gJVOPXGrEPQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GtiZXRUHWwyC9ksFI0Zkqv1le/ll3T6k5Lpp6ESFusr6/9GmCh3OVxQ1XDAFNmojn
	 /i5s4o3iMsKOJCyym2gO57S2F3rf8LhplNCHLFwqMa2kuk8vDgRfINwV5MY/z5NPqt
	 bgLhFK0mK7UevtieBbHNVZkXMteg77xFlc8a9BJ8=
Date: Thu, 10 Dec 2026 15:30:20 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Brett A C Sheffield <bacs@librecast.net>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
Message-ID: <2026121002-automatic-undocked-c98c@gregkh>
References: <20261210134019.829754986@linuxfoundation.org>
 <axqzBHb25p6Tev8v@karahi.librecast.net>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axqzBHb25p6Tev8v@karahi.librecast.net>

On Thu, Dec 10, 2026 at 03:11:16PM +0100, Brett A C Sheffield wrote:
> On 2026-12-10 14:33, Greg Kroah-Hartman wrote:
> > This is the start of the stable review cycle for the 6.1.195 release.
> > There are 443 patches in this series, all will be posted as a response
> > to this one.  If anyone has any issues with these being applied, please
> > let me know.
> > 
> > Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
> > Anything received after that time might be too late.
> > 
> > The whole patch series can be found in one patch at:
> > 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
> > or in the git tree and branch at:
> > 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> > and the diffstat can be found below.
> 
>   CALL    scripts/checksyscalls.sh
>   DESCEND objtool
>   CC      init/version.o
>   CC      init/do_mounts_rd.o
> init/do_mounts_rd.c: In function ‘rd_load_image’:
> init/do_mounts_rd.c:277:9: error: implicit declaration of function ‘init_flush_fput’ [-Wimplicit-function-declaration]
>   277 |         init_flush_fput();
>       |         ^~~~~~~~~~~~~~~
> make[2]: *** [scripts/Makefile.build:250: init/do_mounts_rd.o] Error 1
> make[1]: *** [scripts/Makefile.build:503: init] Error 2
> make: *** [Makefile:2040: .] Error 2
> 
> git bisect start
> # status: waiting for both 'good' and 'bad' commits
> # bad: [d4daf846945b7d1ca7ed85939d5a0ecc163723f7] Linux 6.1.195-rc1
> git bisect bad d4daf846945b7d1ca7ed85939d5a0ecc163723f7
> # status: waiting for 'good' commit(s), 'bad' commit known
> # good: [4560fa720c48d7341a248bbd0d722db71ba6b421] Linux 6.1.194
> git bisect good 4560fa720c48d7341a248bbd0d722db71ba6b421
> # good: [c9d91c9568ba5e7ea12ef9f0cf79a9a86f74b9c9] Bluetooth: validate retained LE Create CIS command length
> git bisect good c9d91c9568ba5e7ea12ef9f0cf79a9a86f74b9c9
> # bad: [08fa167bb8f642524f384895c5d03add4cf677eb] Bluetooth: L2CAP: Hold incoming data until encryption key size is known
> git bisect bad 08fa167bb8f642524f384895c5d03add4cf677eb
> # bad: [36dd0276b06501c56a36a18cdadd62c9955ac8a3] wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
> git bisect bad 36dd0276b06501c56a36a18cdadd62c9955ac8a3
> # bad: [50410f46dc28f298e56799824431a3e17bdde867] gpiolib: fix fast-path cancellation in gpiod_get_array()
> git bisect bad 50410f46dc28f298e56799824431a3e17bdde867
> # good: [cb950f67a18c7a8e59b1de0cb208bfb09aed3d5d] ASoC: rockchip_spdif: select REGMAP_MMIO
> git bisect good cb950f67a18c7a8e59b1de0cb208bfb09aed3d5d
> # bad: [beddc986431fec8af0e9e5f12f06e6e563c4e5a4] fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()
> git bisect bad beddc986431fec8af0e9e5f12f06e6e563c4e5a4
> # good: [be88fa7e23df0f2d8f26aec9dd31a26cf3321e4d] bonding: fix missing down path on speed/duplex failure after FAIL->UP
> git bisect good be88fa7e23df0f2d8f26aec9dd31a26cf3321e4d
> # bad: [467159a5151455b82ad7deeb2cafdb33a405fc8f] initrd: flush deferred fput() before mounting root
> git bisect bad 467159a5151455b82ad7deeb2cafdb33a405fc8f
> # good: [71fbf1484bf0addc066bc58478099deeaf7628c2] tcp: initialize send sequence numbers before deferring TFO
> git bisect good 71fbf1484bf0addc066bc58478099deeaf7628c2
> # first 'bad' commit: [467159a5151455b82ad7deeb2cafdb33a405fc8f] initrd: flush deferred fput() before mounting root
> 

Ugh, why doesn't that show up in my builds?

Anyway, now dropped.  Need me to push out a -rc2?

thanks,

greg k-h
