Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437224;
	b=eKqDsghgb9AnTRkN+i/7YprjBaBkVg48Sn59r9gICZ9wz7Ef39yB3U+RAMmfGy/qHSPw
	 XRxk8DIsDye8rWbmFxO34w5uAc0QNFuh3wnEijifysYLWmPzsW5tcMNbqT+Jf1sTz9cSm
	 7bl3/q6dMnHDtUYX+VYVLydKY860HUSMeB8ZjCzvcadqAoOC+xeA+C3WFAwMCU9k3IzLm
	 9oN7W6tG/nZdBRMTPm5RjXJMnwpfmuL5H2Z0z+G77tZd8sTBZqFWpnr41/W2gGQQ7QwUs
	 UAOgjRR3FMoqjZU0ttR06U6P4PqmXqhiGmhc8Kwcj9NFc0W+eELvIppcM0fpF69wClA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437224;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Y3bmY5mAWri2JHs8byo9kaoP42aNWprqtjRahzRphQ=;
	b=y8JrxcT7nFPOp9dtHuxm6Ws5vEWpUNp7Gd0vVv+cmUklt4njiEynm1+Vhv6lARdAaiBu
	 4huAMGenpwNc+UyHi0PsfUS3Ib9Z7dWQnHlFYoJKth9i4vBA6f0fe4vxMimI54p5xOJYV
	 R+r4hFMXjAuE+rHZpG4zyVbmnjFF3zXoIicOGbyU+ya7U1jYE0lVIIM5Xaa7uTSTFgDKu
	 s7GR+LBdEO4HBaaVSpInEr/8x2ujVEPd4mc0fMgkZSuoua4JV/pRYPyboDgt2xqOq0p/5
	 Qo+BKuBfG16ks7WaHahNhMyRLCVzPAzhlIia6eEdTr0nCg65Zsy8+BatsbkFw9jZXhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=lrxXgxv+;
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E24606A336;
	Wed, 16 Dec 2026 16:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E24606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=lrxXgxv+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=7Y3bmY5mAWri2JHs8byo9kaoP42aNWprqtjRahzRphQ=; t=1797437222; x=1798301222; 
	b=lrxXgxv+XpdSLUjoz6m809vAkEg7l+l+EG+rnjz4Lc0pZGddawIC3L9MUabTNtqunym+emO8Z3K
	0uDhW6HZJP2EsPFxf7drRAxwKWY4C2cHfht8tTa9eAsEDl3X9J5w2cKg3L/pkULkbLOjUHhbGiieu
	XFP62MmaqdLJF2lJIQ0WZ2il9uYQeMwi1JqWYgzntQ4xwzPh+EExckz0atR/uy/gicWnn1+YtspEn
	hcdjIlQnkt8gBvTs7WKb7m+J/UsH2Rv7lgDLLcb/EUZwrAehaWY0qW7YavHYw47yxa34APNBH3ZSl
	w7irZpRw1C2eq7c+XvqhkuqGrD1W2U8zcvgg==;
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Date: Wed, 16 Dec 2026 15:57:57 +0000
Message-ID: <20261216155802.34194-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.1.196-rc1-00541-gb499061e6983 #1 SMP PREEMPT_DYNAMIC Wed Dec 16 15:24:44 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
