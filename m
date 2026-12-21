Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877754;
	b=rkPQH7cBsuIsOiZPsJ4vC/WAuYxGKPlG6MnKJ55Vz3b2w+196ruy3Oan8uD+4ykYEAt+
	 WOaMhgshoxQXlaom6K3e3Jj3exmvFtO7F+5mCn4sEJO7Mg/DdemRop4r1mMN+fqT6fUAn
	 KLoMF/f7qHN8JKbaUlztG2SeMaagpFaO6ObD/+F09nmLXX6wTxnbo0huet01a69Dwr3Y/
	 63eHnx3C9Us7NKG4sGob55qtWRhm9EoO9ZEb4ghxp3QRPj7DwRBA7dhi4YcUfwddRAQFN
	 M9Nt3znsWjfZdn+S69wl2u0O+UiPsooFMKqeLDBzTeilTV0BGaEjComjxywgIHmLo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877754;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nTP83NUqVxUbiM+OhtGf/FzCCtS+I8ekRr0oU3AuJrs=;
	b=OqqSp2smgxcprbDS8/SZogyUgrbh6GGjDIcyYyaqimPdqpSYKpLMRZK27cK+iyrPf6Lp
	 FPhtPX2bSavKi+duaHl+z1c7oqK4axAHWpHaGyJwaLddNLMj+RRvrTFGijYhZCB5rbE6r
	 2xsYN1QqLTaiG12gIxYzmEFY6pyaxIBv/k8E7toRP/tJ031qIVODMVTBapHi5unjvNNx1
	 FV/wsqU2Ibh4XeA0Vt6P8zlZvtVO0Pf5VSijhZ/mr7rBbH2eS+QNVutq01m40+ca+fOoJ
	 qhQyD7B0cdX7qaX4ss8oichV/06afaY4+2LDFExbek0MeMQPmqaVZ0VLGKDVnKOhmlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b="O4/QjAkg";
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6757606A69A;
	Mon, 21 Dec 2026 18:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6757606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=O4/QjAkg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=nTP83NUqVxUbiM+OhtGf/FzCCtS+I8ekRr0oU3AuJrs=; t=1797877753; x=1798741753; 
	b=O4/QjAkgFto8M4MHPwdHzOIkh9eCAaUr8NWnkcwAwCEYZbvxPj/ZEpNGI+HUxxngE/UbuN7UGvU
	rWL68WhNsHPtD/+mMpQZGBulnKqrR4DLbm5F6t8iDVWjpA5VnPKe73U9SJnyUGMxAOxBv9LFGqck1
	aoI1qLEcEpxhc4NdIQ6CBVyh3ipSTRZKoYYJct4qyBlzAULdvzYE1qIHlYSQMVr4IKOJ+P+wcvkPw
	Q9Y5GqOL5j2H/Z0bfg0epKFUO0bWfHm2S9PSHBej80glr3GJpAD4GWevRRM/nVe3nL30SI10vP4oz
	isk+wFQn5/2a/zsXfECgdwen3qFUweSFkq7A==;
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Date: Mon, 21 Dec 2026 18:20:15 +0000
Message-ID: <20261221182018.38425-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

CPU/kernel: Linux auntie 7.3.11-rc1-gf81e55b84457 #1 SMP PREEMPT_DYNAMIC Mon Dec 21 18:01:24 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
