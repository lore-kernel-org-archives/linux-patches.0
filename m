Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015402;
	b=O5yoyQVnANVz918+QFngq4pCTsbSMGflNsNYTvWE8xnxcfZoX/YLkjf7FFjelg8mPgI8
	 dAiUxb8AePLMenwizXV8vbgyylOBaLEf35N4k7FFVygzb09hE38HtmusBnTddU1T74phB
	 akikZSAZIBvCgCnT7Kdli6BqpjAVASz3+RiIL4cCQF8NHXkDYtK+C32EjnVROWIIEg6D4
	 4jWo6Rao8TCAC8QQkN2feD2Ci5F1SiHacEUnwBTlxrcLVHUVIKojO3xIUCuv5r5dQ+ZTS
	 KRQEOauaBi1+kt6ueSJ6VFfH01in5M/0lAuqkiCP1uwchXmE45NWaYFUxA4EqxNw0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3sVK6f4oMYMAT4ahJROMcG2Vg9wem8YeyQvg1Y4Fcjc=;
	b=I8/l+yZhGIpZ/dUviQzcXGIoip9beMBsSGVZCxz5TvEw86IKmbQ268y3MAi/EWHrQguz
	 bUb2Ox39O0eNMFu2UMWTrne+gruJ7ytjMnhrVYJNM9dvkOWalvzp+fSUFYGy407YQ5EzO
	 oUM4y8Lehp3dNl6GrXwXCz9h7u7kbN667b7xm0d+U6JlaVrb2iX0Mcuhugp3rmn+iURud
	 pOrQpbtRRx/HfCuG+6j3spT6Q4Y2+n1Rppylf3qR20v1P8kBcOdkidhAQtKE5G6/7qAUh
	 SgXrEDAenU2XHVMAeNMeS0yiJqzZQ8EUESMRHfQ/PpskhNMaeSN+PP4OJ1UjPmI7HzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp4jX8e2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A84606A31A;
	Fri, 11 Dec 2026 18:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp4jX8e2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 716101F01563;
	Fri, 11 Dec 2026 18:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015401;
	bh=3sVK6f4oMYMAT4ahJROMcG2Vg9wem8YeyQvg1Y4Fcjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dp4jX8e2/G+9lGnlpdwh0Ek1DVop2IFvKK3xQ9Uee7fueG1rjt7NFlMUaJ/3QGCpc
	 EuTIvQU8a2z3wDi0MGufCP8LJBYY7gtXJTGw7aSewyMAZKjcs9s5F5r+BzBqlKzQeP
	 4BR9dLwDNcvElIEAlNXcN1BjKoyPLR7EFREFlVO6uiI1S8W5R+ncm+dgl/iEh+rv8I
	 AauHdQFyaP/RUMLQmfTgZ3lyqHVH/8FElM7IQBtq8OegEtKyOB1JLhTuUUicgQ08+L
	 Zl51qSVmdnpmBr9Iuk0ibddp4fcuymabkSnia8Bsfdv5Oc5o2vre7GTkJs43+gWpvj
	 uldkLQ3Q2YAOg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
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
	sr@sladewatkins.com,
	Peter Schneider <pschneider1968@googlemail.com>
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
Date: Fri, 11 Dec 2026 13:56:15 -0500
Message-ID: <2026-12-11-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bd5a6874-c472-43fa-9b15-b45e211fcf12@googlemail.com>
References: <bd5a6874-c472-43fa-9b15-b45e211fcf12@googlemail.com>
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

> Additionally, I'm seeing a new warning message:
>
> [    7.691437] ------------[ cut here ]------------
> [    7.691442] WARNING: CPU: 22 PID: 479 at fs/libfs.c:495 offset_readdir+0x1ae/0x1d0

Thanks for the report. The warning comes from 309f7a5585ae ("libfs: walk offset
directories in offset order"): its VFS_WARN_ON_ONCE() expects
DCACHE_PERSISTENT, and nothing in 6.18 sets it. I've dropped it and its
dependency 8a210cacf5dc ("introduce a flag for explicitly marking persistently
pinned dentries") from the 6.18 queue.

-- 
Thanks,
Sasha
