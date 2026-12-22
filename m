Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930451;
	b=wpY/wnjVxcaKumu4Dp+fA74104gZ5MNW18naOToaDn/idC43lxYaBgKB2L7GRfekhE+r
	 FrRfKQ/3VDZ71SkHm30ugfOrHtgSEcioXsJnHfpqUge34PJRYY8+Jlsnm28W6vIu615+y
	 4pr6mIhU0s/6B1WmdbBwEckO+4xYky1kYX24QKnA9wHvryPYibLUfIRCFCUAmHeZclvZu
	 Ok+ISsobMtFucLYn97K1rwB/JeCSgGIuukfMitSlBwoDw7a/E7j0x16ojgyr5y/x5IfnK
	 yeyv0q5xpTPT9lIv7Oee0tP+A537C+y+4+Xm9tCFxd5UeoKXHcn5PPecAVQ2FV2RotA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930451;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=VnL0/tBtAWEc+BMuLOFWFBv21a02fIjST3MKbiIKt4w=;
	b=IUppZ24kU/FskVuHQONuqgpmrs/OC2LbaCYFBjxY6TtF28f9aJ2BEM6S4eJPr24Yno2H
	 vgZKCIle6et9NgN7QMHTlfDzT9L6CI7WqFyY3hvENarI2sdnX8YkjawjDCDt/zaLSpqhA
	 A6OQ+5QTdyX2YRdrwhjkREUiymmVBTvveX4/hElH1wFM8JgUf5kMRnuQzvqoGr9p2xOOO
	 NM9RdYe3HVypZPMSLyEvK1tVvSNVyhP2fJOYcCK6HTp8/Ut69Gw92cWoAeIDPmXfcKv90
	 /83JbscjxrX2/tQEHw6dPvu87gL8ULTPZjysRF2BEYPfMh0R9aJOyrmDef2akOOyYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=l98gaw1O;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BC4606A338
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 09:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BC4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=l98gaw1O
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id foz5xZgFcAR1ifvq9xSVDJ; Tue, 22 Dec 2026 09:07:25 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id fvq8x8FbGuGcDfvq8xPGY8; Tue, 22 Dec 2026 09:07:24 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b2a3dcc
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=1-P8G7zBh95cs-mikBAA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=VnL0/tBtAWEc+BMuLOFWFBv21a02fIjST3MKbiIKt4w=; b=l98gaw1Oh2ahdI3075iZqBhpMJ
	4xbKEK5kcK9pyvs0i2ghrKWf0rwN73zy6upOO74F+FmTHfzjPzd6tvlz/eLpwjxQLNyDW2h4F5yNx
	kT1NbZyKA1oq/olPH3+gIQYRHurIRGGc83EWf5Un7FANnO+KWrLwBS+8sA+GSQ77VVQGGjNYxXO6O
	R0vXCxJOTYOgHdY++zPPmso36UXoJe1eg0vO08cOv7IUgskcG26K7I8arNALvvmE0GpNe7mIkvzVn
	htM/Tdk/O6drDanQDDwpGnhaAi0vVrFrL6dtJRSz3lfOPMz8cu4ySRLtkz4tx5B/e/UglEuZFKyRr
	bF/mGVFw==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:34706 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xfvq7-00000004JD7-2L60;
	Tue, 22 Dec 2026 02:07:23 -0700
Message-ID: <7d2bd5f5-4381-4e92-bcc0-56604e9214bd@w6rz.net>
Date: Tue, 22 Dec 2026 01:07:21 -0800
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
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
X-Exim-ID: 1xfvq7-00000004JD7-2L60
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:34706
X-Source-Auth: re@w6rz.net
X-Email-Count: 18
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNFCgCXYzOomGGeONA+XAKUfgDZELhDbCNLRAIlU9XUnOe5dfInOZ0KG5zfyH3Z17Qg5oi1PUxZRa9YjDk2CHEbthkhqMRs/7LeSVI3peUFdmKS2jgmo
 VUE2Ds+LJ9MoWNlQcIxuhoHP7HRF5aJbDbkaLwiQO1G+/bxpAR3wR9fnxGxnWeBazF/ptJBk8iNjWA==

On 12/21/26 07:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

