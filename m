Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437225;
	b=bRn8wDB2ktLWEo2YYT0OuQ9nH1Bny4ZdKCvWQ7a7t8kQI+BMUvNSNmkDulCwEgSb0CF/
	 4A/IVG8Rv8ihFriXqy06B20grDfyMP1Ilj8q9AFBQwvCocgqqqUCD5VIBb/dOH9pQJvi0
	 Ytuwyiy3um/m2hGi6KitmnWSTy2HP/gERFDELc5yrrnQKLVUiQi28FUyPImWOcG1evFXZ
	 rtfDadePXe5Ui9tD4kMP6sqWxXF6eY2UKjUYWwf/3JVb4WUCy64cuLSjUfVu/mSqxTaBq
	 J0jjJOW9J2g7nVXWGVrR+fYlSnP/OkyT3kpIoaWJV2C8RlOhGDDtznS/maLXEBvladw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437225;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jzKODn325bgDP5IGT3+HK5KvsNj7WsFRYiC+0l/39ww=;
	b=zyZ0xQ/eVNI6e5HelVL4n0UwKah/KWGdFiZ1QA5he/OiVT93nmq51cr7d8//Mag2EuOd
	 BxvnU5fzupvFJaifmv2hO0svn3IwMpL0QqLg1/a77/1gGLJ4vYwEVLdnhFR/YK/UVHDDw
	 Hx+jgOVNs3Zez7y8ANi9icM7alj13dYiy022ibM/QBJfZm+uDPcygyMb9d9Wh3nGxTlUX
	 fbDarELZHh8NOCHWvcrFcoTePXTM54wcs/E7AfURMiAJciekA/7AFhJVvAy7x4eJBmGmj
	 7lETHUwPa4aTqlGOXDgLOwL8wpfWD7vCW+uHSuRYSBDnFVLSn+nFXbJArkRB9E773TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=J2sdmPWp;
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCD6606A327;
	Wed, 16 Dec 2026 16:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCD6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=J2sdmPWp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jzKODn325bgDP5IGT3+HK5KvsNj7WsFRYiC+0l/39ww=; t=1797437223; x=1798301223; 
	b=J2sdmPWpoka38nre9pm+uVEvty7lnHhTd7mCxaDocVy7SSx2uoEnBE/vCdZ7gBz26L0lLPVydIF
	RdSXxIsFP5Rn7ng7ZArLA1p57LUYhE4PIg9BGq0e87ZI1XzZl4xN/aUBOKcI+XH9M6A5hLMsNQUjQ
	fBLO9DNWdT1Q8Rltn7Jawa1iDjsCwACOxRM/qjBMXCPiWyF7d0ktURY0tOZ5U8e4zmKeEBuO7Lc+3
	K7/GCUoXAhv97ZvSYP890oakdKI6naWPaT51L9NU6mtgjfkG+8gNMM1wB0JQrqNWryr9iv6vIVFyx
	Dnh8OfIupADlz+/fdTBYhKq1HLX2dokjyZ8w==;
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Date: Wed, 16 Dec 2026 15:58:06 +0000
Message-ID: <20261216155808.34284-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.18.69-rc1-gbf93d52fcb62 #1 SMP PREEMPT_DYNAMIC Wed Dec 16 15:31:04 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
