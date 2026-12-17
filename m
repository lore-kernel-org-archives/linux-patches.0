Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505520;
	b=W0H55f0qgs6i91jKXQYMOl1X5ciAzJhBjagvk+v7RUm5I0ZdaK/ROpoDn5DtskNfrB37
	 TmkWROhIIGtUJhn9rYHXfu2mNL+uCU3anS4JREvzWNUD0GFx4IfwYhXgiKsyNwbBL5UD3
	 x39daWxBam2A/4Nlv8Gud3FZIKJXsIKnVak3h0efJeimci09YwXe33IAWFAaRWZOQWj8x
	 4G7wS/Cgjfx8+XkUjMaH9YxfO+YsdRN5N2hirOeXfncI8+IX7ztbmuYFZ5ycWYxqAlhZW
	 XBdMMyyi5rbgU6ZnAYDiqmvhORQcGhhBi16+N+46KbTV878X2OgFbO2jukcAo7xQ4NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505520;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=/9P9TOXvLwo9ptMwx/1ZcR7rfLmHIej5z/Ncp0mpib0=;
	b=dVHnHYHsxOy+eA8vkoDidCAFcn4s+MF8xjr5bviZVe/oWHDvmU/Y7fYQf7KmvMu1bIK/
	 Ln1p+9+vTn0dh3KhPvzCbiNhA728sFukNS82ey+xJSy1Zj1v6j/eLmzxb0MSQ/4RjcDaF
	 XSXDTQf3xa9xwWLu6aNj8k28BMMOvaf8NnzFFT98A5EkSLSA77EdyP9y6NWpgmk8yXahp
	 cgwkqjGDa2C5NWxvhNZRV5HJ4XNf0lURfM6Pw8dMhky7utG0b5m4imSmJoOIkr0AS3cqQ
	 swQaBVBB7+hVsxLAMF/nB+1cLhmU0XkmB19+rm1IJvaF+kxBXLd8Otss75ORazTxcVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=XLUB6xSH;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77892606A331
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 11:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77892606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=XLUB6xSH
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id dq76xBRpoX1kwe9IVx0kM2; Thu, 17 Dec 2026 11:05:20 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id e9ITx6uCDZHbue9IUxpkPo; Thu, 17 Dec 2026 11:05:18 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b23c1ef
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
	bh=/9P9TOXvLwo9ptMwx/1ZcR7rfLmHIej5z/Ncp0mpib0=; b=XLUB6xSH+59x6akpJMr6tSgkhh
	gvsHNbp0oxczY81HaUmZ4GnivAru623npr0AqSIJQAvYoGiDepKkbUM0lz9hTghKs51UuhDzqgRo2
	yzssy8G5Vxz6CZUEEka3PqYJ+aaeeQ/iNiqadVs3qM+36WwhREFpY98+THXge/eUi6JMf1zXPOgs9
	oOoyi23LbDkebwwhEMzkCSi5TVdeKYfSGvv49v6s/ELGupx3WNKxNQGSLtzTqnL3M3r+jrojSNNPO
	AGdfBSI1id2W0FnkBVBXgTkIW02W9hWALyHb0aqhMadHLvEvigePXUlZt26ivBO5P1PpThWeRKXmn
	YtGmdOXw==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:54620 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xe9IT-00000002rdo-0EMH;
	Thu, 17 Dec 2026 04:05:17 -0700
Message-ID: <acd71b54-9a61-4c09-b264-ac1d9f3c21d0@w6rz.net>
Date: Thu, 17 Dec 2026 03:05:15 -0800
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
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
X-Exim-ID: 1xe9IT-00000002rdo-0EMH
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:54620
X-Source-Auth: re@w6rz.net
X-Email-Count: 18
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIkf+GiyvNFIAxj1pKwUgQd4Kky2UkfXNLABiJE+njNafUrZGafRLz0CMnZaddjQDMQ0LlpxpkJWqv631lP2wlVS2p1fI6RQNmBgf3IrrHmsw7pf9Ay0
 bbjaRkchcbCkkoRQnrZV150mPRx2X3L5uwkqzL0z2BAgbDqRQWqViI9Ovqx8YKvEhc//XnTxbMiXzg==

On 12/16/26 06:42, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

