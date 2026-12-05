Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471224;
	b=LIhUUPwBCSJEgdOm/i53cO3LyAnjMA6QPqwRGsFtJntFyp/GKf8uj8qPD9sVxcvE9iuu
	 X2Qm/kn6UShJWedCgffDje7f9zmaExBKc3u+WTbLwxXv20N2Yqid1RrTzEoCuUhmld2z+
	 b5jF8xH13c00DJp1d89q5Iv3dsq2s/ch+Xx0ca0+qiEtTnzi4o1tsx5C2laMg8lX/0wKD
	 g58l52Ee36ass+FSvwZOil0fLxFoHXTqf4wiEZ1Pakz1L+z6S038KhqU9FA1cKIYf/+jk
	 9VT1xirPElb1fuVW3WC2rWQPoulVwQSOtho9Tu0Wr1Qi9B1YCxugFCq8JYMd+7o1iaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471224;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=dNz/KtG2/a6RXzdL1thh+9QRNtvUfsicHWGuaSh8I64=;
	b=b3lONfuEplEDTJ7LeLRTNWlxSy8ffszVTeyEmZTN7h6jY5v3bOq9qxNkedEFm0/WJ0rv
	 y2Qpx9Eu6DcEezZNsWRmB+0qcGmZQ1gGyGKyZYTdc6NcpqT90+zxzFyzFyMUrMGSaJdfb
	 8vSIm9gpR8OsmaR2hFMHYaNE66bIP2ugH6vypcl5Zhll4LLbT4cYKART0ymdgNPe3OIJr
	 DK3S+AZZQuuzhSIYd3dv/wWrM38r7JUfsTFwI55rR1v6JnyFyL7gpFXLVbT7JFoEVKqM9
	 4ALb/D/QdRWk26n3+774iL6GHoYrSBSNwOBHL8DUD5bPWSoxDyjm2476oSJhT0YR1kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=F9T9Mzxp;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAC4606A32F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 11:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=F9T9Mzxp
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id Zn2rxNfjMOOJnZoEDxnEZs; Sat, 05 Dec 2026 11:46:57 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id ZoECxhslq4QrnZoEDx04Me; Sat, 05 Dec 2026 11:46:57 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b13f9b1
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=49j0FZ7RFL9ueZfULrUA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dNz/KtG2/a6RXzdL1thh+9QRNtvUfsicHWGuaSh8I64=; b=F9T9MzxpNE8piYEfyvm7RBvw8D
	GgY+sH7ZJwRi6EuUrglsudikME2i/kUAx8MdySZpnkhJO/sc98H86isrGrkrbPNBf8sLWCuY4g6Wz
	034NkaGRREBpaR68McIPXUC0h9ibo848DB9EuWSFeHXIfsTuuHeULdWCkAivA6e3pPLmgFtCX+bIx
	xjuwxyc1qlJjc4XtlAg4QfKrahFJB6Rc2nQYvErYmIPFE6rLIdNS7DzwnIwoXze6eecDLetDJNmfh
	5+5tKDbg3Xc4NqThItAawSVtr1ptyZ5qhdzcOSvrvO18a2hcX6WUrPeuX6wmCogRJ2k4md7gEdtY5
	eRYcFSMQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:42414 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xZoEC-00000000czW-13qC;
	Sat, 05 Dec 2026 04:46:56 -0700
Message-ID: <825fab5e-c7c7-4afc-ac16-dd1820b8b380@w6rz.net>
Date: Sat, 5 Dec 2026 03:46:54 -0800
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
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
X-Exim-ID: 1xZoEC-00000000czW-13qC
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:42414
X-Source-Auth: re@w6rz.net
X-Email-Count: 38
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFJe4SwvVMuctn+z7iarqpdWaZV9M8+nCTja2qB6WIQt9q5X89boixbiwESxJK4kbeIiRvEEo+up/lONjCt/zuaal8y4hJXowk2nLqEVxqx3r3XceMxm
 5QyWtkju7O/HTZDPu6vQphXug0uUVPnMxmPVRGYE95K1PYDXTCNbQCcU1ixSIUUq3dzQx4VeHHcUkw==

On 12/4/26 01:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

