Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434686;
	b=pCqoXKaOu8qTHRL6M9z10JnKt4JiS8ZzRalKlTBwsxrMlDtUisU2+uXow/dz7nQh8Slq
	 rWmyty9tvGq9MdZF9TGzwJ06bdVc97l7B8VInj2yBpqZlGJfcMDc7H+1P0PkpwsqvSoHr
	 tCI+4EATtd/8zVA16ljmfNeo/J+GCAj9oXJ4XHsfNma4x9bNko86O1wkY5bUo1KaOD9OF
	 4peck/pKhgIXqH6UqI6BZM38FPZ5Dp6dJ6C1fg8o64cTkcB/pN4EJn74qGiJFTG0garT2
	 KKkucpLs6mqa771dyxMvo/x3LGHcuLNaue0oUGfa8JB6L2RAziBqihPQcmV0/68yV2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SObkicAcYN1zBub4FTwwph+LS0G0yqq81DljG2tF8eI=;
	b=APCfQIHrTW/Sum2cz81+eewa29WrVE3KtML2mSstX+xJ3a9JfcNnS5cOz47pG0uDl06D
	 GQcz04AFu5NxLtfYnM7Du5ZaK5DFNVa2f8fRmPNgFBHbKQwHTVfb7lj9i7FDjR7GIbfpu
	 aKUxbdXjqotuite3VHc3LxR3BOoN7mp1IdxAZYdQL1NnV7s/pSHMdISac+D8Q2pohcHnz
	 j5sjZMXuIuQ3kHN/U3onuItlJXp58pVEzIOkl9XccICqGffpmoIBlrm+BQLLyeC/bRRP+
	 NvUQ0haqcmRRZTf+NsdhKZ18PR1QVLBti6Dc3wrrgJGrto/Wf8WfoOHzj+pmAsYnJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZ0INw05;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC81A606A33A;
	Wed, 16 Dec 2026 15:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZ0INw05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94911F00936;
	Wed, 16 Dec 2026 15:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434686;
	bh=SObkicAcYN1zBub4FTwwph+LS0G0yqq81DljG2tF8eI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CZ0INw052ruWFAK3fuYSF4atL63bbZZu/7KSPkFeXbAcd1ukwSb/VE219ps2rGZaE
	 UJISlWZ1q+OaOv6gaXCdWYz7LHLaCOVRAStKeIyG819Pt1HHQ0nLs3NqNB7kpY6uRk
	 rSFdKbg4NG8J3NHekisslPmD42OT/Zp+RjLwdscZ0SmflHZU4DkfnmlZY+iu0CwtrN
	 nOSx/6M5LHaBoBFZbCMw81HSFlTbc2JR0XRh00cj4MTeGjsirVDfuT/YgqhaHR29bj
	 TbCRwr/9bgsUt8UPUp3PdBxIMtd6GlYpD+eGu7gQW8KXpuyV1kS6gwzsAjtGJThSwt
	 6Y3JbEg3NU9Sg==
From: SJ Park <sj@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Date: Wed, 16 Dec 2026 07:24:38 -0800
Message-ID: <20261216152439.120128-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: 
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 15:37:39 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
