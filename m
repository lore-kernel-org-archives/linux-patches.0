Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796450228;
	b=HeMdTNoankorq6GcEZdrodSPFKPEhzYvv6r1+/DBsMlLa2/875aOAxbVz9AE+YepTXwD
	 JDRB6lxa7zD8RFll+OzCoGA8TggGpHeZV9ylgZKZvZFuNjWfFOq1+XB9S3fAJu+W6seaB
	 p8gLe2SiXBX4r6FicZJMCFnUqToXSOG/XO3c3GL5WEVvHuj6dTiuGPbEPhDU+oeGYFQCz
	 dqt5DJC5jh7y94u8np8JPMSsbEvnnk6XnCxSKReqEq3JifUZoTtKNpkhUa36uieXS3Lfa
	 3T0wshNZPCPQGKTL3gv1us48OOp8SudWiuwSic8hRckXEo3yf3x9w3jPrETOH0jprTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796450228;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YplNJea6yBporTXH7sexyNB2/7nu3gmMPLjnR9mvdm8=;
	b=WK+4XRg8CDA+idIjNuLiQ3mmgIcHAi4tilRTX28vDFJFMRcPMhNOblEw2chjdvKtHHJU
	 NNo18zMvs/YoRqsqVPMJ3slyJ/rjUpQfvBD3G8F9Dxidw9uY4IA00WbHvX3fARIXGw4Gk
	 ANYEuMeYIdlEuLcaU09KjnqNlgoOZhRV+SAQrMirLCAXsVkDTWSoB1+ZbuDnyjyjbOKvK
	 QpZASQ5RzQ0LRdxPDTgRzGOCYYh6VvhvTBXg3r9ySRT5eO8Tz9EikJ3JMjbDDQFM2Woor
	 knOdoMSXncQGi1bqqPfY/X9EgVtYUciMm7erlxYMKTzxWubX07uKiLHXUwqR03fFRSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LJkrfniz;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3AC606A32F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 05:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LJkrfniz
Received: from francesco-nb (93-44-63-135.ip95.fastwebnet.it [93.44.63.135])
	by mail11.truemail.it (Postfix) with ESMTPA id CFF2B211D6;
	Sat,  5 Dec 2026 06:56:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796450218;
	bh=YplNJea6yBporTXH7sexyNB2/7nu3gmMPLjnR9mvdm8=; h=From:To:Subject;
	b=LJkrfnizt/LOzBcm5mYhgPEb+Xq+sUpUS4zz2sCgFA8aCQcXkkOFfurC+/VEZvuLl
	 x7bj4sqlSJp8FG5LPXpnMo+YAaL4aCv28epRkvt/r8LYF+hrLnpEzvTpiXC0DNyvki
	 rhXdnOG5Ia/esOe/SLqpI5YkjbLFbo77PGSEuKuwD30r0LZQg4H5hJR6yrIBSr8/K9
	 BJII0XOF36HkZ63akJBXVkf027U1Zcai9UyXuj7PrpbyG5RohL5s0afgICcUStvM0c
	 8wk33s3vMdLHI0FykiaATlUFBlt6ftaxbJ2UwAXSGFTh9b2Qk6L312oY4f4KxI5Uhm
	 7NGpbe3H52FGQ==
Date: Sat, 5 Dec 2026 06:56:50 +0100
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Message-ID: <20261205055650.GA7379@francesco-nb>
References: <20261204100702.047403948@linuxfoundation.org>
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
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>

On Fri, Dec 04, 2026 at 06:50:27PM +0900, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>

Francesco
