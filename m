Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915080;
	b=hulHxcLVLzXyuAdCd+ORcIpwWNIjKTxBkn8vhGJVMHHF9lPwMzxjfkxRlS1b/68FFn/7
	 6N0aysh1NFmIHCPp6Bfyyh/3YJwQpejDDGkcVL0drUx/4H/0ObSF6ibH4EHjWNkJ/xDOc
	 zXaR2iddfUwBEDp6f8K+2e8feJs4tHikizsWobt2B4y8MwjF4+kyfsMiUot7OnpWCsjWK
	 3GJkdjX8/GYg5ZfDc7DnVxaO/Xx9oYdAVFJl9qTg3g/6qgjw7OQnB8yFRbCbLBwRbYa93
	 l2+Z4FSo33qlvoog0eOITIt3d45gujOj9WOGqDTz10scwNYZ4qeEp66EtHQ2zGSZ+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jUquigI2dfa56Fl5jUP8fiFYehYNosxrZJMoNglvPK4=;
	b=xCu0A5PEtXGBdtYOGnI1HkoBp4IQT+l0sXrvVVIq2X0RS70Iv0UcI7zBE1DGafIsrPKC
	 +qn/90nf5C9zUQAViqx8iCmMgmSUtOX4ZNqnEEIJtqyKCY/oi/kT7NrB0ISmL0GL8jTmU
	 wKoIwCCtG4t6G75SETYqWqz0YhJgwyULcR+EWw7HZbYX6G9yZS9dugEczXJZsKu/RACpB
	 IkWmKyJchz4V2gAMAQSN4J3NuWasB9ztMtYpouoHD6VmpbaULNJ7lbVhkI864EJEhW4So
	 KrLiO86NH08JfNutusxg5vVpx99IAzGvon3fsTNfIqqIpFbCrABs5vs3xYswEW1xLJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCvaDMFH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2DE606A327;
	Thu, 10 Dec 2026 15:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCvaDMFH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0FB41F00936;
	Thu, 10 Dec 2026 15:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915080;
	bh=jUquigI2dfa56Fl5jUP8fiFYehYNosxrZJMoNglvPK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WCvaDMFHE3SvEcy3SwPUJJloReUSjvetuQ3Ps+CYg1CYJO+8xpJTNl/S3019X9zFx
	 4TbS3KlJE1IVTqWvVGRxiGiqmWw/cg1vxsHDXTmTIEwWTt202rJ1gwu7jxAdLNZ05x
	 TYVm78ekUXpNZ0rcYC/pP7uDDIBhDttyRsnLDWeob56MgA3tcqwhclCUcaLHTQ7BgB
	 +Fn+4e4O3A/B+C+NNyL8w1i5x1mzoMDBC2Spu87rzLW06UvIibl8eNtOXKtxxV4aOv
	 FpKueyLrpXABYruz60m/KwOnX4806lRyZU3UatOblf47lpa2eblB6vJ6hbYbAsAx70
	 JGf9zNlTyJbOw==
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
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
Date: Thu, 10 Dec 2026 07:04:27 -0800
Message-ID: <20261210150428.99160-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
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

On Thu, 10 Dec 2026 14:32:28 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
