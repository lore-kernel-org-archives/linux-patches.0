Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413302;
	b=yaNfwu4ddmwFBZjmOs1LgFL3MEJyj99l6/0l6Fo2hcizNWvOWQ+H8livjCpJ8UdDDKw/
	 7yWDt1Rxz1kD5lGbPWbpo3rx6w6b7SJiw2t4vX9vpLIwxkkwl1BSN8MtvZDExgmOPKjaS
	 SYutqHxTByzzxhBdQagxTixnoJlzJzv95dwbn95gBfQU67YAeFMPNqdZYoXi0hYhI1oL8
	 C7YXW0KO3yQRwzhw+fQNecT3FY4DgNN8sfbc2141IZQJstHFriX9JXCpedsaoT5Yg0LQp
	 33fFmWFdNxg3NCcewYcym3LrUFk5MHsdStWSjT1dZ2QlxvBonT/34khVvMMiiSXEXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413302;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JTuV8TIbzMLdWmYyw9vyw1WroZObDs2FWe8qJSVebTc=;
	b=oNqyQ+tZ8A+AGbDSJwa6p3Xk+WYwR1gehEAsILJ4yYwfN0IqWoOjrwlXbP++JZl6stHT
	 VwVd9zroED8I2j/s3E60rvwVJ+sbl3+udPjd+XJjLhW5WHQg5St2c4yXzFQnwsx3MdLyn
	 ouHGQz6jrExYuf0LDFcGRFmaVZdXGaoZ/nUpbOfF553FRZ5eVT3mgU+ThMhVNNPbx7grn
	 1QR9QJeCGmqlebIVkSKUP4oea83LwBm6taxUHnai0VRa2p/Exp1BNTIwKizbTsvWjmziS
	 116mdLPWxRTMcwdCy9bVrSyrQ/d4MLaLQbynyyj6mBbq+zzjyUqcYKXh4PC1d9Vsssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=bAKkaXqx;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD1E606A681;
	Fri,  4 Dec 2026 19:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD1E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=bAKkaXqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=JTuV8TIbzMLdWmYyw9vyw1WroZObDs2FWe8qJSVebTc=; t=1796413297; x=1797277297; 
	b=bAKkaXqxU30Kk0KzzqMwmtDF05DHhwYoekoq8oJRHaUkUPLyi9qTSQbaVU2/BHJX0Zi3jWDxrqA
	AModWzAiWc4TmNJHjoQQUDz4qNlMfqJSLVO2LAEbZ2XM0xo97k32vimguFu0u68OQbgveXPEZjzYu
	CsN5/GwbWxBCSI7HKgVSR7+qnJmO8NSk5wUm/8jT7iI7BwQhEWk1P4qrXT8XwvZjsfRa5j0QfFomj
	vWtdXXJopFZ6BYOGrpoHLZXDBw3ay7U7qN1gzbFxjrxYS4FDKr2JvVcWajYi0kBvSYuX+C+FZJzmD
	LVfTVPo8m5UXKYQrmiTO5Yp3BpcmFEMCbM+Q==;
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Date: Fri,  4 Dec 2026 19:32:48 +0000
Message-ID: <20261204193249.6031-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.6.164-rc1-gb0c1855e4ea9 #1 SMP PREEMPT_DYNAMIC Fri Dec  4 10:42:58 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
