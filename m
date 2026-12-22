Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930766;
	b=gukVSkrkEd+BR1bIcVlFcdwFxf+QPHZCj1TEQf+mhYNJd7NWlNNookF7Nj433wgk3Q/Q
	 MyJ3REtozhrUKDelc4kmz2xzq9eneT/IqCFs1m7TROtSop6HDOCUh9EPBD1x2pKOyPWpQ
	 GST4S5ebRYUwCQu+Ut+7SLbrq41PM8caLyZ+sRsLdHSYFfxvH5mZeJSSien+Yv5b8zLMp
	 FTDxbNJ0OoSBt54l+/iykFhSglJeI27hmupN1U0KKGRZFdOIIwD/xD030J+gnfvecmP/6
	 4HrF7sAJu6NKC+3AOEfczpgaqAMrf/19D0iXc52CfIx0Ai+Hk6k/by4PC8LaW3pCj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930766;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=X5trllQQagvuB5ZRZrE967Yx1Pdq6owGAWWHHLh++wI=;
	b=B/zHhgqMxWuPL9Nxxd+XpzfXqWkLB52OlzM0tTtNww+0V1Yc2tnHVbmmovm45vHIm8UL
	 ZvlKwcd34nJBA9zGIJ+HALOwLyREpDc/IkkpvHfHDgCl9X4QkCBiprOsFwFYZ1bLP9JhN
	 QWPeV1SJHBXG9nUSY5vyY8nPRWqdoUlj43Y+IL8hXtocsamkwV4hHlVRlCexPe+mpLXtH
	 JkMuW3NlHdCWrjjbzy4YD8mGVotOfp11D+0O0CpLhvDatG2ARDZqXRfo122t/Bo2s8paZ
	 QxBvNcnnbo+H53PYMwJ1vWcCH7yBs8rHZyr5hiNtC08p3JzQLZGW6gTU6yegNcv25ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=EhsxKL1W;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C398B606A336
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 09:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C398B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=EhsxKL1W
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id frykx2McnOOJnfvvDxzUkk; Tue, 22 Dec 2026 09:12:39 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id fvvCxLF3dXduOfvvDxOQhF; Tue, 22 Dec 2026 09:12:39 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b2a3f07
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=5d8ouf6VY2zo9kNVMBcA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=X5trllQQagvuB5ZRZrE967Yx1Pdq6owGAWWHHLh++wI=; b=EhsxKL1WRO9PJnEynPmA1lMdLz
	28DdrKZv/7HR8bTuzCcRlx2fjfTslYuE5mJ0gTiPN4BHVv05rELb5Sm7aNyDM4hnNDjP7uM2yYIaA
	WK6nshTa3kQhnA/JgD/wv8fox70LXVvND9XNBceQ+5VhpqlQ9y3k7WtSmmJ+uLR76YcyFZOfwnJ+E
	Nv9y/XayaiCrk0Vy5Ow7HvboAzy9NadNB6YNHeRDL/X9YAvTiD/1b2MatlOflh0WsA0oeFG4oA3WM
	CPyXTosVJn9qVB9594Jf/PavUWKcW22BH5Kd6GSe+CDG+wHoGCG0ht1qsHhbfWd5JXsncaO9JRE+3
	w5rUbW4Q==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:44902 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xfvvC-000000000Bh-0kwP;
	Tue, 22 Dec 2026 02:12:38 -0700
Message-ID: <dc6d6aa5-ede5-4482-befb-7b1dc0cbb97b@w6rz.net>
Date: Tue, 22 Dec 2026 01:12:36 -0800
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - box5620.bluehost.com
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - w6rz.net
X-BWhitelist: no
X-Source-IP: 73.162.206.103
X-Source-L: No
X-Exim-ID: 1xfvvC-000000000Bh-0kwP
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:44902
X-Source-Auth: re@w6rz.net
X-Email-Count: 38
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHcfU3u4wX0ls55J5zENa0ChlLtZJypFB9LgEUe+1GEZ83GqOA+mxURhk7tcDs8eupsbCkJ/kLgjxTQpj/Ck9CFFXescqMEd+LTxNN0zsLRgnO90aLv3
 Wg3OIKzRdlYzVuyul74qUWam7IQ+RC4rZp+/rd3gvyhDAlOknoXRmjyIOSBcTww00JOKlKMhbZNsNw==

On 12/21/26 07:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

