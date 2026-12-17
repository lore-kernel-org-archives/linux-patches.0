Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504777;
	b=jD5OgOy4EbCI4C3D+a24/mA6hL1cbuh5aT5PZbNbgIS4QMaBSyZ2oiKS/OQQZBP9RW9l
	 h3MCDouMmNyi9AcNE5Z1HlAa2ivIMPOfHQJsnk6M8b309XvUk1GVxiuTIcIZBnlmmmIV9
	 kxtAcXkqBG6gFR6oIsH7cn6wkRa3j1KDYgdszIuLNUKrjSxbFq0Sn//SG2ZbfpZwyhDkQ
	 E4zuJwzBdf0Md4UTNHUpY8hcenWWKQeZ8Ee1zeVUpFLUYMQMoGcLy1WCkYK04sBGIYT4N
	 2rIekrfYDcHlMWMzaNMPyBL3hj+pYpcbUQqMjsQv4haBBNfF0OASanaOwp6JHhUoolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504777;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=UlVixyrAsG0qwOh0QOVKSDYb2JOozHKv5sTh3JUV/5E=;
	b=XB/5WVdR+ESckkTlwkjYCI4wtzKE4TdZ5KCwKWSC7ACnuvaegT8xVoOZIxpyZvCuFaQB
	 JFJUvb0Nnv9r9137qp1ogtdJZ+aXXMcvvZShCaA9rgZUJUBy5ih0wPHlNxwCN/rJS8XpC
	 c1qrQytV1yUF+cCkPOwojdQB9lxyDVRnB8YJ2lo87V0EIqVYUtxi7x7iVLIoXqz7afxBO
	 zqrl633QhywlHhcbi8zDcDqvSQrXUAz13p850mymFeuog67SNdpXqqXP1ZExwYm550VSq
	 X7RdDM/sv8p5MovVlYwwawfWK0jXfUHVr7xZDt9FPggjGAyBWc0iTpbbMJYDaQ9xGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=c5eX+eqo;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47913606A339
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 10:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47913606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=c5eX+eqo
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id e7OixFyhdX1kwe96Xx0doE; Thu, 17 Dec 2026 10:52:57 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id e96WxkwardTime96WxDbVo; Thu, 17 Dec 2026 10:52:56 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b23bf08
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
	bh=UlVixyrAsG0qwOh0QOVKSDYb2JOozHKv5sTh3JUV/5E=; b=c5eX+eqokzN61y/bbZFvZ1I4dW
	D0lS70NGe5ZCuh0jwGTJWz3s414GqV2q1rPmKfWDz7NWGw6dmBL7UUHDg7RgvFzllP+Ao0AX8kpeJ
	zxICMow7rJKfNTxBVYoo4kug6L+T53PWAJsvxfOAceIpgQnyl/p5Lt942NyHOckVOEDpm29hIi7HB
	FHtNcqOMImPVZ2dTtS7ZR8dDCyoldV9bprawrGwoCR1oDrsQmoSR/rltFQOneFMmhP7xmi26yA0v6
	krciDrEoTNziwfZWxyfJ6PGP5WsbZHxnJ2F7yyep7dbVfcpUlM83pyaUJUwiLyafgRg/0/XvKj1EW
	pqRncL9A==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:59744 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xe96V-00000002jap-2x41;
	Thu, 17 Dec 2026 03:52:55 -0700
Message-ID: <d0b26b74-f095-498b-8adb-a8ea62581d4c@w6rz.net>
Date: Thu, 17 Dec 2026 02:52:54 -0800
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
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
X-Exim-ID: 1xe96V-00000002jap-2x41
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:59744
X-Source-Auth: re@w6rz.net
X-Email-Count: 38
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPaXpny53OaUPdUcpqxAMFrsaJDvgosl2CyTNdQJZLGuIBWXZddZfcNP37jhwKjENuo9V0DArSRh4JJRqz3XPA8PTd8uFW6ieY+H2TTvjHqOPjEwh/ju
 A+1GoHM2QKUsna43kUqmMc9r7D6FBhldivhVm9879DT5rEXBDBLKvsEKZrX0geBpXR7i6CZI7QvB0w==

On 12/16/26 06:37, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

