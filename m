Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502219;
	b=4BHnnB4XRvoVvBSKoaWGcckIrUMNEgTZkQLd8moEcZpXRe/xTyxOYIlEyVrypjLTxf1c
	 qkgCFvXGVpYh3B9zmTtDc08MHD2vj0Rk6TCy67xij/lzeXtwB+qPhmr1P/S8BhxBeQLyN
	 ilb2RklB7rV+jqLzB5dhZgvIc7Yw8jtgbscpXz5Jf1qJAFky43PmBNBG+bHbJ+QE4Z4J2
	 L0VpcKTiFvYCmjFWd45nxEciPgt9NaeODHFNjS9KMaAnUDrXKFNtgHeeF9ngFyg7KsTIQ
	 hQoykvNb4YI5IRqvUdzxpA+3dKQ3kGR4eF7CFa6XU3gkKAOFDe2yyEObF1iALwZ8CUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=c3JHYbTcxH2Eg8YLX7mQCPx8ROh/PpQcTKIfOKlDyD0=;
	b=T1uR+THvhwGTFnOFGynbnNgAy14vOk5O2a28MKD/drr/4G/iLHSDPJDHE5Z9JmzUK6Qf
	 y4zIT4gNlmtTAA7MiDw3gqMqDT6g0vBSsZsh/99yKJ97VXQfmdKbHnUEwEnooSgpFjOZP
	 jh99qSqgLYiIrM8OpBB/8oKtXCfhLfJVQJ3O7a1mh5Mz9z0p6rtdMNKKyUi+bAaJ6wnkT
	 pNZ2N2z6xpVzKH4ZxQ1q7byg0D1wYYGvGRdHzdx2YBpiEXjNyDz5Gpbh5Hh1ml+YgaevT
	 u9hisHQ/Smmy6trGNQ3fNN1bvuIv8VKX3lflOpPtzGtrXn2P1HNxIohYnNZaFcfKpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zuEWxB2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B12606A32C;
	Thu, 17 Dec 2026 10:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zuEWxB2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41FF21F00936;
	Thu, 17 Dec 2026 10:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797502218;
	bh=c3JHYbTcxH2Eg8YLX7mQCPx8ROh/PpQcTKIfOKlDyD0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=zuEWxB2WlApUiy38kXstrL9KLsZrJw/ghoHn9BBd21AkHBsXtZpSQvTza3C1TvTgu
	 e5oLO3IZGZR+H4G9g1QZOSJRswCq3TVhZkUJbtbfjRcbyHqxbwDA1KEVli4UCQUgYU
	 Cl26dGBuzAp5Uq4kiy6WNdW15pABOasVOlK63how=
Date: Thu, 17 Dec 2026 11:10:13 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: "Barry K. Nathan" <barryn@pobox.com>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Message-ID: <2026121702-puzzling-chomp-e48c@gregkh>
References: <20261216145329.350441726@linuxfoundation.org>
 <74409a87-4fdf-4645-adde-b13eec303c85@pobox.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <74409a87-4fdf-4645-adde-b13eec303c85@pobox.com>

On Thu, Dec 17, 2026 at 01:34:32AM -0800, Barry K. Nathan wrote:
> On 12/16/26 6:37 AM, Greg Kroah-Hartman wrote:
> > This is the start of the stable review cycle for the 6.18.69 release.
> > There are 986 patches in this series, all will be posted as a response
> > to this one.  If anyone has any issues with these being applied, please
> > let me know.
> > 
> > Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> > Anything received after that time might be too late.
> > 
> > The whole patch series can be found in one patch at:
> > 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
> > or in the git tree and branch at:
> > 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> > and the diffstat can be found below.
> > 
> > thanks,
> > 
> > greg k-h
> 
> Unfortunately, a change in stable-queue after 6.18.69-rc1 introduced
> a build failure (I tested stable-queue as of commit
> ac050406152a1e564a64355d3430e2aba612d01f, "6.1-stable patches"):
> 
> drivers/usb/host/xhci-hub.c: In function ‘xhci_get_port_status’:
> drivers/usb/host/xhci-hub.c:1193:15: error: ‘portsc’ undeclared (first use in this function); did you mean ‘port’?
>  1193 |         if (!(portsc & PORT_RESET)) {
>       |               ^~~~~~
>       |               port
> drivers/usb/host/xhci-hub.c:1193:15: note: each undeclared identifier is reported only once for each function it appears in
> 
> Reverting "xhci: keep port link_inactive and connected flags in sync when
> polled" fixes the build error for me.

Ick, you are right.  Let me go revisit these xhci patches...
