Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492279;
	b=VBhoU8V42FH9j96W+ki7oVs1BuPOWbPAZM5znSQF/EWRfd01sDoXsCqhYHJ/ZdQnSYma
	 +H5LTTtWRghO8k3WIFKiuk2384MQUptDJEwb4mCEjjg4XhhmZpAkkjCnKxjiElZsjXGF5
	 7cdMrjjX1iGEDYQYRZ5w56Xodwe/H/w+yJVp/da0gp9oTJSOLj2JaHeJM8Noa1p3sxK44
	 H5af8uW7A/BEePRyM6sHpQ13Cj+f5U20ArlE2150RhO6NzdGoDXXpX3O9CtSW2VYv+nzM
	 Bi36Ruo05/blYuc+LfGbNp476zrOLganD50LWr5AsjRREa3WuthHdC5GfAXBgGRk1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492279;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=DKBlLBaWC1XS8hGHbNBcLS+HFUFWsDUaVPfpUDE0tNM=;
	b=IE23aWdLPrQ19BZEMaanaNn2MzGiH+3KDD6M7JhyXmbT/h6BgqU2RX4OCwwXNOBYQ0jy
	 myV3PLLt7yZT6pUXO7uHnFabpVtifmU2Zt1ZfCwo/eUvLomDJE8PSNVV6iLk1CyTuLaaF
	 hY+eKXmdpoCeltOMcQkkL/eoDH6zlZeDQmVkqj7ju7GZZSjNf+FNdS93Z02lS9JiADcCq
	 YnPJYVArgzCY0JsSaHqtMyof/dL3p78tAsZNKzx7KpJoeEXKceLGRA8asmF/iIwd2Q5Gr
	 FRekvbQYjaabT79b05cnoKgwyBWkhwm5uMWqgdmhFp9a726akSrGowOZIWSTvUe/omg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=cwUFpJHb;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02DD606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 07:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=cwUFpJHb
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 71EA327002;
	Thu, 17 Dec 2026 08:24:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797492277;
	bh=DKBlLBaWC1XS8hGHbNBcLS+HFUFWsDUaVPfpUDE0tNM=; h=From:To:Subject;
	b=cwUFpJHbyw3aZFtE9/SHktKSxUN3LqGEglNnNqDtLSl/IYdfl4WAUChzWfTujCS5E
	 p2f8WeUPyTEWcbAV4+B4H2nuVFmXXBCI0T3W+oqcfe+dD+eH44ct22Wc2A5zGU7f2A
	 jw8aTLyNuUbao6gXSg4D6shTdhrqWHcBRjwrBiD9bh+hTw3a7bPZkJvNTHJmyi3F1R
	 i57683AJL/umCZybV/Ssn+I0aXREACG0XkVbdxy2fxTd4NVJ3nqCG78G/QIwYCgv+g
	 WJEyFrI90kZoA8IPHdeAg1+T3+6cEErfhmuoeycCAVJmAwLZQQiXLNuzGygHIwjImF
	 C2Fu8H2t2njOg==
Date: Thu, 17 Dec 2026 08:24:34 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Message-ID: <20261217072434.GC16118@francesco-nb>
References: <20261216145253.832805489@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:42:56PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>

