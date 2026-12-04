Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399357;
	b=Z52f2LtoW9681Kplb9OyksnORGvOBSpt6g8EZsBWOJqOp94CFUBhvgE81KjSrnf9HilL
	 yhcX4BeMvHt55TrMtEMljpf79yAV0z3YNAb1MrUmKjXLcOjEWrm2JTSaRRImN52dobEMz
	 EPJv7+0JofO+xqX3oWjgcChsWUiWfopzmFmBGflngqRFjyAyeb/hSGxvWYN2vT5dQG8zE
	 5gcXoWV5ox1rCPOpbDVk4CS65ob2MMQjnVU6STnPFOcCcIJ66cuRaeswd4iFORoyZqM29
	 aAYo6syeYLKCAy36vDsiqBthrFOYkWM57nLoNZvpwsm1gX8KIPr5WI2NX/1yFBSD8+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vza/amYE6X1tQD8SgmlkeGZieZNNoKIDIhc3nMEBDWk=;
	b=Dq32V3ZksI6vj2+JfdHiuwGxeXoqcAUnWH6rxl6LmPHfpmock9wLRyRxiBNGR040M4F/
	 /LIIhto8E56cqVcA2G/FcnryMz/HcuPsvs4nYsRDSsFfiPy86a+xlG02fK4fOiT0kvl/M
	 VUEMxqjcA801IsgTR3mSLaQcthQjAe4N0QnX6HanG3aE292ghO0OS/ajztUkZ0Kq4fLGn
	 DGWr69vv0J/MBdMIjcD5hvXDCXgkuVyUVmJQu5xH+WiNNoeVXDzlogesNcbYcUVHHEwYI
	 3+gIiZgK4OSyfuxWd0q5HeRtlektTIwcwu0lG5NBRihfXEXDELWegqQSH22s9iu3e3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Av9ZyOA5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF75606A32F;
	Fri,  4 Dec 2026 15:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Av9ZyOA5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C1A1F000CE;
	Fri,  4 Dec 2026 15:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399356;
	bh=Vza/amYE6X1tQD8SgmlkeGZieZNNoKIDIhc3nMEBDWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Av9ZyOA57FcJhkRN+mC3HG3cKkwLauR4VIPP9okeBvXV8WcoAni5VpVIeXz4LJu1p
	 IUt2mmmVb30Q/CoXexdimPVEwSLgBFCoiD0YxGK2Tf790mUvTPvaFREmHX8J6PUJ8R
	 wwCt30UVgRzChnCXoc1wYYnPh/0YIALUnitw/sLbuWfB30bTODC1cTe+Cvc6ahm0/H
	 p67L1kqgsdWsVCB6LNVfDRgA+bE3ejLFUf8NhWEyocBiiwbcnQZmeLlTkutUwNdmAL
	 g0fZk/scGoLGLsJmAlpvh4LfekknGRvjJ7Bo8i5KCer9Y1BDE6EwAmRxqjmKHaKnDh
	 FE4jsiYTc0tSw==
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Date: Fri,  4 Dec 2026 07:49:08 -0800
Message-ID: <20261204154909.25949-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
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

On Fri, 4 Dec 2026 18:50:27 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
