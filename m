Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469308;
	b=WY3fg3F2bqjIrTERy6ZU8ZavbAag+JqA6KbPPab/vy9+I3jiOwOYFW5sStEmsDacprwM
	 2ODujRtLxpv+GFDlKxCSo5qInkPe5DGNImrE8sUQDqMNP3j5QdsUMkDoO4LxnAmTURSVl
	 zD2U9oYmgj1w2a/cI5RpySOcUYIyoT3Wkj+KRkGpLkjBMH+CpzwwM8JZcoiX1csysoCZl
	 jhQLFCjwlaCEhbw5fxRnlya+e8+YaImfhVYV5B4TggWFjgZi3dPx6mwLJ6LJKr8knMoO2
	 lh4dew4I7cQ6JxfTdAHiaM9AA/GWJRhLVdCI8vukmnRHbev6l2mrOnOmDQHYiUglt1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SYdry/6CQg7TLPFAE+7rqtuYYFG5NRmRSzBQoDT4f60=;
	b=x8xS4lehC4nSwPf8trMRJMkpNIZgsVtQ0YSguH2g0Y/x4uTikGvLkYTClqmhMwYIP2Je
	 lk4yzb4qjj6GGo1xMHpZSiqNH/XOQpEE8jRnCFE8LRggZcxBiV7otwYKLPlW3NPVrKbVk
	 yKfocoiVBHnjG/d/cosNq9l/3fYJzA79Bz/TeUEoj1fURDlB2+V3MxfH5sFOlHUCcgo7p
	 KxAEJQL2kY7yYzV+8syK1MbOLRjLDp//XjmDkQ/KiYIzfoQhg95yLXWRMD5euENTJmGIX
	 bMWtdRlzu7ndwk5rkeInMKvPogMvk8DMqm67mlCR64XQ5YhJHCQiZDeLdqgZe068wCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKmyZ+k0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80086606A31D;
	Thu, 17 Dec 2026 01:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKmyZ+k0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74A681F01564;
	Thu, 17 Dec 2026 01:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469308;
	bh=SYdry/6CQg7TLPFAE+7rqtuYYFG5NRmRSzBQoDT4f60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TKmyZ+k0GNsTt5FjsuwVkFwhLMv2/j7skgt6xLsZw60yi4/N159mURWWP0ZPqDNuA
	 P9wgKc75fEXRDYmn4ki3shz1hVpH2OTXH6OVnJS62IMf4XZEave9miMeWlHcvCB7nl
	 88GXP9MRRucAAy13xEgX7dt2YyCDcWqS/hVqDdIx2/D1mHufUB3gSqJuS5yxWjI8AV
	 Nl9QH/Jzioej6jAjg/iZXOkePkrG8zmMmW0fSM8UIkL6IZY+CtaAJNEt3uOxm7PE1U
	 itIiVtpzVUCyl82RLQ8aG3e8ytnT+Jlb8YpnZ4Wrh7eJeDuaX6MnNkrc0NQeXaBY1Y
	 z8OkV3k7Wws6Q==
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Date: Wed, 16 Dec 2026 17:01:35 -0800
Message-ID: <20261217010135.158253-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:44:17 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
