Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470845;
	b=cGe/wbrg9AHiwuYI874pWzhY1wuOvae9k5K6SYesJYsC43i7D9TBJgV/ZrEvozOi/Pvg
	 VeqQRT7gYrjIcRuxDitUCu0VLVA4F6C7kRaeLM7qKmHvc26iVC5bnVmkoY+B2Fg/GKVzK
	 zlAnOMu/w3ZijPK7FDkCehUUv69uvZ1taDfsuHCTTHs9WlZ2a0w//ktM0cyKxtLSDD/UE
	 NwR95LUp6ZnyWlsNFoxQYqvDuKKDp/lvny3wYmWWghmTmAQ2B+L6unIIW4hBTxhZNpz5e
	 H2abPhe3Bkrg6NTIH2rpUPSiVvSFWDzmHmXnCd71r8WT2eKXt+7QN0CIa1JwYO+bJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470845;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=rgeFHcG3Csmghh07DqhGqRKU6slmhoQdbKtDnpnnmcE=;
	b=VgNbJlj6BXMR2D4A1OVLJP0iz/bSayD9xiKTgPOU8xsR76kcGIn8pbUAYMx8EwXFNriH
	 zV+/qyn8GmUZDw2v367XqIqfVg1hij0ozUSDV/Asn29fVyg2ZrwwBl2R0gMhnTHisP1uB
	 csHWJeHCmh0172mjtakUFsB9VRDU1Po0B9vHEDap3UHCFNA6m9m/x17FJKyhLgllRXb7o
	 ap2iUkema7r4svIrQf+nEnKokK8D50qT1EFJ3zmn2OsFEddmGINhSqKNYDkj5y0nfPVb/
	 8GOKR3wPyZiOSfGOV5e67F1e0AL9TtaezY0ZY/5r+Pc35eJ6Vt8knvXvb7opcgR4enA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=t5Swcm5G;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5111606A32F
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 11:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5111606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=t5Swcm5G
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id ZWhJxtVhkVK9UZo86xeJMD; Sat, 05 Dec 2026 11:40:38 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id Zo85xEMZ9XtLnZo85xKkDu; Sat, 05 Dec 2026 11:40:37 +0000
X-Authority-Analysis: v=2.4 cv=fPQ53Yae c=1 sm=1 tr=0 ts=6b13f835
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
	bh=rgeFHcG3Csmghh07DqhGqRKU6slmhoQdbKtDnpnnmcE=; b=t5Swcm5Gg/G1kV6M8Xe9iPd+WF
	4yWQ/jt55OFy0agvjn4oTafO6yBF/vl/zf9/6oqtyt4ASli+czmz2jTHDp7emjfd8fr33CSsG0CkN
	+tAE/SnpZnkI+Z11AewDs0Fw8RvBStn524ntVkvdSBKhWsuu2/eez4hpVt7J//N+MpAlWGZvd7mQ2
	+REVcf9bCtGmzU+SM1HKYXaMte3Vvvs+lvpzshMH5FLSOb6hLzcb/uy28nojYeAyyXaX7F8bH1pIr
	ZrQpA5iYL94TVcR9GK4Ol2QcsaogkPS1MM4lMLo+2Nm8FoRnFWpZGpPVDmJplsRaRX6PiZnca0/rn
	dTii/+kQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:60030 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xZo84-00000000bPw-2QNo;
	Sat, 05 Dec 2026 04:40:36 -0700
Message-ID: <c3c3c5da-5d5b-4c62-ab25-8f2f69082934@w6rz.net>
Date: Sat, 5 Dec 2026 03:40:34 -0800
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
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
X-Exim-ID: 1xZo84-00000000bPw-2QNo
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:60030
X-Source-Auth: re@w6rz.net
X-Email-Count: 18
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKVeGZ/wOjO8sKYm1lQIYgKp6oGxqpBigOm1w2akAqnDdvf8KX5UTwGNDAsK51OqMRlA7tZR876j13NMTtjqLhGDwdcvVpn0OBFzGnfZX8maSd5FQW53
 GNpjRsrRtSikgaip+iRP5ZNE3ZnKAsjggW9dvu/fDNiQEOwV4NjCTb+ynRuyjFDeLhTs8+3LHnVtYg==

On 12/4/26 01:57, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

