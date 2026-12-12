Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060529;
	b=5oerjJWV8wEoHnlSnjRyaQmuJlr57gq8YIx0XI9aTv+2wheqb90R7WResyixQV1awDjQ
	 /vo+3xMZl5HbnFssjYezUTy4L4YH+uwfdJT2ffy7g9ARG+IeT4mT7GtNB54pzK4Zdu6iP
	 aUtGugeflsDV2N/0d5h3xxVUWCpdYjTZJ22INwlOkt/7TwhVsUaE2b1SL4DpFVnUzvYMi
	 Wowyu3NvuQPpeNDN0hI7dIBbYwkAqmr4BKlP/KEeVI2Bn/AJa1+rNU0ngSZ5AdLEmB5QZ
	 kH0rnI4Zhvihyl9aBPkU5Zl+3GTZbya6zf64i9EegQISDvlN3Qu/Ff19fmHocDNPoPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060529;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=O50YZ5QRB4Etbls17JNIiVFMCFWhTjVde/d4VCxjKTA=;
	b=ny2cjifwZJc+M6Zn9vOoL6RsFB/p+1b0x36ERBUcnF7M+iDqvXlBGyAbG4l2C5x2LCd/
	 7Nlow2WzWwMvg3wk6Z7xlbKJvwnEmY8xY/hqEHAFhZ4NdmkbN3DKZyBuQaIuFhgdCGefq
	 pmGFkF8/Pvquwjg49/wiyMSn/L41Gf8nLWZ004jrY+YUlWmhda3UzjkYFO0jTra5v08pO
	 hnFYodudek1X0a646FcopGU5Jc9L2oQOPJrm4iPKr0OQi0ZsXqoQk48z9E6Ar3a03wnB5
	 /KfAhNgXz1ol6ND1s5thxnw5cx1QCUibncbqYYDLGQP8Pvh+AQ9Q3hZvumzgmV2lwRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=APFfZc1j;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E7B606A31A
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 07:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=APFfZc1j
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id c32TxY3BsVK9UcHXExZUMW; Sat, 12 Dec 2026 07:28:48 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHXDx8CPQ4QrncHXDxmpgw; Sat, 12 Dec 2026 07:28:47 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1cf7af
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=dAlHCcq-1QFIFSaXt7MA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=O50YZ5QRB4Etbls17JNIiVFMCFWhTjVde/d4VCxjKTA=; b=APFfZc1j7Ra+CEodRG4Gf6ip26
	OMme63Mf8AlTIjp0vOOlVWQSceX6YTl/2YCBi6zQKzfObXPzHpFDLPJ/QXgidSAO/67tmOaZRqPZs
	M3EaZcZINqPhBfnEUXaSQYMJKpDtrgi5Q+EIHDkPvG0LfZIuIx04PNTnechTJyKzz7EOEThodITLZ
	M7T0o4BTDfnrPGq3JBiwDleFpyg1+2emFnB0tGKj9jzB84VYwBfBv2gPFnyA+rEEGYVQqiDofEpPS
	90sOU6f+TlVRhi9d6YNzbkow/qfzrEq7GWpjjoyrY3q6iSWFJ7o9MBPqR4Ea50Yf/O684qaic4JxM
	ccWQfuRg==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:43884 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHXC-00000003VTg-1D2b;
	Sat, 12 Dec 2026 00:28:46 -0700
Message-ID: <405686b3-a688-4539-826e-bbf483a39feb@w6rz.net>
Date: Fri, 11 Dec 2026 23:28:44 -0800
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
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
X-Exim-ID: 1xcHXC-00000003VTg-1D2b
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:43884
X-Source-Auth: re@w6rz.net
X-Email-Count: 18
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOfQ7tbWCU+w+gGw5KzV7E/NGcrAlc1R24EriabJyJOWP0tbl80LtVZ86ASf4VxALyHM4pwp2nntGmFKn9Ov23JbNBNhqb95UqH4Ao1UUyee1hdqbovO
 fxQa9TIP4qlbD8ArRwNelOQRWmPA+IYSfoHxj9PUptdliocRqSiMBx2uDq33z13dS/mP0GSM65T7NQ==

On 12/10/26 05:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

