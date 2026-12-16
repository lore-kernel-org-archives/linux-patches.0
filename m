Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434743;
	b=N2KCBzHnXFXby+utxifZO98pfu9MIGBD6ewawX5Vv4SMzUwKD1s9D84BYnXV5kGiYMFN
	 1Ml0u3yDAMriUxR9q408SeYZc70BB8I/25kpkBTPKscb3qp6gXVYAcAQph/ffvbjo2H+Q
	 mxR/aNE1vYML+RWZj+ty3bCmF82Y0jFcdh5B2pM7oYBoueU6GfWIvboLxw6B/TiT6Ezh1
	 hC7Zs3NgUUNjqRMP7DpwGXjmOyw6HJHReUt0ND72XiIB3/aiMf/gQ6SKMJIgt08PMaQlK
	 r1pJgfJAV9lbnhMZsvqosb3Pj9S2hG2DxQ3QAgrsrVkFbhr4qceEY6Ni+KQhVR/ubZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sokalJK84LoTeF6HS/VwbvknPQfN+4fbjRBiWkNTCig=;
	b=GAyIz1YiuKVBnwHx0aWAHFmSQCvYKnB7NKQCsQtPPCt7A+HLt99vW1502eAPsMeaF5xX
	 jh2sRm7f2f5dU7c9C1Q95HoGZP1K30ZVrggfLiKl0GJ2616gOSSxbqc8u9L68VbZeiAX4
	 jI6dS9Fd92XAQ3+7Qcm6/CI3Lmx9hCzre9f3usawnIqVFyEQ2qdpqWyDvfAUfkGoBQvT6
	 fFIC/8FSYK0Gm9LEV9bkT4uN8a4/RAFzA9CSxMsCKuUwaUgM4kmpp4W7jCn3LQRf9eyjg
	 bO0M4zKDTyID9PIuwEBtKm+gsdTkZtFdydvV0ilX3nCPyphTCTtAyinVO7i2hlbXIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPQGT4GV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C1B606A320;
	Wed, 16 Dec 2026 15:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPQGT4GV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7A661F00936;
	Wed, 16 Dec 2026 15:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434743;
	bh=sokalJK84LoTeF6HS/VwbvknPQfN+4fbjRBiWkNTCig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NPQGT4GVCp62VMISOpVuhW6UHj6SKzdfET8Bc1t1CwZxdOgRaxmGr9moCTb4y7szv
	 PSmna15pGO2C0Rqkk72f7Zz8sryL0Dwy4jG6ynUeJkCjBpRDsw2Uho1htz3DSyw/jW
	 UxFBPYwGORronTPqxp1peVLiv2eJMhwXhZOa0/TpE2TruU0768SrLFK61nekyTx2aZ
	 qmfKjcXJDXrB1w4i1SoIjvbybdJkZSoHNDVjKGvT3jlSaC+eZSHQ89p7tG0U0wjUno
	 yFH0AP8EHArpE6S0gz4DMB4sS0flTdgaAqnx+rtfNvugULmOpU78tB6D+MYfjZxkdl
	 1s25fGF1laVkg==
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Date: Wed, 16 Dec 2026 07:25:35 -0800
Message-ID: <20261216152535.120299-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:41:10 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
