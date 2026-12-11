Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992382;
	b=WRUZEBqS5v0Sx3ZK6BvG2pxdGVfxBEiBjm8xQWDmDSRL4YbdZFGYJy2Q60CBcztGB+WG
	 9OhfuHOHPx1U1SMdSgGvCibSFn4r7z5KpTiiAOgZZwZX6Bm5cQpgG0FavDBrkwc1aK4A6
	 FSvJphrCIBQfZtLdBKl/2HdC84fgHM+CUSAqubVP4AixjzdgKj+klPCUQsk0v/jSLfXBD
	 l3dLgSuWKv21usWuy/f/kxIDc9epqiFDAoliwzucA/4sR61g/znT0ZMDnUS1ylmAJearx
	 Dbe2T36t/G159AR/HTejV9oQhsxAFYhXvbVFLiW8ZytMvnR0cwWTqAvCdpDGerblL9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992382;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fGqMUU31u4El6BbLpqV/zeLzubCMW1QlrFh0dlTDlgM=;
	b=vac4ezfmKDrrs7rLGyRHtdY62G27GQHelXY8BpAvmIE+Jy8qHkQ7jtgrhcka5QXawP9L
	 voKIg/zOSSG4SmtnkPUNaQnGipM3+oblwnTdiNkjDxcWSsazxiTsshRXUHwmmX052dn64
	 uaQW5iSOHuZKDufCXtuEVkbKqAAT/YtcGpoUC1k2sXq1sl89ZhiWq2Rdofb1RKFRe4qM0
	 8sG5P613KcgK7Pl54fRvfJ023p4phBb6vqv3eW9ZWz7YU1VUNos4hsfabqMsKpFDIZTtR
	 aKVqHldqdjVM6U67bgSVROiaZObaVn34jqXK06YGtdWUDMyHT+OwVQwQg8aE/pkEgjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=jEGXYAvq;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24399606A32E;
	Fri, 11 Dec 2026 12:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24399606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=jEGXYAvq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=fGqMUU31u4El6BbLpqV/zeLzubCMW1QlrFh0dlTDlgM=; t=1796992382; x=1797856382; 
	b=jEGXYAvqvWNVfzPxXqZnVWpX3lbJqgB1Bp5HUbGRFaOsPNFktPPrhen0coZwK6LXJTNP7MTtXV1
	2JLsdUsxnIHbZ2sIw0+ViCieaZOEOIDWCOg9euQjkdXNv6CQKj5AbIUAsN+/0BGp7vCtLIWSILDkF
	/PCnA2Dk0jjwKoc/rXij+MdfR3gzRhNvJO344aJ57gilLV5av5QIOMrXyfPf7PdarOX5TJzXe4PnY
	e+w1NidqXzv3Dn8j6WMTzo6urEKJVrEvWLMjg2FMc3xBLkl2j1rG60zavl7Hu2LL7YI4On/NRcGkl
	tgy4RY9byRapSY7Xg+Hw/qTrXspFhucxRPxQ==;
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
Date: Fri, 11 Dec 2026 12:24:12 +0000
Message-ID: <20261211122415.19387-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
References: <20261211105158.476393655@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.6.165-rc2-g997361a7a698 #1 SMP PREEMPT_DYNAMIC Fri Dec 11 12:16:16 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
