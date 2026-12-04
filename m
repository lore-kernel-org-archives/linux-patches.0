Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399253;
	b=1uwZLQlMqmnFhiBjHHlZZZgMFNxOrEuYAFWLR/CWeZ7z+dJrcQnl+n4ZoFkETDTqJSA3
	 vxf8kZRTrIaIMyKW/A1DTuuL1R9GsFDVuJwwCH+UsyArNxWVBUqX6LPAQLNL5Wwq1GRRM
	 gc9L6GAshsIeuMPNnJv0Z0T9H8OSac3mJTv8BW3UkGFLfGKnPbqbQyc5SN2ezTQsqB11K
	 h0ofwH8Kr6uxAtGhVOBllHp4d6LivrzCJViJEGxCv5pgyfvJL8/Ueb4Qy/BLIDK6MccwI
	 h7jm841QmhUSdgJ4Y3tK/oDkSTpw4AR8i8Ifr/1khjYwryHaAKYihKPqzHnuRukgQSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ik6jX8MGnjBKD6AGUyv+c1Aai0hMGrvC9znyL+EivNM=;
	b=v5V0nxRXkg8JV35CXRJE95RTND0Q2psOb8YHzbqBqq+zZUWdf+A6S9aFWKwlG1Xpm7iN
	 H4T72m5s6sdLNpcZqRML/AKKkyKHTmoaF9myV6X8CrD4+WsfaKLW9qayqdXtPU/6Y0kUn
	 GP3imTC/YB9MEesN3KD2KBaAnq34jCuWZC90n2dxYsoHQPg09GhlsFZqyBX3B+RB/tCv5
	 bnNd9dnRf0aikn84pZuggSUBhjqkZnmo9vAHzoLD9Ntd/xrb64UCEiXig6UCFAqpLKP08
	 Lj4aKSZTWYuYCf1/bJMbbcHoNqeN88OdtUGQBUMgmDMFF5nLbuhet5JVwWd+d1OT/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vkl8Z3V8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ADB606A32F;
	Fri,  4 Dec 2026 15:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vkl8Z3V8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB0C1F000C2;
	Fri,  4 Dec 2026 15:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399253;
	bh=Ik6jX8MGnjBKD6AGUyv+c1Aai0hMGrvC9znyL+EivNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vkl8Z3V8YxZGa9Rkbwys1h2zIkxdROGBnYdM2889Hvx5UgPDHT7E9L8AelBI8f6V1
	 IX90BcBuMwinzPkSiwzuQIKm/OXhDSnxamyL842lMTZd8RMtPSSgNBgE8TL3ZfFFbc
	 c8G2m0LZkuH8htpDnmmSuLX4cgpw43DkY3puM2nGZQFA+SwlnnaMiMTSKqWWdxjMmq
	 pPZHIwvkYRjX5ylw44gVuGR+RgD2BMbmbhi9Z344/2B27nV63BI4YsmfDjLOwhdWgJ
	 oWOAt53R1q05NA9a85MKyRqgrF/jgqwLTNc9lNhKsjD3FYhT+mOtlI2KLNvs3JkQr+
	 aDHN9npTsA5xQ==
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
Date: Fri,  4 Dec 2026 07:47:24 -0800
Message-ID: <20261204154725.19331-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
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

On Fri, 4 Dec 2026 18:58:19 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
