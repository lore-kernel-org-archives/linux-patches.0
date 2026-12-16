Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437226;
	b=HDIew+fQppuqn7yIVrlI2gM31QzX0EUpuXmpQBBTJoR5qzOmqgrSlffgrmTyAZRtzrE9
	 cZ1TQO1pR+tJNWgcmgv08LHaeyybdDKNpKsOHj661WB1P9YeyaJ8j/xXVlHjT7CZ5mBjO
	 i3rT15vpokuhAPWw9Y6yWig2eIqo/SSFQwEc5ddPb1Kfsc588PQ45qy+L4BghbZ/1Q5ST
	 rXinA/KJ1FmnMihvu6kffdViU9TUTiXvf6az0sHUBPV1bLMbQI+EfnJ9rBwvpTVvI/vCM
	 6ApWWRLY3FDzO3gj2vUnaIn04Q/a3SijYWA69MbmMAfiyVhWnzBUHOnI3pcYk2nB2Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437226;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NJT4ruzxw8ZvMCTJ4hoIhi5YucIaz6bL1FP9fk+Gurs=;
	b=zXVYsLcd/NvnPN5wqK9/WvFy1TtFTF6pNcSVDiTepgLeqa36HVSs340sldNE0tTCogZB
	 zon+mO8q9aHJx0V18jziDCIING6lJeOIrHBdC82Aj/uKlAmBQ0B/OsqQ20v3xwXMe9Hd/
	 oO0YZqNe4SPHi3dkhHS9o3+lhQtmqHTF3RVP6hZbqGRooXtzdVZlXY1A3WrKYkTWkT4WF
	 VCwmulRsxIsTTHpWMxIDPn1rRwE3jIzNxtqnubTetgUr0RngrmdTMdk9zf9+a967KKBBu
	 HcKb3ycmXsuw67miuGGKsJTzZUMBwjd6dUT4o4N9U7jlrOVyHCv/6UtEIGUP54bGPtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b="n2T/ds3b";
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164A4606A696;
	Wed, 16 Dec 2026 16:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164A4606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=n2T/ds3b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=NJT4ruzxw8ZvMCTJ4hoIhi5YucIaz6bL1FP9fk+Gurs=; t=1797437226; x=1798301226; 
	b=n2T/ds3bxpZrT8hg5+MNColkbSW1+FkfGX65ZXlt+10ywk2NCU6EEyH2YETkqiZCWq7rUY1dAMm
	HVoqQeXcJZGCxiFhspfwQy18Tb0NynEmNX0/5PdYnfoxZiLJmu7/uQ5Yy05CQCdYLywgLMW+QALFi
	7n81CD/wLRVemJhqslO9P6sL/CH+yryY4xnagW4xqJqY40MLVNbGOHtnhZz/GUXz2aaWgZHPdfuTP
	HKnn+IXq2fanXxBHjBAtaAREZl+pB1XmGW3MW4xO8fAzTimJNdK4MYanmkxFQpJAGpugnhk4UARgC
	M+tDKZQcM5WoPVioqouxNxWdyPUe7eALjvtg==;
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Date: Wed, 16 Dec 2026 15:58:03 +0000
Message-ID: <20261216155805.34242-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.12.123-rc1-g8b07409ae2fc #1 SMP PREEMPT_DYNAMIC Wed Dec 16 15:27:50 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
