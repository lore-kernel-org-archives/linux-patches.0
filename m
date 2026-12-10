Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912413;
	b=ogt5eqTFMG9lKLFuMU7sMZkCQKgD7LPLvpzkTT1lT3RLNpAkL6coU87ogeejjWZy4ngq
	 zCK68xsMmYuukBoQRtR8hXh08LIQR89yJL6ij0kBKOiq031tFiKQUi4B/JMYHuaPf0sFO
	 AWaZWEBO5Hs7gXLwR12uDEx6C4IKKnYe0sGp4E2EShKM0p+ij8MNErvO6EwHarWvRLNMH
	 LM850qFQAbRcxgfBe7dkGn8/nttjNuxmsJmxhP6dGJmYj3CbnoCGtybR4cF+FT8F5jcH3
	 ccoPuc5mxcRGDzwobLZ6t+vKMcZ8O2kbHWbPqcoquvXCoJbA1njq5S6dPrGxTdIen0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912413;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jpLlHvbh/VepAOY4/+EOgTkoJnfaZAFw39HWS1+EI+I=;
	b=lDOXZ43hf5vYKLY7bL2i9ojV8te5sHguSS6PKusAsel+QtvvheNdZErD/aMiRsmGXPs8
	 jDOgwGIz+XteGeH+Sp3PsWTh3+TeYFIE7LRgbpgnngA5pUrZa0UY1A9pxGbPaxA/Yf1Vk
	 4Iuc9uNJUyEmR30lF+9dJcLnaIVM4AOzuRSoZsCiWLDQEIcNrT4zTzSZ7k1yMUn2Iked1
	 CXNgLg7AXnO5k5SGHZq2vGx6vyEqaMbQoFgSGvNpEgQfjBkFDyZhp+yb1MgaVjtfeft6k
	 OMsKpj6qfTTspVlGOdDgd3ZjLTzAF3/R6LaMl/rJtyrrFWImJZmT2Q7YHqypRc5t8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=GBhlVqk5;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7723606A31A;
	Thu, 10 Dec 2026 14:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7723606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=GBhlVqk5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jpLlHvbh/VepAOY4/+EOgTkoJnfaZAFw39HWS1+EI+I=; t=1796912411; x=1797776411; 
	b=GBhlVqk5JGoee6QAUhPXjE5GzlNUERKo8bwJew7BOss+wyfdGkOX66GwjdUyZ08L/n8OsCFwwf/
	f5o1HTqM2PZAQ/0tPfaDdJ185cYZ3U8biwIyQi6e8uF9b5V2lwrX92xeNsm1Y98FiOVm003AGYgWx
	4ZzzlWpYx28+3NrtCHbMW//+oMCucgb7VONNWK7JDtnpvzrUzb0n4bg/d6EMYZ1v7HzAH48kQdvdg
	7TNGoV1qujoKBgJ1zeSg2e3bsYq0O2+xN8DonJreNekOuuwXTvQBBsXNGhVFrdVjIeDOgOc3cr/qc
	P5jh2kYcGZAV48t8ZZ0JKAE2EVQeJJM0/pAw==;
Date: Thu, 10 Dec 2026 15:11:16 +0100
From: Brett A C Sheffield <bacs@librecast.net>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
Message-ID: <axqzBHb25p6Tev8v@karahi.librecast.net>
References: <20261210134019.829754986@linuxfoundation.org>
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
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>

On 2026-12-10 14:33, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 443 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.

  CALL    scripts/checksyscalls.sh
  DESCEND objtool
  CC      init/version.o
  CC      init/do_mounts_rd.o
init/do_mounts_rd.c: In function ‘rd_load_image’:
init/do_mounts_rd.c:277:9: error: implicit declaration of function ‘init_flush_fput’ [-Wimplicit-function-declaration]
  277 |         init_flush_fput();
      |         ^~~~~~~~~~~~~~~
make[2]: *** [scripts/Makefile.build:250: init/do_mounts_rd.o] Error 1
make[1]: *** [scripts/Makefile.build:503: init] Error 2
make: *** [Makefile:2040: .] Error 2

git bisect start
# status: waiting for both 'good' and 'bad' commits
# bad: [d4daf846945b7d1ca7ed85939d5a0ecc163723f7] Linux 6.1.195-rc1
git bisect bad d4daf846945b7d1ca7ed85939d5a0ecc163723f7
# status: waiting for 'good' commit(s), 'bad' commit known
# good: [4560fa720c48d7341a248bbd0d722db71ba6b421] Linux 6.1.194
git bisect good 4560fa720c48d7341a248bbd0d722db71ba6b421
# good: [c9d91c9568ba5e7ea12ef9f0cf79a9a86f74b9c9] Bluetooth: validate retained LE Create CIS command length
git bisect good c9d91c9568ba5e7ea12ef9f0cf79a9a86f74b9c9
# bad: [08fa167bb8f642524f384895c5d03add4cf677eb] Bluetooth: L2CAP: Hold incoming data until encryption key size is known
git bisect bad 08fa167bb8f642524f384895c5d03add4cf677eb
# bad: [36dd0276b06501c56a36a18cdadd62c9955ac8a3] wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
git bisect bad 36dd0276b06501c56a36a18cdadd62c9955ac8a3
# bad: [50410f46dc28f298e56799824431a3e17bdde867] gpiolib: fix fast-path cancellation in gpiod_get_array()
git bisect bad 50410f46dc28f298e56799824431a3e17bdde867
# good: [cb950f67a18c7a8e59b1de0cb208bfb09aed3d5d] ASoC: rockchip_spdif: select REGMAP_MMIO
git bisect good cb950f67a18c7a8e59b1de0cb208bfb09aed3d5d
# bad: [beddc986431fec8af0e9e5f12f06e6e563c4e5a4] fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()
git bisect bad beddc986431fec8af0e9e5f12f06e6e563c4e5a4
# good: [be88fa7e23df0f2d8f26aec9dd31a26cf3321e4d] bonding: fix missing down path on speed/duplex failure after FAIL->UP
git bisect good be88fa7e23df0f2d8f26aec9dd31a26cf3321e4d
# bad: [467159a5151455b82ad7deeb2cafdb33a405fc8f] initrd: flush deferred fput() before mounting root
git bisect bad 467159a5151455b82ad7deeb2cafdb33a405fc8f
# good: [71fbf1484bf0addc066bc58478099deeaf7628c2] tcp: initialize send sequence numbers before deferring TFO
git bisect good 71fbf1484bf0addc066bc58478099deeaf7628c2
# first 'bad' commit: [467159a5151455b82ad7deeb2cafdb33a405fc8f] initrd: flush deferred fput() before mounting root



-- 
Brett Sheffield (he/him)
