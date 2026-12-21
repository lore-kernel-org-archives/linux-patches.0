Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897410;
	b=DSmElBLm8RuKlmdoZio7hIyOshgUsz6IATnWjNNJCRmZw+d5FlE35kZDXk0xB+/rcHNV
	 y0v8qW9m67FlSRcOpde0UFfuUjyuWq1ysut8I7CFxmflxaIPpo3+YLYVp9dpq6h/PIYeY
	 JadbECPVQtM+UfN3ZbzDj+aOS55gpIxWVgiV6cRPBDsHknFUBTomemo7B4EX10OgsEDg2
	 qtOeE030Ou6U9nd7czHuCcQkY7L+1Rutl32xv6pEM0EWkut+OpXO9tipPi0oBOGZmaHB7
	 0MBzvaNkNeCBwx2wv7XLj0/LAMYf8i6EOL9vvFvhMlFhIZ7DV1sYoT9JkZNHzJveq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CmwO0yBYtPNFr+Nu1CRpCmvHL2ty5VUOe8ko+hsSZh0=;
	b=GYHK3HGeRqtfMMOyiMbB8I5H3o5XgQmxMqWGKIaSUOMjlwtF9v4WLn2tpLQtRjsQXmVC
	 8xs3TK6FPKZGkIasJKwTjxJ1NcvN30kNSHzDloSMNqe0YjUaynIbg+zyJqtQBSP43ITKr
	 uXm2RDF4t1ckOesf5msIOMYLPMvTyfCAeH0ZsUoblysnmRvUH7nr0eoM1rQopqACvILfD
	 6/lLOB+2REFNSj8W4ACi8ABFIFV1djW/WnO+Cuk3zKGoExgKdbuIhMnfFi3eArUNF4K6U
	 HGp7vTeyEH5+vN9CScF5E2SQXhCzlBsuB12bnnsjL6EQJEPFvgGs8dHdAyBwsDYCrbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGvl7fNg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4D7606A31A;
	Mon, 21 Dec 2026 23:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGvl7fNg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7C61F000D9;
	Mon, 21 Dec 2026 23:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897410;
	bh=CmwO0yBYtPNFr+Nu1CRpCmvHL2ty5VUOe8ko+hsSZh0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GGvl7fNgTeDPnXO8y3FfWf+/T74PLl8C6GtipI1QtVrYsY2qN4+b2Kz/ggXrFiKDm
	 yS7Ik9v5BGqHBwfZepeLc/xEHKDEutFxhOfNGJ+xmHOmMXV4JX+GnZy1HQVRL0vj6/
	 9gVHBIFlhX0B3ZfoMjyekLZd8ckj8QpqaTdbx34R0Mn3C1tZb/feyOF/9GMiiHPTtu
	 wH5g3KeDFHWmb1FXrVvzLkFSKlzVniDkXwfTKcVhMlt59fSZFc3BcJfqga4F2FqOHm
	 GqPfXT+RofHKHTlmgoUF7M9C9bz/EO2iRMzzwJNcmBnPIeht2lf6iFtY20BjoKYlxK
	 yVYc4dRjufpyA==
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Date: Mon, 21 Dec 2026 15:56:41 -0800
Message-ID: <20261221235642.25554-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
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

On Mon, 21 Dec 2026 16:48:20 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
