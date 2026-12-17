Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500077;
	b=TAmwH6CkmulwTpZXRJ0GwTSdE/krAJgaCFIA26gk9NtTLjH6DyCZuSWcgWJ9bfwDQjmX
	 KgRCkzoNSV/u5gLwpyiNGJeB1nR4sb7GokDgm6VG/UW9Efxwk2TIXpNQ7ZfPFGF+LM48w
	 nlSlZoQr+n7VB0ZoM4OR2YqsVFolJi2XjnHsQaQkOQPrguXFbhBOMVc8YCE77HhcUTM1e
	 eWhmYeu2tcubANJj7klmBZJf6u9xlgtt3by5E7ALJSYujT4SILpy/DhDroLe/VQFkxdrr
	 nQbwWikscASc3zhyqje2CwkB81hsXvodgWwMsNft+jcSsHBSWUP6N6GFSO/Z7CkgDOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500077;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HiuohUe43qFbbadYICLeCiNd6K+qu5hGyO+3A7IviL0=;
	b=BH9CzgK589kVRGDRU2piGgCjFc/7y6IwKr+RGEmUmJciX/0q95ZEICGUzmtiNI6K+ffc
	 zY/hyzKrwg2ukeSb1C/b1rof/2BDmP/jI4MCEkibQt5kIQocKs+WtYsFIbu4Pc9DJjrIg
	 pRBoxlQOt4IRO8lUvbe2EcmSzJ6SaVn2gSGfMtgPPGvVsOGNfSGx4q/0+2YsQAtyhmL0t
	 5c0Vk4upIVnvm1VYKSm6TVjdR54FHNKaoabGWZoJ9xgfv89KUxNBeeaU8Ainpb6FWU4oI
	 n9E6dRW1lU8rWQGQKSzNhw38AH2qtyFktYd5e3W7QNj1YlNuHgBpaaWlCN6rHOBeomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=e+235ee0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DM+MKWqA;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE0E606A6AB
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 09:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE0E606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=e+235ee0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DM+MKWqA
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id C7FDF1D000FB
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 04:34:36 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 04:34:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797500076;
	 x=1797586476; bh=HiuohUe43qFbbadYICLeCiNd6K+qu5hGyO+3A7IviL0=; b=
	e+235ee0win1udsVF50tSuvTiO+fGvyiOhyEZFab7qzlXxV0jLP5hIZ46nP91IwM
	JzUQIqwYxEJjd5OAaL/PBfnUQEkrFz8v4NuCcLl/IljaljaRN3zOSARAP/pHESn6
	WPACysGPVPjaC/QvhZWqm+ZggoDJ4TVhEx0MjbB8s4RMT0BjLnB8mViay18FXOzN
	COOd/qnB5VPYLKHpbaL5giNzcmnTlvrtlp0hhQTl4zV334gbcYmfjGyoYtZCRDC0
	Z6D+tFIdRlbzhMicHGYGzrYBUs84gPceUPPEQcDFhhneoODqWNMjFdKpPRRsJU9D
	0NQg+2JHrrMFOdQ+fB42cg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797500076; x=
	1797586476; bh=HiuohUe43qFbbadYICLeCiNd6K+qu5hGyO+3A7IviL0=; b=D
	M+MKWqA3xVYpkQFoqA/Lzh5fwGZLr0eeY+XyOFNURuIcUqyq28QHT+NlXp4ZocYr
	lQv9j1cpVMzLFMiHofUT1TXQlskhwtvQNYGZsDcZPm2BE0c1VRqdZ/zaonWRhdAI
	4Ss+alvTBQYXY/yPdRmU/qZNe7wDEOeqGzaXMETdz1Sjmw8Fe6LUdSyLjIuZWC6/
	38yXTB66hwCFS/KmDuynjyTGgb42ft/ajlp50kuTNuNIPDdt4my0U7eDzNTknenS
	DZZlVL+YI91It/8Sjyu6KSEqfwXwyV8OS4xWng00/ib0jvrXiglaFktnFGRznpmN
	7FEPmAu7ghHqnAWPp0LXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797500076; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:AxA5GuweYhWAuvUDKzsQSyQUCH2/+LMq1oyOekp81JBhnEQ
	+fwHz0F0YWCssal/a4ECYSGoerZMPELdG4BVCZkLWvc3XADyuyHWVVkK1bJ872/h
	zGXh3UeoiNWB1fDN9sYZy1QLuZs2FYMflqIUmvQ9IOPz5DRB/QyYBVyBTf88PK5a
	35Y/4LvErfU26e9XAKjK77dlI+nqkbhLjqLVj2QrVtCuR422iWHdXK7zNHB6Rgvr
	IND1rLctfXS9WTjJ/CIE3kNPdScKx1kfzAcZZsa2s4Cmfj/uNe2Td6y/BZZCpyoc
	wH2cYXDy70C2RZRC5GQjwrXYWtVuP9JS+Xwso/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:I/Wy+kYyPr9OQ8vTRuqHy0tp9BsDdxGB8+RO1IWwgPU=:pDIVCqed5jDA5osRaKt2G83smfCVamtiNXvjWPBenuY=;
X-ME-Sender: <xms:q6wjaxzynUR4VQFqq71WeB2UxByePDP5MxZg6I3lK38CnOU3F_vRjQ>
    <xme:q6wja9KMmHRsiVDne2Xq4hC7RNCuFG_w8SPaFKeEEIsRCdmP_DdNxdEku9iMKsgrW
    ctNuflf5WC7WZ0mHkeOz-7fzJ1LZljqdIShkpF81ejCCO9-Rk30SBVC>
X-ME-Received: <xmr:q6wja22IJKpdvZaHxb3AbowZRRffpRiZb8rFfN7N_w5_s7w11FKa0WMRrJikTeTdCGC50r1IEJsTAj3nEtMqjz35efi_NOIJ>
X-ME-Proxy-Cause: dmFkZTF5brFbYmEPeyr1GtYXMPPdmuZQgnB4qrLUciAfAxgvRsZEMlLW7fraAzBtYbygU7
    0OkxEMqRexK2h1kbcuLtcaSlQ5Rs9E2RKrxvfmUquDxRcErGp8D31waU1h/T5PKJYGlOGp
    IUpHV3UjUSHwYLuwqMnwav4CBi7rJbVdf0+WIS5W5TIjL49MsSRbaSL1lv/VTT4WgJpwnn
    c8P1MnQTPhQKYQ59LzD1LV5ihKK6Fl0jMVk9ycm1PFLFVD1xZoc9Mu/8B/V6gXlACwDDcE
    C69+jlMNRsX9/DLio4L/GxO+BlvoNqK4baWOI4NVEydsuMbgpi2ZRVk1t1X1ZrvqfU9lKD
    gyetrMWDrKvndXxUBTH3Pw3Zr/mNgbg/0XDy8s1SIMiUJwZFqZ9Sht6GXSrVs4vaQmQftp
    6DmwSw9JRl1SPUPxOaaOPbwsk7uNl0uZ86xVmeDLDW7ZnfxvhK9b/l/kbE+f04lvEclXkg
    bNFPlg4jN6go9mEMfz+N3uvJ3KSTCiDK2KzOulMS4m5eVgkqpCYfPj+mzC3pGvgidb2uCo
    G1Cjvbp/ZcStKlgKc9qMIQcReRVq2Cq5L6yu95swbI1BJq7l3imeZq2SXV3r2TLREkWq2P
    W2V2qtiUojh65ozF4ca8YAqtCVONLIl7nBOFXAJrPRdgxg0oWVbmtfOSF7rQ
X-ME-Proxy: <xmx:q6wja3fuDuJ_DM-DIPDo7f-g3X4Qf4Ex1QVx8m7bipO-7-j0lz3kXA>
    <xmx:q6wja64rui3vTJlkfpZua81IGXstmIE9Ds6aRC68F0fKwoULKzMmwg>
    <xmx:q6wja6-DRqQkFopFwtVW0cB_B-OBgjgqK7LXA3Jald46Pe-s_HLTFA>
    <xmx:q6wjaxJtc30RsdWWrLiWm7FMj2-ry20ZDpv-INK52zd3St_u5nt-8w>
    <xmx:rKwja1GWWkMlb8cXCGmXzX1oROY-xTrKwarCVYf98PyV2oqwoMdpWFLc>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 04:34:33 -0500 (EST)
Message-ID: <74409a87-4fdf-4645-adde-b13eec303c85@pobox.com>
Date: Thu, 17 Dec 2026 01:34:32 -0800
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
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/16/26 6:37 AM, Greg Kroah-Hartman wrote:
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

Unfortunately, a change in stable-queue after 6.18.69-rc1 introduced
a build failure (I tested stable-queue as of commit
ac050406152a1e564a64355d3430e2aba612d01f, "6.1-stable patches"):

drivers/usb/host/xhci-hub.c: In function ‘xhci_get_port_status’:
drivers/usb/host/xhci-hub.c:1193:15: error: ‘portsc’ undeclared (first use in this function); did you mean ‘port’?
  1193 |         if (!(portsc & PORT_RESET)) {
       |               ^~~~~~
       |               port
drivers/usb/host/xhci-hub.c:1193:15: note: each undeclared identifier is reported only once for each function it appears in

Reverting "xhci: keep port link_inactive and connected flags in sync when
polled" fixes the build error for me.
-- 
-Barry K. Nathan  <barryn@pobox.com>
