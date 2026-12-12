Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061294;
	b=RgIyN5DKPUNRwwtVg5RxR8o8llLN0KZWCuoCoHT3xuss09gDkG0dXr2xyktpX2gLXbSD
	 bjuEhjBlHJoCLIGythNYnj1QXuDYav7dywzigR36lA+7jMBJUbIsNsY/UJRi0sbR59sQT
	 JomOEvbmyvuf8LBMklJoRDtLxTb7zIgZleLv7YHnvelW9qYDbbWFcLo4/7Fdo4q95HZGL
	 OukUi1nWWsyL2g9hByseYeYRubvU3qNNgyM0/cbmqZc7v0noOEEZrTaRz7gkRDN7IY4V+
	 DOhe/bAfX6ixjgX8mN0kq8VD5l38xsl2mQvY/80TMtFOJ1yG7OuzCUioZjWtqhW2zNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061294;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=+PeY/wXZtChA0wCILuGKoRIcpqdQRcvJrlYRculVR9A=;
	b=sUWB8xWswXnumUnaJRijxg9yQFIE+RnpRmWie9paPa3cpTxaELYVbrrIKlIn2bcbaA+y
	 tCsEVagV7qJGqlNFbC3+OBnq32w49NcSmGb5emeh7FfmglDjXWaDat8IgpuAgcrcurViF
	 NRHfdYNkA8SR1bKL/MqHvkfdRGJsLfI+sTaIUFt+AEh9SsfMDr2rUyRCcTxKfZxQnf9l6
	 Vlr2CX9m9F1GwrJR5PFvgzOYQFUffJdzMjWTWQtZrbilPT4FHMqfOQc6+O+NbMD77BW6g
	 1VcS7h9/yg74LZH51/zVWAMOcVoijKGFvJoj5u8jPAIjFQgAsaxaWm3knaSfv8L83rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=VKvxF2DG;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927CE606A31D
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 07:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=VKvxF2DG
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id cGnixq5HRX1kwcHjZxOCh7; Sat, 12 Dec 2026 07:41:33 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHjYx3elpdTimcHjYxog1a; Sat, 12 Dec 2026 07:41:33 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1cfaad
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
	bh=+PeY/wXZtChA0wCILuGKoRIcpqdQRcvJrlYRculVR9A=; b=VKvxF2DGgMs3Dw5xapyXIeqCPm
	LTpVBBNoSVA4Gg0huNEXnQF0LpD6KHN2/GgW61G/7XVs7ev4iIfFG0cufWUGPq086ovvKc2FmTXYE
	KSma6o8s3Zwo0A8pzeB4fYddEnV2Yi5wuTua2602vFh58Xl7admmGib5BmWsUme40UwS2ualn5IT0
	X6htW0Z/Bl3JGM2qAghTfC3GkFbS47F7fEP7SfLPj7rPQJXvt+k9s2HLYM40Nmp9UTiyZ092mXK9O
	ZmtnNw1LeRuuvlZiuiytxEgVoIJxFOD6z/ElXig5VBX5SvTH3R4mLNZpxDkRP9HWmu3KuRZi7NvUX
	zktNGwkw==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:34048 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHjX-00000003dOK-3yNf;
	Sat, 12 Dec 2026 00:41:31 -0700
Message-ID: <4020587d-282f-4577-9a87-6c56c641eef0@w6rz.net>
Date: Fri, 11 Dec 2026 23:41:30 -0800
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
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
X-Exim-ID: 1xcHjX-00000003dOK-3yNf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:34048
X-Source-Auth: re@w6rz.net
X-Email-Count: 58
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfG62JjXPHelRdmdzsFIqulwlYapec6KchHy4KJWFenrDqQx2x+j0eZ3o+IhY2OIi6dlgRdhaH3HDK8sGwpKYCG8fg98Mo9NG3aYNOlCwmpBFBialH2SI
 nYmpqOlmaQNB0d6sENzmS2oojOTs9SA/wpD+GsQ1vHpyJkcv/BFDiYA3nBcaYVr3wI4yXXfA6wgzVA==

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

