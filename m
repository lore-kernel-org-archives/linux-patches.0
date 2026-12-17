Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492170;
	b=Bt5/nw9cE/sB5u4xYutt9qoRJiqR5ytgozftgiI7jJZ4mUesRN1hoXh7pSke5VpMKH2R
	 3xH+4mefa5JQ3x+dkYnOWXVVwS7ioQajUVS+40/8kiO0kb5cLisTQiZ6diUfBMYZYGrmk
	 8XAE4YNya0xLyopfsuNW4BU14byd6oWkJB+Ve3XbQIjrIQt3FnqxwIJE1oH5wcfIM2E+k
	 1pNz+gKeF+SXvpub1mvwo8YEecsumuCb+cytk6LaZTG5QGjEWEsgyIb5d1jCJWDeK14sS
	 xpytPNVBI7NHy1uUaicyWIo7ZuX2sSnnZVqCQcWKCFENrnusdUoMADhqDNe68NHNh1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W5rwgu7YhBG/ezxHM9XgZNwckdMZsFxK6dlL3tJD54M=;
	b=YvjWKLklzUn42r78YeZI0yKDshJ1EzkP4KUvPzGLogT4HxvpHAZL8ZMyKZh1iibiU9le
	 LSGkOBmK3KwsNgvC9xNHSo9P+6JMYXQYellj1xZsDSVT9NEy4DzydsOmWfPywXuPcx0oe
	 g82i5rAELhbaY0SLLPOpS3gPEf25DdeTb2WO7FgbfD02AKG13/jeRHEn+6NdQKDUjh8TV
	 gQzEbaraRGCKEjqTZAcj1xiH6ya6E94ZY+Ksl+uYWQefkcOXb58f7ZARkRAYCfBXaYm8u
	 LRbUA3xVU7Gp8hAcuu+aL94ISES1a3TnF+97zq2i/rDCBaeC9qM2zQPJYkTDq5KBqTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gI5qo6RR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1516C606A32E;
	Thu, 17 Dec 2026 07:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gI5qo6RR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7872D1F01566;
	Thu, 17 Dec 2026 07:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492169;
	bh=W5rwgu7YhBG/ezxHM9XgZNwckdMZsFxK6dlL3tJD54M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gI5qo6RRR+LBzGrV8yfJ0fpcvSxax2h4+Mw0NWRqA83ZSXkptumCJEsgVkmRMZeNj
	 O83mxe8ZN6/yFD7w7EFDbqHrQeRq0UBnDuKPVEmsO6tmFIvvE3ll4Dx0qWKvCgzqeL
	 ashtYTAFUHNtIs6oycjtznmv2wfMf6l7u3pX3kjJT099z7IGT8RKn8q52xUczD6be9
	 BTXPRiqmTJksR2q1T1jZ1cQLPpKWkaKdkMo/J5CbIWvPxXw40zgob8yowh4Y/qrZyW
	 9DwpdTz++dMqonFNs+urJoobW2qk37k/yZxJ6gg2eTkv61V/EsoY7fTpAbjOEk4zqu
	 ZVMjh14DIYLjg==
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Date: Thu, 17 Dec 2026 08:22:27 +0100
Message-ID: <20261217072227.24585-1-ojeda@kernel.org>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:44:17 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
