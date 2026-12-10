Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944807;
	b=yhNhksd/qMCaJX2KesPLsQwBd/CtXIQiqysdPsRBZZTumu/2NGm+nHx4AyLSuP5A1vzr
	 jTXtT1PXNBaxw3IiSr3ALyngT1WzZucBiCyZlseVPRfZ0yl2JVcbD4C99WhdVXeNiNed0
	 b2S/F0bmbaEoCqla8gFEZzBc0vKwuHzm2K76e8YDw0Sb7lJvD8oiEw14q3inzzZp+TvNN
	 3BTv+pbVHDOkHCbx0x57D+eQW/gG36Bn8OeR1W/CAI/Dy92x1aTaKRKqTFyIpVJTL4lXt
	 8++4Py9WBwArLvcz6/jfW0GB8ZD7YtuVEyhezmrw3A/vEaYk5s8kjID9biqdBUFgCzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944807;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=QYYRWisn8lwZZbWNb7b2HrFYviTQtCvWNi5jGBdSzfI=;
	b=XkDQi81l2d6jWmKNUoDDQiQ3t+Jp4VTJibjNxXTdNLagCSnOaAiWHbGGkZlDmV7w8a+a
	 zK4wSXdfLm9RrxktnQTnCbe/SMyci5Ug26IYA8LeAyHCU7N4OsOzkLu00AfpB82MiZ85E
	 zhc4yVZUBctf98B6Le4LxWlhBrMWmkrT7qNoptF93uRGqzhYVcnXKh7sOinRSbEg94nf5
	 GAbvwJuHQX55UJF0kA178WgfZhq2cuwNyPL7zxdXKGc35or4s2xa5o5T6vtBQMbmnMofL
	 59MOs50ebT5VWOESEWtaQth/T3QY7MbW0fQ9GRweyC4rZxNQpzlbYyg9ZpdaVdI+4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=pX0D4hdW;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6283606A31A
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 23:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6283606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=pX0D4hdW
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 5BCA41FB97;
	Fri, 11 Dec 2026 00:20:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796944805;
	bh=QYYRWisn8lwZZbWNb7b2HrFYviTQtCvWNi5jGBdSzfI=; h=From:To:Subject;
	b=pX0D4hdWSwRqcNgXDE5SEOR+VFMSFMO3BS5Dw/bvUK08JCQhIs2ThEMEPFE5U94B3
	 AlVEztgNG6nCP8MqMhKguJo4f/UklnHNFa8Ctl9+7ijityatQirj8Okh1l8vuaMgen
	 BAbldrgWVnIWw4FXtswd60jqNB+WnFeHi2XlL3cYQ5aDan0elJT5jHG//icTPZMEZr
	 dK3A3U6Iy5nPPjDlQig9pmBvSMe+JGWTp/Cao3+daetzfy9bt178e/P35bpm84wSYF
	 WK4ts5m436Fp1HwVKJrFlcQ5gRsPDfwHamOSzZbZxto/6B3hRgYUN+37Ff3K/i++1n
	 JgK8u/ZfbXD/w==
Date: Fri, 11 Dec 2026 00:20:03 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
Message-ID: <20261210232003.GB241439@francesco-nb>
References: <20261210134023.102649807@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>

On Thu, Dec 10, 2026 at 02:32:28PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>
