Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.210.214.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475161;
	b=Ogi+p/v7h5TLT+ib5mlaaBuJkxRGOCWqY0I3yfGBjq3piilxFJC1k3ZWm0nDlqf1eDrV
	 I5tK0JOv7MooHt/tO00BZWBbztUtw02lYE7sqEMp40z5zkfKl4ZsHFDutKd4uMVmVhpZj
	 HxRxTM+CtTGSnNyQ6+7DX888QBuGesO2++HdvI2srRcfdSn3mDbhRdGcK3pvBn8aRs8+j
	 3xgZUNYigbEw/OAb24gjndeq+pCXebsMmYAMIubAyLbEaBPWLIe0MBOmH3u6zcTY2s6Pz
	 9YNZHTgTMimUCv67RlcOM9m6mk+iPda5VRBWGyXMKmAREzOAWFWDxtf3SdQBT1YTJIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Z7OCIg9y0Lc6IWxDpA2dse6O13w+crlLPyqTUG8qM54=;
	b=4/YMBlwF+72B8AME2MvMhZWmZhCX5hny7Pm29Shr/QUlaB2eq36Q9xo8vpyTOS+KAuYH
	 0ykn+GSOxYwWhpzxBrL9XLqw2lMfHaiGBwCRBHeVlyCsTMSnwoFk0bnZh+oStWFsACP4J
	 m2kUoyig7v+MWvnHv5yDsyubnFeXdATBhFnvwzhFKSRNOVcSO4dH9dHDaVBA1REznRUYv
	 d+msuv3WbUSRt83DStKubednCZpfmB5dbn8/ZnTcLXRF/+ZNZK5c6JoEymsNfVxcOVgyN
	 +3LzOy9uthzWMfYTWPBvoDZkmM6ev/dqA83l4n+2qLEq//m9YjN9eB5SPMyMSNhMziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codewreck.org;
	spf=pass smtp.mailfrom=codewreck.org;
	dkim=pass header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=1wwZuuvY;
	arc=none smtp.remote-ip=62.210.214.84
Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E63B606A320
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 02:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E63B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codewreck.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codewreck.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=1wwZuuvY
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id 9E4A414C2D6;
	Thu, 17 Dec 2026 03:39:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1797475149;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7OCIg9y0Lc6IWxDpA2dse6O13w+crlLPyqTUG8qM54=;
	b=1wwZuuvYcVctfRH+khiBFlQHQWpMVBzfozYT/HmUHmichzbap5a0ZzQyH+n+LU9uKyVO3o
	ndE1VXe8/4DPLK85rJZ+1Blz7G070g7YjHRw7IkFkNHELrv1b8gBlDYHOPkgzOx1K51z6A
	NXGHEgJG3xz5+Qt/uHbkIOWDhKTR9QOgnor/fu+7dyQIvvcT1u1aI4Z7bjhyo7EiP93KfK
	LU4/P1f4rkpjkiZjqjUq/J8RViSorjBgJtpawxy4+ldGqgXaZ9j5uyXBggEp3DTKpvcDbM
	kaySDMazH8rjS7UZpEqWS0vVqK/jHCDYnsGwNCh5uSBZn+HIPWVH2iJ1zuB1/Q==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id 522da964;
	Thu, 17 Dec 2026 02:39:01 +0000 (UTC)
Date: Thu, 17 Dec 2026 11:38:46 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <ayNLNjSMUTfupvSJ@codewreck.org>
References: <20261216145305.510565757@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>

Greg Kroah-Hartman wrote on Wed, Dec 16, 2026 at 03:41:10PM +0100:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.

Tested 8b07409ae2fc ("Linux 6.12.123-rc1") on:
- arm i.MX6ULL (Armadillo 640)
- arm64 i.MX8MP (Armadillo G4)
- arm64 i.MX8ULP (Armadillo IoT A9E)

No obvious regression in dmesg or basic tests:
Tested-by: Dominique Martinet <dominique.martinet@atmark-techno.com>
-- 
Dominique Martinet
