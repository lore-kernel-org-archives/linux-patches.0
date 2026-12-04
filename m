Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413308;
	b=hUssVccsx6eEGeQaloHUamp5Yi1Ds9mtg7RxgKwv9nw3GAiKz4iF2WSLyaoQ6qdFmSzF
	 MiR3OAwSbBxYAB79i5fG5/WlrVr8TLmyqRkv5K369FDIOYj8ofByFOoVoRLwkgG2VH/2k
	 6iXluMlomHArlUlVPrnabtjCrOUSOoUt7t+nMUGF+TFw9MxjnmCZa1zxPU3JeGbU7UOrC
	 1N2gzZX0PIvJFod8/bLzBkBY7bcq5ODUo/gGN1tOaQGkj6oglYJa65GLeCHfUzssFR4tU
	 7UdHtlx+0fvQk4jUcwHbVtS9OzylkKAvX0PAugX0+rDBqD0NbW8ti8CCfH/H/o+qBkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413308;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lgnmEtnTvfm6XfoMqr/cWYfZXcwTDAYcY7B7caQeIPw=;
	b=EsFN/tXJ/9GQ9SpCopebe1y/Y7UPUdawkI5SCsle5eAGyLnjNC5UAmX8vgIMyHFPL9NM
	 sqPjbquIMoqC4fkgpKlHSv3gHHUn8mYIuou85OZPMhOmhucrsErj5Sthv0EtCF0kzw8Yk
	 yMpDKu/syN4Q/rqwxcXBfMRsLSxH8pr5tZwxUdX0YkqqY5lPQA0DF/PuEsR68XT7TBmeM
	 /n9jrwwArX74N6rK9V3FZMwLD/lQGPZxgPaXyhYjfCkZ5CJ3YTfz36qta0vKjWKnmo96w
	 eevWdKfc43TqgMSgrS5iIKUymuN4cf+Dmkzmp4sYxO14kAAbM9xLKQJg+zEu3qYW+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=R+71Nb5K;
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2F2606A68A;
	Fri,  4 Dec 2026 19:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2F2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=R+71Nb5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=lgnmEtnTvfm6XfoMqr/cWYfZXcwTDAYcY7B7caQeIPw=; t=1796413306; x=1797277306; 
	b=R+71Nb5KsQ+KwIZcB/TlNqQerG2ruLv1yhrONjrQwOlmtl/vFMxNYHl09r0P1v6YQkfs1Qq6MFP
	zC6fRm5ZRnuKo3MFm18f3vJA72ZEBUhr61TarqbjUWwayckg8vN81RZtBcKWHb2qRjxcpo6QmCZBh
	PoQNTh/+WB8FC7RlK15h3iHZtbnKnQUjRt1zt3HXiNigoAfV6H/m3yd6qV/uCDhhMoGP3JEdEZrZ3
	J1WDMwTjo4n/49VvRc9L8TcKTPetFvrYNz6t3UdB9l+rypvbn6Hfd4RRKBDow3/A0shGbgUpfNbtX
	FkHGahmx/41OoMDxcnjIyZv/18AF25f58S6w==;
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Date: Fri,  4 Dec 2026 19:32:51 +0000
Message-ID: <20261204193253.6072-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
120/120 [ OK ] liblibrecast

CPU/kernel: Linux auntie 7.3.8-rc1-gc85c34bac7e3 #1 SMP PREEMPT_DYNAMIC Fri Dec  4 11:06:54 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
