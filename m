Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941140;
	b=NrULefC2b+MRgD2/8FdtWD9fwNEWnvXX/Ab5aYeCI2oCy2HHIWPeOdS9lRFXI0Ku8WgP
	 WXsB0y9OEgyGtrwRuH3iIg3NjFNys6KuAhJAcxkt1lVpjOFdRsKo/A/P2+i1W9wznnGcL
	 RByhNxZZ/fYjT6xqJgrXWLikT43wls+P+FaItRloUQ58tdwi+KCwMO2KLuJ81MPJn+Gml
	 +6hKOlBdenf3w2Au/PdAYPyJo8VApWL94FrB89/o3Im80OEAx4CGImlwFXWJMFKZ0dj/a
	 9HF/oofcPrbI+7xBivgm0Nn8hVnGyLKZbd9h4hKWQrpscdRjafEyct6+kR9wKKScsKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941140;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fYKKp16E3J81/eMpQhGtepIb/R7q90qEdUuhfd2XK8I=;
	b=YXOd7fcSpZnDhHEXkdfzf7VQqLMhg1unqnVDy1GxHj7iq37mTwFbED1iOulSCXvldYMi
	 5+FLCHsRJiNxIDnQeROeAD1JeP/pynNsr6DvCfT3BE+UFDZM0Po3dvjAIIvvXyqL+mDZ0
	 ubvEp69bwV8gn3HYrCDXGR7TZmPa4Iby3I4Dc10VdALSPp/IqQZEY1Yu6aPm+peH4E2vd
	 s6zHIvslYfuSyuJPKdxBkQgmVZB/4B7X8YtnQPyxg726TrOIRA+5rnwsK2bv0/UsFvOh+
	 wFDBeSRn6ApJUrntdBsdnUElvJ3rzkVPBVNyzH/ukoyLj/48FtKpfbvbk/oTUF55zLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxtx.org;
	spf=pass smtp.mailfrom=linuxtx.org;
	dkim=pass header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=p5mAH6gY;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872BF606A327
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 22:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872BF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=p5mAH6gY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxtx.org;
	s=protonmail; t=1796941135; x=1797200335;
	bh=fYKKp16E3J81/eMpQhGtepIb/R7q90qEdUuhfd2XK8I=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=p5mAH6gYloeLjk7nt3pS8uX73JbgMcaF8IEEXq/e+g53KfMlvMv2ug43lq3pO5H5q
	 wO+4naYGBasMZwdHVPFoO486vXUwm0GEQ3MEpjgZHLZaEOV+OaiexELPFofJ8SHYEY
	 1MvfYgyCgfvTM9HmenYePQUNj4IUY8y70cnXdYCOCCSFR0MA36HHuYMTebJBJEyVdF
	 sftMN34pVXdGWU9lE24HM2N3KRXQpfXQjBDx8Piljt37eA38yIqQJ5d16K7YviCE6u
	 WQCaIevY2RLtR0lmXSxL+I0u+WckVLvU0eq1/lL+uWa6p2SXtoWZhzizF2Td3K1XPX
	 532KmGMC9VcnQ==
Date: Thu, 10 Dec 2026 22:18:48 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Justin Forbes <jmforbes@linuxtx.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
Message-ID: <axslQAX6Tve_oC2d@fedora64.linuxtx.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
Feedback-ID: 225434474:user:proton
X-Pm-Message-ID: 28ffaf397b1c4f9b5b2cd104f24864e19a459827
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
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 02:32:27PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>=20
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
>=20
> The whole patch series can be found in one patch at:
> =09https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9=
-rc1.gz
> or in the git tree and branch at:
> =09git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.g=
it linux-7.3.y
> and the diffstat can be found below.
>=20
> thanks,
>=20
> greg k-h

Tested rc1 against the Fedora build system (aarch64, ppc64le, s390x,
x86_64), and boot tested x86_64. No regressions noted.

Tested-by: Justin M. Forbes <jforbes@fedoraproject.org>

