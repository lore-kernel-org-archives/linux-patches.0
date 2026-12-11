Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992380;
	b=ILopA6+5AwBsuhdWvTPOxbmUsd3R+F3y5A1cwaxg7E06/U7VhYX59evaHvTJvS5TpTKY
	 2PVZHGY5t+9zeL4lb0hSOtJf7gaKhnLRqvbkceKox0gf/6zZval249MS/JGxNhpjB9lw0
	 2Yzh6pVwMZddZe2zm0BlXqQFqvbM5zQ9cKNwDwt42lHElyriduVZo56yW9lDBgQSOkuSZ
	 AuxZF6eYyeL2IOiFY6E9kgP/Gzx3QYL01rhoTbLbPtSQt+cp7QRBxGtyOBLQtWS4UDe1r
	 6Zu7ZrJANdL1HB/iCqrxgyVXpGB09iE42Ojjy6TzWbvLK4OnEaHfspMv+BJMUKRrjsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992380;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VvttxI7Hpsuykf82dhlt4Hhs67LWYuzcY18IgB1Iebo=;
	b=H1hFR3sicrcevWfn2DIUq0W/cTSGMIJEcZoGG3TRQ3S4tY+gpkbx+uQbl9P752CRnqN1
	 +U4/yPDsAZ4PzIJHj6V44H+K6wH/FRi9xnFe+jG4dxRSnPcH6IVTLr5qdoXY7EIpAl+90
	 U0rzPA70pGwz67NxNVDV6SebBORrId1tHYTkU6WRtGVyIf0gioIO2d8CnXX+5tYvACABw
	 mKvxuTP/FWBRDRM7Y3bz551CriT/Y9Ux5k6zOJ204ks7DbLOJGWXD7uI9sT6KIOMCqArJ
	 2VmnUcVm9FzcJCzelLXsU3SUCRx13QePgWXdDAOEDJgYAqZhskTRcjjkWQDTABxd2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=bYNjPi8k;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45679606A33F;
	Fri, 11 Dec 2026 12:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45679606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=bYNjPi8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=VvttxI7Hpsuykf82dhlt4Hhs67LWYuzcY18IgB1Iebo=; t=1796992380; x=1797856380; 
	b=bYNjPi8kwyTrkTAD0e7rY/9UG1UrDeWcuAdwd2Xt0uf4RuPEQZreMNd9vFYqdFsvfUagX7l13RU
	/lMeHHWLVWKZ7FLCrYOzhlgXcEgNNsJra6/Q/dHKvEqmUczwcfPLWDBJhtYO17zgb2fCZwrpLgnn5
	WJRbPe4O0UcDz34bRnS9yCp7K4TZobFTpI2wo6m27bA+KAV5Iew6Z2d2gHEPVRSPV5BPTgVJXHKRf
	x8goLAaxO56NCfVPnNJZOImezcV4ao60gNRJU4Daq7v99sGDgYiPwmWaDiiNtYQx6Hd36fIG0E/80
	0lFUgdzWv+AUDQ6dkY7++/Fjb58vF5VPmjhA==;
From: Brett A C Sheffield <bacs@librecast.net>
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com,
	Brett A C Sheffield <bacs@librecast.net>
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Date: Fri, 11 Dec 2026 12:24:09 +0000
Message-ID: <20261211122411.19349-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
References: <20261211105211.123655142@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

# Librecast Test Results

044/044 [ OK ] liblcrq
010/010 [ OK ] libmld
124/124 [ OK ] liblibrecast

CPU/kernel: Linux auntie 6.18.68-rc2-g7493f3943d0d #1 SMP PREEMPT_DYNAMIC Fri Dec 11 12:13:20 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
