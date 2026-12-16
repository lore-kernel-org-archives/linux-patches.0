Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434641;
	b=5Q9FhI6nNCtMzcJgW1Pwfz8sY27kHMIaUSvCCJa61h2/t4Ti9iWQ7kn27adASNG5E+dV
	 Hc7g+Anv+HNdaD+r3wPHvpTScv4Bvbdl54vkY0V+tzJdS1RWaZKZv62Rh3DMnjr4OL8EI
	 KKmeqf1WILszIUZTe1/vNkc0OIWHXrNkl9nLemavS+zEexDnXjwXq/u82U/yH6E4QZR3z
	 5N+aFHNFWbIYnaRSEr2Ow0m+H9qWIC5TxhZnJqgeZzcFBxPtDHjqSBQy2WuEPCDvddDHv
	 V+Fheo04XsvJsfOP0U8c108gUSH9RHUlXqPQcOn1ifnQBAv+TsLnA90n8AoWhTf88hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kUo2IZ/Z0lMm1q1Z9QAps4ESYfPG6NCPvZDU84fUUXM=;
	b=JazOXC62PxlSWcmpKETl2pUABpSjsywaQljNGvUPG842BiJy1fYtIASzp1gxHZK2LB3G
	 aftzwiujSZHFD/TiO6J/mlcGlyoGOLzBDLa35uHDvFXTOavtpcq+gjjM/aJtTrjAuYKbl
	 vE4iMkFzJ8ai0+7tlbxqJpGSFpv4Xyv2IE9WFtx4Fizqsrfvu6hJZ0imTVZO8bHkhCDuT
	 r6d1/3xg05AU7Ju9hJWs04b8s8T5flvOojqOFJcGZldQGeQ3INChfFq6FWJU4b6YyvTJZ
	 gWKBL/OpjEaA9RAw4tvRJ6Vq2+iwg3skdeuEvHzty2X6xTgHITvy8ZQdyv7XpEq0Nrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWcpFnve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FD4606A33A;
	Wed, 16 Dec 2026 15:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWcpFnve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C64341F01565;
	Wed, 16 Dec 2026 15:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434641;
	bh=kUo2IZ/Z0lMm1q1Z9QAps4ESYfPG6NCPvZDU84fUUXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iWcpFnve1ep+S9NeUn26RU1v/oFshyewY4qP4U3/U9S4XYW2crc1CznM0iZnFuJkj
	 CgfgnVQMyyP2O7/BvIP5Z9Xze0cIGiLy0q6SNdn3HmBO6UMfriWeWabwKHj+haezPF
	 4dbVClOxDkudziN6kVnb8aeDYevs/z8oWtO6uPH32p6pwkrPsCuihXc/LMrmKP/HwA
	 BfW7bTvid+Im6a8QFC7sJze0iK8zel5H3iT0Zysd6adYeZLOeB6IGPX24m3vdcnidF
	 7IuGk3Q8J4HCvnkGd+ecRNaJZxgx0wb8Kc/m9zXf352DkkJ15lSrDofyycd0qT+sAh
	 UmgnAK2R3ibuA==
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Date: Wed, 16 Dec 2026 07:23:48 -0800
Message-ID: <20261216152348.119967-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:35:41 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
