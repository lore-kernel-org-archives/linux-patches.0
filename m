Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400027;
	b=mzPTiLNu5OJseOrJ+pLVeEhZjW6B2+GzLOyG1kpTJ7W4ex0zpDHWISqSEHaO/WxcRnKb
	 1EqdHGiU3/iEIppT6os6j7VoaqmtqzxSzhZwnrxx7Gw1sfeeCBNgbb955WhXGdWtMSYeB
	 jMpMp991W0QKW2rqNGh82TvARK5DGD2u/9f4dNHiEbkzoHtopgecP8Q8wZ+ECJpr1rR4n
	 SP48bhwPiP6ek7iRHgEZmuc6KjjBKfxT6j5MD8zEL6exl/GdvfYZcBojjwb+bdEJLVg/b
	 vtLVnJ4jDqgKOvMIbY7c+Yp3hVckA49uJlFzc+HagaheWIaoPU5bYEehmE/3Kl6dDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lNCM2jnQi1FNnr+NdMhl1pPdd4fo2oLHEGypuD6ib/8=;
	b=rKV9yrLZgEtGSfAzu0W9Ms4BYAxoNvaGRiWLqjwZ/L/T9AyK45U/rJPrBIfXOZlcxFor
	 r3QT831fzzxpKJ8RwXHqIi05FyZxpb+ynsW3IpRM5j7SfLDHV3VsOZ2r+0NYfuDajhlD+
	 3MJUeHhJtR4Y9q4AIC1qUq+H6qKhdawRulFE13rOGRJGRSWH1GISrAHQbiJe/rRedoIZL
	 5Fp4BfTd0qN5rls3gE6T1qZ04s/fXkIVU3d3CZ/wdB7LDdwO9IPpLyBOXewTyj3kwuEVW
	 Xdb5+vSwjt7wEIOzuGIjG8JBFhpQUxtWhM1r4szX2j6jwVcOthNV12iieYplhk0PQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ds4TMe+O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B9D606A32D;
	Fri,  4 Dec 2026 16:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ds4TMe+O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243E91F000C2;
	Fri,  4 Dec 2026 16:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400027;
	bh=lNCM2jnQi1FNnr+NdMhl1pPdd4fo2oLHEGypuD6ib/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ds4TMe+OD+8JTFjxbLugz9z4L4R+/e769pTYPu+lDvP4v/XtHl+9hD8YnQeYupMIq
	 UevC0YlH1A+qSx4xsnHfhgKuHkQArpHOxzK6aTgv71rn9DG6tXJJsoIlFdIlzUgmys
	 ouvG1kzVlM9I0aOkDIJuImBLVGbfihhHohAWaxHvQbF4fcdQxwml0NSsfvGlA8we6v
	 Hn6H7/OtPC6OQfxXJm1RaNiwT6Y3aBpoJ/X6dR43CpMzkws86FXbcCm2iAHy1YELEE
	 GRM6nHFPkeOnGH1hPi+yJV2gvK8x6x+7yvkGVOq/kvwMDj3M34JDiJILxweOuTYamM
	 6yKwaYBv+WxBw==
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
Date: Fri,  4 Dec 2026 17:00:12 +0100
Message-ID: <20261204160012.106256-1-ojeda@kernel.org>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

On Fri, 04 Dec 2026 18:52:11 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
