Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992378;
	b=quAOd8PvQfQ8gl21vSrxhtICH2TXEH3J05U+HTNqdIHDsceuPh6EJNJER4GnsztYvvNg
	 ZlAzEb03PUakZsby3pHXZFvXxjfWR5y913/yomyms0lK867P60otfzF8NBNd4gYaAv1XN
	 XIej5JMVgmxq2hTgYDlNwZeJFFiMyeEjylFZVSc9eIMalnIEw/1CLpd6ImY64uRGTQwH0
	 IP7K7DzWHgyYryMwavX7lJqAqndGZvEdeA7BZU0O1OqEyMBeTyJ+LvYUUl1WUUM6EioYx
	 hCVAwfd1jh7YXzmDA+c1txrXl+DWTm704q0RxNfRBINi7CCQHbckUiT4IuOp64U6zPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992378;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TH0GP7nIZTFrS3ONpiP3W/DlS9PF6o1wRHhntYn8QSg=;
	b=k/kDAwSOJkUsqoxRbFaZO7PH9n6CaQb9Tdqb+ZoLY4gWiawFxRaYQZwDr73haXgHTmRv
	 huK9SFPLppit9Qss6e/CckjIJ7eAnsij5XyVBpWBxl6JRsjSwUvYYCRiPzfoILUF3I1LB
	 8xDQNtT0F23ywoUx0oHpOdxfOW4JiwYuHiXcsQh8GAhvM/qmVmhhPNbaCjtEz7wsYiTyL
	 vnEVp1JRj/ffAuLVJrZR230w1GaUTIOx8EjAE7uFkarQRopEYQCV9ApbZMNcwg0JvTYLP
	 q2u4ZOW+Yi6DXsLZfGiy5okDCDXZ77HPKof4sAgrK4aZBGv20+DrCs0XDftI3EqSPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=PIFMlr0r;
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4BD606A31D;
	Fri, 11 Dec 2026 12:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=PIFMlr0r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TH0GP7nIZTFrS3ONpiP3W/DlS9PF6o1wRHhntYn8QSg=; t=1796992376; x=1797856376; 
	b=PIFMlr0rpS9ZSUy7cj92M+vsbOju+JZAbsz2oAsYB0qCZ+S4yAw2eY25BPratskkXyL6aa0TexY
	EM4sCrj4p6LS4uv3bWEOm4Gn89zG2isPfGf5aMsa+OcqQx4UzrHotcV9mUyfExbs5ePA5ARK8DUzu
	5eszn2lYtwh0Y+qiNS1rCNKrMXZi55HknfLEol7bs5AHRdMFSINYF8IQbHSm6j9+s7V2HCuuV/Uji
	0q3uh0g88AtwT29V9EjDddQdfks+w5n34bEPNoInGF4Cqp9uZODjZzYxmP1l3nv/+hObCvxsXu/RE
	+uiDCYj3h4ndI3tkGNepDKqIz58db2fboJng==;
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
Date: Fri, 11 Dec 2026 12:23:39 +0000
Message-ID: <20261211122403.19254-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
References: <20261211105151.464985274@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.1.195-rc2-04309-gfc2ce8f8fa13 #1 SMP PREEMPT_DYNAMIC Fri Dec 11 12:00:14 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
