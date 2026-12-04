Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399403;
	b=HlszPb6pysLgZtM+abu6rj6PbXV2BQgpqw7xPVA+Cl4ZNv2kcU90ztIAzVi6IjGQ/AYC
	 zmNJYat97KhcMtvahx4z4uIyrmnq8EqXNGHybegej/PH50O4cTjenYSimPoMEbD3eHm1W
	 XOWaX+fxwj9tsmijc8Q396FQn+hHe1AOBExDRi+S1sFaF7H0HtapFWZQK6bM+bfspWdSd
	 s9WD7eXjoZXZ6yZ8iGrqrbDY7zOXYm7GuviGvdZ0yxWyeFVkfx2UD1uI6FDdUtYQi5q45
	 fFc1lr0zaVxUPixDTx/CgXIhSViIqbkfcfmKyVtYhWGW8KAw2xNlQugVjz/T49rXBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jSWCpLdKWiUuJqbHT3ZrLhQxkajUwYLNRv8NoEQ9dUY=;
	b=uCuf8rYXrDcR3+7spkPvL5Bx3oJIJ3lEUcS0VEebG7nPfyovPOKvTlIW6eVtYnfWiuou
	 I9bYd0s4bLFYRk4UyGffe+mTEiaYS+jx7lB5qCX9kIQ4mYh+uuIUKS3fdPbt31GhWfyZc
	 OjdF3V1hh0WM7Y9Ie4Z58fvd77q/KARF2Opsa+S3Et7zetIKfHWsFUmkA44gcMG/WmzzG
	 rIqaYWz2eRG2AllRdJeZGdnV7Gbf6ON53xzhsepZAvdbAmByRWxFrApXhNrLZLBdDRG+c
	 8hA63UFMYx2VNtFAc5RH+rvW8EmfwuCzNdJ3FvLn7+hK8WnTntXpOY7VLpaRJlIduKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOyzC8ld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BADD606A332;
	Fri,  4 Dec 2026 15:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOyzC8ld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059DF1F000CE;
	Fri,  4 Dec 2026 15:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399402;
	bh=jSWCpLdKWiUuJqbHT3ZrLhQxkajUwYLNRv8NoEQ9dUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jOyzC8ldSEDWycYdGT7jQbp/klN7tCDWjWlPfYY/j4ZDkUbKm9E0MAqFPNhD8vfJ8
	 GGTsd4TUIphBWkIxVKNKBf5wjagTAinFysm/u7s0L7XrGZNGmTSlIKSaYVwPoimLfw
	 sXdy+HKZwK78mPqz2VPOUWvRw02eRzxLK6rvMsm599Slc4xwu0nEQ5K4/lwJ/zHTY/
	 gregRWORHDEzzmLaZIPumrbv5Q9Rv5kw2s3Mevn9SK6kJ/c7blQp5/yTat3i8gvPRK
	 /kQrrSC+jb41fp2QXrqcWHIz8fyBTRfjLc/CL6bYOM06gHpULQ7XTz7LjGH0nwmXVF
	 Fb5ZHOx0R1Vow==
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
Date: Fri,  4 Dec 2026 07:49:54 -0800
Message-ID: <20261204154955.26287-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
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

On Fri, 4 Dec 2026 18:52:11 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
