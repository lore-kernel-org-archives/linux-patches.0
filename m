Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060940;
	b=pcQee3NIjgOGiKsk344kYPOBd0rxvY8adSudZSqEE50Vg6fUhf8DSOt4QGYbvpdEnNeM
	 fuHugqFYmmu6OTvdx4nUpcORTCBOUx9gzmQTwYVYI8Nj+F8cvBO2X5WoHc3Iz4ufKuUZV
	 SKgxUAkCT7REcNgsLBIIduSr+C3rpwYdn5qn8f829aq3K05w/370KQEaC5d+Dzs/nLzFI
	 2STpSUF/M+y1aGSxvmTFkZbB31xOA65mH+mEOtfaF2Xkb4yFMXCWwlVsBZ025SiEs1Jw2
	 0P8lrhoSGYk0R006qjsJ9DrsXHi8uO6yXELd2DyimQKkz7dpYxLF/5fYdFiUxLNFGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060940;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=MXhqxF7WJumQ64q8WanyXaolSdx/iUO/pUG9cO5zfjI=;
	b=JHrCrpnhKZ5nEEksSguwsGYBbMb+wA/epvDvxR+2300bszv99LRxTQuk/dI+IGMCfntB
	 DzIzFPSSZC82AYJICY0fcPIdXfl7STLpAvj+6dJOPKDjQjgwmJe9VvWBkc+/OuhkmouDv
	 83KmJRZB+qoJ8vhMdRK07jStIY+J5qPozrEbXKDONfbhfRW7vcRnWO+fwzM5c4bbHIqqT
	 B+LUNiwiLBYLxEfVvxkhdJrBlm9vOYAeZUi4kp09+Ne9k8+COk+5IC+uQ6IFzarw4B07Y
	 XXW5h1MLbkzbqzu9GL/nYOfF41vyvCE84/4l2IyoX2Ht/kHUSITWV8Kb1MdmrMB+tMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=swQ+1vzG;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B5A606A329
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 07:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B5A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=swQ+1vzG
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id cAZcxaMcWV16IcHdrxSLEd; Sat, 12 Dec 2026 07:35:39 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHdqxgU6dkya2cHdqx47fn; Sat, 12 Dec 2026 07:35:38 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1cf94a
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=yGsB9uhfIywJpVGAxqkA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=MXhqxF7WJumQ64q8WanyXaolSdx/iUO/pUG9cO5zfjI=; b=swQ+1vzGtfxTUjO4U70/rE8fXv
	ysTRJpFY0RgnrWHz1Tfgjwd+oryVpPQGJI88NhW+IOwubNOUDO6Nc3Q56PdaovEIbPwVMJyFRiFMH
	9gMbNDps4aeFo0UgOE7lCd8T7Vuv+UdxjBgR2W0Siu1D9wfZwWhAXaiQFFVAtSWjXPbWlP90byVIW
	c5y8RqyQNGK2PZxgcPg4trIYVUAd8ZNUP7ctPdeeFiBBMM7E83Vs1NHFuDZCXKgHEyDywX5vrWHiy
	fwCl6Wc/1fI7VZSlgDbzEmhwaPdzRw0y+brlEw9W10bA0GMVFpqEjmR7LhQ2S053n6AAULrdYGwxE
	Rcq/0vAQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:34758 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHdp-00000003c1N-2aiR;
	Sat, 12 Dec 2026 00:35:37 -0700
Message-ID: <b1114e9a-09b5-4512-85ae-133498d87b5e@w6rz.net>
Date: Fri, 11 Dec 2026 23:35:36 -0800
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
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
X-Exim-ID: 1xcHdp-00000003c1N-2aiR
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:34758
X-Source-Auth: re@w6rz.net
X-Email-Count: 38
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPEJq3q5pgLkJgkahe8ZrCTLlWdPw++mj6mwsK3t6tyR/j5QA52ezKovUI3TRuUN8gzpK7YPqv01yb3SxPoCGS8HoXBRctkb6XnP6HELLclBn19Ye8xV
 zMFhXEaw4wwqH/OSNJNdv50OJrPe0zc4rqRpUdd3+KRHto6qxgly5sQvjWKB/hzGWFFgri+m2NT3bg==

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

