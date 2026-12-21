Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887898;
	b=gwpstIJiiS7QG7a9jPb4bqwP+v2KfXWuCK3lXZsRvO54DzRDhuo6iM5E7Dsbpof/KaE5
	 Ne5VbMr7E5mzMTxdCUDkx7OrjRrUcR3I9EsYXvJrIutrQO/5sCQdDuIUjEtTLYV7VLD2o
	 IRhC7Qv576pLHfZQnXVbp3u085YbQ5tkr+iL2lAr+SgNdV3/sEI4l3fYLRSLeA5p7Psl0
	 ntFuIwQU0e5mqkG+x0JdyygYIMWfZulbSnQGHgNFJboAWy2QzIghwfkisUzeBzyRNrkRc
	 gEc+O1ciHE+pWpZpNufRYDhVXUsRQUhxr5q0XgzBdlFCy6QBMqb8hQ3H2wBmJtDxLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PStSS8K/9HNAZdDqW6avLWwYYRMXmosxv/jB0tMvKzw=;
	b=tdAGKFJIJxheytpZKJ9mPntYUjqli5RdilOgUCX42hYZbzQlGS8BUiYtWArrWnAib3Km
	 BCw9u2wdGH7iQ+i3Vx8eJtowfusUn9Eq8SU1smilP6x1OuGbW95hIddSkwe/XJP2DJiqZ
	 M0Qwdycx4/HtbrHEA9GqecylaIIkCEG0IWBMOMgpVLa/GMBTwnGw89arwC5FOkM8XHSzs
	 KAWqpOK85r2fLoocKSh4GkP4t5PUrnxh0BrnRqV5mRGyvzZu2hHKqWs1jP7Z2mMtm7rh2
	 lemzdqfHHvE94AW1AvEM82Tqxta5TrdDWCDV/9Atxup2fbWHW/J+M7uMZjmZDyApfhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A02Wtcmb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F804606A31A;
	Mon, 21 Dec 2026 21:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A02Wtcmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878F91F000D9;
	Mon, 21 Dec 2026 21:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887898;
	bh=PStSS8K/9HNAZdDqW6avLWwYYRMXmosxv/jB0tMvKzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A02WtcmbzSQXVpdSP5euPKFpOanZgTgrNU/ULfEAQj7W0JH+WF+ZWuwmua39VpcPO
	 pA5VMNAONAH76OkAASlb8g8O2kJX9huks4NRKFLxBmtENnjUfWwREbe78c2cOkxYRF
	 UmU/kuYFB+IdZO4tnSSn9YEn/tJESCv5pH90cxpMlpwLSGEkQh2Zp+QC3q2MPwRRH1
	 qaAUmoI71uit7Fy+0Y37tfRUUVjPzwp9StbMB1I8QJixAE48f8RUmI15yP0iUn7Ww+
	 Hy+yGu343DnmEQqL01dauy4xJGf72HoZEGqPf8B1HIx6cGh+8QasyojKTHbsguDCLi
	 mkajNSsRcVTdg==
From: Miguel Ojeda <ojeda@kernel.org>
To: gregkh@linuxfoundation.org
Cc: achill@achill.org,
	akpm@linux-foundation.org,
	broonie@kernel.org,
	conor@kernel.org,
	f.fainelli@gmail.com,
	hargar@microsoft.com,
	jonathanh@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	lkft-triage@lists.linaro.org,
	patches@kernelci.org,
	patches@lists.linux.dev,
	pavel@nabladev.com,
	rwarsow@gmx.de,
	shuah@kernel.org,
	sr@sladewatkins.com,
	stable@vger.kernel.org,
	sudipm.mukherjee@gmail.com,
	torvalds@linux-foundation.org,
	Miguel Ojeda <ojeda@kernel.org>
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
Date: Mon, 21 Dec 2026 22:18:07 +0100
Message-ID: <20261221211807.49167-1-ojeda@kernel.org>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

On Mon, 21 Dec 2026 16:49:01 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64 and arm32:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
