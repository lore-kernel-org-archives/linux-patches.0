Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406469;
	b=sRxt3d/IsbACnXs6ob40by7s90hMy8+W0eBfXSSNqa99ZNC3JKjRrTDAxBN7UT57fMRg
	 uOiU2xjiSei49CvNdsRjvUWTpIbElGAi+8ag8XdHKwUcAngr/kT7N2v4J7elV5QKEW3ew
	 LQ138eweqGSjRFIwSByqkMh8KiDndEEzzjhGciFCIr0G7+omxVWklxCVwiVjuTYC8FLLZ
	 xXTWulT91ELOI3R6UL4yYoPYKcPHjSq7U9Wt9bG3mxbviRrzuNpBWdGzHycWa2UWnnkW5
	 9ZKN5mOGtFLYQ9hJFyhEUEZGygeNP4zI0JxHTaml/xhepbC9CtbJuhT5fGgnnH/6yaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406469;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3o1QbxD3nRbt6hI3s0FxLkaO4e4BAL0FRGd6aJHwPEA=;
	b=KyC2U9va4za6NcUYEX7iGmpY5zP8D9QJq8YJNxq4hTvwCU9QjKzKi32Qm2BsEfdRVflv
	 cgQJ7XRYD7joBBS/9BOyNU8Xosnejt3yJlbZEQ1coVa1WoE/IeKMVkLxG+sOXwZizeLQx
	 gDW4WKpDZ5DX5TAY0f53oM+DhFMv86na/LZaHBp3tuBNrNGxpCJnMh7RXjTPpGLpIXHsE
	 QIUDOHP/et9BW7ELv135Wqkg5j266gOeYttKtipoFV/QBwfK/6dx2FuUCLrnlq+TzWvjl
	 e7Rdka2laP095mikPycrX6bqJjQRZJ4U52ytRpKD49eXfcskD+6Kse5PMvgVgpAqtCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxtx.org;
	spf=pass smtp.mailfrom=linuxtx.org;
	dkim=pass header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=wBeg9IN3;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2BD606A330
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 17:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2BD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=wBeg9IN3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxtx.org;
	s=protonmail; t=1796406462; x=1796665662;
	bh=3o1QbxD3nRbt6hI3s0FxLkaO4e4BAL0FRGd6aJHwPEA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=wBeg9IN3QACe/d+uY8Pal95qWgrDTdg6RGLWgM6IQZjLGCAzMwgZKfnek4O2QSh2Q
	 YyPRi8sDiWkwrzAszjq9LJbsBUK8xkmfupHIzOK+59MlMiWLP98bzSihE+CNQnrzyG
	 jtxdc/kFcxn+i78Kmo2mkBhuz7Lj4FPGAFWMUJklVdTlU/pr/k3NrGS5cTlTvcUBQT
	 yVJ3fSh99zxnbrGItbp8kjVkeucjM/Gh6fLEYClC9zZyPUzt3nSZ4ED/2B+TLvudHw
	 ZAFtvFbPAyWqqnPVmtAtUCUNRjjjQhBEQMeiOo6i8iuCdnEg6R+immz1qlTDv/JpWZ
	 7H2fl9ZcpV52Q==
Date: Fri, 04 Dec 2026 17:47:37 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Justin Forbes <jmforbes@linuxtx.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Message-ID: <axL8s8nVzChIDCGc@fedora64.linuxtx.org>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
Feedback-ID: 225434474:user:proton
X-Pm-Message-ID: f5f7387fc5fee572ac00e39d3f438e73ddd67cb3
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

On Fri, Dec 04, 2026 at 06:57:44PM +0900, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>=20
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
>=20
> The whole patch series can be found in one patch at:
> =09https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8=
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

