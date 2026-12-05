Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=99.33.87.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513054;
	b=eCF1MUHvNAd7Qs/BUOZOSeixuEmi9YxFVQ6pCWhvrXk2/ZuuX4xf1Emtx6xeM8iOM6Ih
	 kvr4E6p1/MwKLR6aF8wVkLMW0z2wypiHO0jyfVSgz9XPZ5H75JNLMY9ThX87LOWErvMkj
	 B3gGHTYJ0MLRqiPWvnYw8K/rLfLrt8lObke5fa4G4UmWMxU4n919ILM9n7ZlFP1HxNFoM
	 9cYj6v/XeVsZfyOe2VhCPvUZRhLyG3+vLb0NAuompBV3zlKzRzOsKj5ggTvPjQ8WHlepF
	 dNCHHD7L0BdIvGh8wWmlJ+tUzRadXwp7DB4OjItDXO5Egy+SlniwHgpEYVkjGfWekVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513054;
	h=DMARC-Filter:Received:Date:From:X-X-Sender:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=igEuJ2lNBLZt9XoKzEAMBsN0eX3OJ+PZ99UU+XvvbR8=;
	b=EKUKYoxr0mIU2wKhKbWLTlZx10WOa/goC1pdk86O5xFy/ds8u1hnd4xWw3FutoFDzrdC
	 dvJZEtSseVyPJxXtzZ04cpUc6ckArW3Ulw0N3ZiHyljSVy2suraO6ntvZTn6+veU0bNCK
	 Uv7f4KxYUSO3W+SOaHCfnPXz4YCxHUDfbOwV8su6l/AOt25xDqA9r7soKa3GOJW7I/jzd
	 k79/kG7ktkIzdKubqJsCeZDCK+GPt34H5Oq3nTiRaEckXQB+ZVmQRe579Cxx4BRAvxKGa
	 KGnrE5xWN6TPeNJQQpbuXMdyGrXmevq4NYdYW7t87tsJ/TWytC7SF8RplNWF5wVsflg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aaazen.com;
	spf=pass smtp.mailfrom=aaazen.com;
	arc=none smtp.remote-ip=99.33.87.210
Received: from mail.aaazen.com (99-33-87-210.lightspeed.sntcca.sbcglobal.net [99.33.87.210])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74727606A31F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 23:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74727606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aaazen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aaazen.com
Received: from localhost (localhost [127.0.0.1])
	by thursday.test (OpenSMTPD) with ESMTP id 1ae91bd1;
	Sat, 5 Dec 2026 15:24:02 -0800 (PST)
Date: Sat, 5 Dec 2026 15:24:02 -0800 (PST)
From: Richard Narron <richard@aaazen.com>
X-X-Sender: richard@thursday.test
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
cc: stable@vger.kernel.org, patches@lists.linux.dev, 
    linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, 
    akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, 
    patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, 
    jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, 
    rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, 
    achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Message-ID: <5915749-a5e6-2e59-beba-1afc542e338e@aaazen.com>
References: <20261204100603.988357525@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 4 Dec 2026, Greg Kroah-Hartman wrote:

> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
>
Tested on   AMD  amd64 12-core and     4-core systems
and    on Intel x86-64  4-core and x86 1-core systems

Tested-by: Richard Narron <richard@aaazen.com>

