Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471584;
	b=2sPEGZ4v8nt14Dr4QacAsm9tugQqOM/bPy1dJVN0NxSzmJuEj/qS8iYau57Q9ldY1TV9
	 1bAm3WMhg4iR5AzehsxNr3WEanEpXdD+AFuMzltr5uOU8o8HFjg758tIDD1F3UbMyVjPj
	 7kNsNoyuASChvoBZD9mhL4+NqYeCy8DKQlOs+AmWgP0aQl3vNIhCOhhpebqgPp0G2QJ1U
	 xQViv53iYT9Lf7U3DVqD+EleodKiZS2fY5cbWxZdaGBJvO0IfHvAi2mpXVbOm8Ulp0jib
	 f2ALZ6OUlNyZkJz8l1Yd7UfR9EGXyRgC919u92C+/LIb+S+yU1jLEzoSlH3k5pEfing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471584;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=CFDhUuIKmmTJjEgXqGYTg5WKAYsUbTCLVGudud6YcGY=;
	b=Xpw+bCPfNy8UiYGQjYsxxrqWyOp0r6i9ejUbP8RsV69ZwlmTyKznwAoV4Psr22GRbD+4
	 2Iw4IdZyXNgH94pSxvtF/IW3D7v84d8OfEeI4Vwo5vNpgNeLyBBw8JL3EF+6S5kRM6FAb
	 zQvsl0SUjHd7E11NZRNB7G8SRQEQPTAJRZek3kgitFloiFDz5KTXCQsjzDMdm3TfHsnAF
	 E6hBYXEZ8gHualKfkbiT3dG2tEgKYq3yMDN6RuyjmKzEXPnlZFcsZFsG4L4wbOYK1i3zd
	 v2Y22H4BVt0OWtRJ+LH2YDmTzXpPyaTj+5wCkP/zA7M9lQbiy4JLFPqLUIOBMxwvMQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=avRtVxfu;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968A8606A330
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 11:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968A8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=avRtVxfu
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id ZTpTxpycMRiNxZoK7x4LJn; Sat, 05 Dec 2026 11:53:03 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id ZoK6xua2Bl0cZZoK6xI8yh; Sat, 05 Dec 2026 11:53:02 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b13fb1e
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
	bh=CFDhUuIKmmTJjEgXqGYTg5WKAYsUbTCLVGudud6YcGY=; b=avRtVxfuXJEAaq1YwUN2mn7UPH
	LGYdu6OPUm9BL7X1lV0oVYS5+xFZzSUVDzV5qBDFqHsG+htqZmXr9JOc8Ju8TuPW9IVADy8/XkZm5
	aLCZvCCyGDwzef55KqLhfV8kR2RUFmOjFIIT8fUaztSW6xc7bf1zQEEER0uJlWIUHF2QTc7i0KUTN
	GzYSlTTvB3TB8Qcg6kbYQoqqjs93QOWzcc8eT5hy89vKPoQNjBp6o6g63YClb1sOOHLmrEP2aHUMa
	nc/OetOmKK2Xy3lSssCgMxFxj3yNHqKNn+59ubjhCHlH5gb6sptCEqnjXUenrtyCBPRi2xFWoXsFz
	ZVY/EWfg==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:59996 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xZoK5-00000000ioQ-2W5y;
	Sat, 05 Dec 2026 04:53:01 -0700
Message-ID: <2cc4535d-319b-46e3-82cc-8b7d7a660a91@w6rz.net>
Date: Sat, 5 Dec 2026 03:52:59 -0800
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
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
X-Exim-ID: 1xZoK5-00000000ioQ-2W5y
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:59996
X-Source-Auth: re@w6rz.net
X-Email-Count: 58
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfP35Orz3IdrUOnSrzVZ49T7mhd7cQoJX513/wY4ErgfH5oYJyHGuBtxd/GkBDhJ+GJZXegPRP0o56y2WEVCBUWWpAstjmTRyBcRdz8OsrK0bxV6kfCZc
 XRonq+ehcYn4yh4+mFCJ9ZGRhWiIYuxWZIjQpw/zL9UfDY/BEZAEZ7UBUubV/Rfl72FqlSp9P1Eqow==

On 12/4/26 02:00, Greg Kroah-Hartman wrote:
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
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

