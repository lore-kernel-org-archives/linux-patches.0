Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506379;
	b=zArM56j26ulmmsXFb+2S5KUoKQ0614PFjv/ZeO7U94SBmyk8AH87pthRu4HFOYu9dtAg
	 kExqN9Hqn4mGDuuVVNqrxz8OwELLPJmnadPbHzP4X6qU6tP3Ifl0xFeRUzoNvBZRMPvq/
	 vIgO61mHd60DZrSNrERbzC22kCAFomFcwyw+0MjgVqZIk/hUPAv2No2vVrV1hgGuZ5fvi
	 hJ84xtNrLZkXD5JQ2GSrlD2uqsy+GAQT4T9gKz4emmHnOl5khYWhvHilIOZcksWaJf8EM
	 4aQ9emAE1FlzPvg4H4de1RoSzS7H7pIC7sdUAOsfBTqS0CQfJlXu4cu/YP/5yiRWMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506379;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=H/n5be3gijUkHGfPGzIU0yG7riAEHzr/wJA03ZvqvuY=;
	b=t9JL7l9BSU678uHB/y0O/IxhT5u+Zdn5rX3b2HyHe3XrqU9l321MQDpZoLEJbB/BDOwg
	 Oz0y9mBbojLy26JRy2zo+/2p72QjZ61u14m27wayFdy4ScVQ/G/XWHdHA74raghSr83tI
	 rHBAF+lPEVurUuGFjIG+Bi8g0aWrnLlEVlFrtyDSfnUAh0Lo9vSQ9sapalncUOBZmCkLJ
	 wFoMSzlDEB2GN5tS5zpNEY6+Et9BibOLiTbL+Z+pVorpX4OSWuMEbN0OKZAWq+6vNlSdz
	 4kjsNr5CZpuo7yhwjvRnMlYE1/VW09MoMCpn+cEjcwmVLYSG9u++Sls2bt52e8xZM2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NMY3QHA2;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C21606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 11:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NMY3QHA2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797506370; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=H/n5be3gijUkHGfPGzIU0yG7riAEHzr/wJA03ZvqvuY=;
	b=NMY3QHA2Ks5WSghtOqcBeJ1rtxqkePjB7d8FFKwyssRx00gpbOqxVFh/A0Dnmwu6HFwhGhiJ6GXiO0NqRXnY6yMixQFRKqZzvHrSdxmgJva/M25kEY68+PgPgsgEqGG79P8jStmoMzdF6kqL9m8AjtrgHEBI4di5eaEenC/Z3dM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=dust.li@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XHbW4eQ_1797506368;
Received: from localhost(mailfrom:dust.li@linux.alibaba.com fp:SMTPD_---0XHbW4eQ_1797506368 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 19:19:29 +0800
Date: Thu, 17 Dec 2026 19:19:28 +0800
From: Dust Li <dust.li@linux.alibaba.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org, akpm@linux-foundation.org,
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
	lkft-triage@lists.linaro.org, pavel@nabladev.com,
	jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Message-ID: <ayPFQJdvZYONwxI9@linux.alibaba.com>
Reply-To: dust.li@linux.alibaba.com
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

On 2026-12-16 15:42:56, Greg Kroah-Hartman wrote:
>This is the start of the stable review cycle for the 6.6.166 release.
>There are 631 patches in this series, all will be posted as a response
>to this one.  If anyone has any issues with these being applied, please
>let me know.

Per-commit build and boot tests ran on x86 and ARM platforms; all checks
passed with no regressions found.

Tested-by: Dust Li <dust.li@linux.alibaba.com>

Best regards,
Dust

