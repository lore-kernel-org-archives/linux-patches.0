Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944785;
	b=D4pbtTsmFAo/UqHQAX2DB6eJ0zSOlnUs8wdtGWSKu5zlsTion11+wQC63IdegYYJ4Y4i
	 ePnM/zwo552v0C7Ntb2h/TXOG3uhKrnvOW4S+xxdf5OEum3Ykvg4m569aRMIsr8Z8v5H5
	 RRM9V13O++glZdIP2VV7lqtQCFNey1DR3azRFzyxoo4DQ2U8w2sjgs+WHd3r6WgztR2RQ
	 ikwae5wGvgaqHykBedMEPL23cTAhq8SvvKd9m+IjUysEtK1ueNJNMY44OEZVcLrZH1lxE
	 cr/EoyWxwSIu23J8/8/PemDlu48JbL6JMf1fhUOOjh2SGQ8XPZlc4kJmndPoieVz8HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944785;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OHBUb+vKcuqg+NmDJfmX1ov/OMdT4lUHiiW6IWD4wy0=;
	b=BECRsKh2pWCRUXP7LiOQb4HcozDuHFpqLQRyym82KgxOOiVGXhS/JakAm8UAitQvSwAL
	 3CpyHBPlWfgsRhN72TikB7R6pQvz+qZ7EoFDtlF8gI0VAAE6jhuTUK3B26idFh0PjmQgI
	 4BSocjxvkgmceSK17ArfWBO3d1tywT1IuOzmuIvoGxH39tq8uqi5glIHyeE4aKE098p4p
	 8AhJpC5O0bYefoVMudgrmYrhgce9QYLDHWCJMsKUlG5apK9cp6RxTkqVniJqsz7vDqWZp
	 nGWa6TfuGOwpw6fnpmQuo36ReR61UcweKbR8t440LG/4fvdnFVHMFdymVd4hBKRheRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b="t185k/w7";
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A417606A682
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 23:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A417606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=t185k/w7
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 33659214F2;
	Fri, 11 Dec 2026 00:19:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796944780;
	bh=OHBUb+vKcuqg+NmDJfmX1ov/OMdT4lUHiiW6IWD4wy0=; h=From:To:Subject;
	b=t185k/w7rP9JIjtidzjOx5gbAW2WWRiBOMTKnVZkIjNaFWOLhx7n/7ZeFpnZksPAd
	 3IYtZyND8JRSItyegqfUJlnsfe8dg1GbyC0Kohd5XI2B7j4860LmxA/AJI9Mc8QvoN
	 m1eca/Kku7BNawlMB1IX30LWi4fHg/4DKbReuJw082A/YnZTnOPLJGlN1RNWy3NlzK
	 fYaUwbPYX7y5MUSi/WlZfb5U1glv52D1ZAfJbalarkM12A+p9VrvexowHR6CvRowhg
	 ucacNKMonfVePQM+u4tVP2nLdO40qqgWfJfcYrJlGA1VNKkhTUruhp6hEfu5jRFS8x
	 zunnNeUicj5LA==
Date: Fri, 11 Dec 2026 00:19:33 +0100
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
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
Message-ID: <20261210231933.GA241439@francesco-nb>
References: <20261210134032.263532301@linuxfoundation.org>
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
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>

On Thu, Dec 10, 2026 at 02:31:11PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>

