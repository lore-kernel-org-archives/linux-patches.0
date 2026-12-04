Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413299;
	b=Fc0HnZn0eV26fyzEUNuNEMEgS3swRiKprhmF/NvEPxxoDN0TPMqssNRPtfOj4+uNstbf
	 brsJd8uvEATz92X7g1izwy7Yo/cgIGLr96DC4E6MjHy/SBwEYsDw/tEwj0Uqf4qziWW0H
	 9+JzeEMOB0iQ6R+Z2Y2tOkQwkJr514OFuxSGpGSfo7pHQ1z+U1DgVWI/8Y19GGEeBwqaZ
	 Mic9HgwSGv05AekDYnANiCyM62/PIQMWrZDpxhx1hurNmbO9S0OvdmdY33JuYq1dl0U26
	 0XYiLvdD08xMcS6NxnA6LYUSRGzGBiRVqXStvX7B+AZx5ryJpLr/tqqjzQIFkCWQOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413299;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IkMmmyln82A5AAyP/VABQsJCIjSz/bfTS2sTOMGpyos=;
	b=npoKoKSCLAVXUwDK3W87Rq8s2ykUZ1GCh4zIlx71CC9x8ONfI69NG1zttwWRGdKE/CWo
	 f+gDg2WF5ozpMbkYJev0yqCpOZg8PS8xppuQ64crk89Bqf3Cwyms4j98Vxd6P6ef+okJm
	 l+Q7eFsUAKYjrLoRgX4ZCYsf2LskXo0kvvX0ogkNcBAZGLu+INWImM6hBa9J8ynTpXs+M
	 gdahSa+CeIG6KnFeAyTGwmFuBJHa5eGjx7+4cnGuffrAW8FjdYX6TQRgO7W+57FR5GGzY
	 QOwoqp70nWqdzQFB0PBwOYOsf3xJlfyk++4/wekF4Y9M1Sraq281nCp1o7eC4nur70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=nNuPv6HG;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC00606A680;
	Fri,  4 Dec 2026 19:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC00606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=nNuPv6HG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=IkMmmyln82A5AAyP/VABQsJCIjSz/bfTS2sTOMGpyos=; t=1796413297; x=1797277297; 
	b=nNuPv6HGsYRChAcjhYrE1cjk/eQLltMJ8UA8twIVMgluLPG9YuMbZhDTg6v4XJLpyp2gBPUeJbY
	iYiLl5e3SGywew9E8mlmw9I9AOUJuKSCYhWVhoEj3mAHE1XZPuB0TAOeP1Iu8auMI/HfNiqrzB0bR
	3AhL6HcwW3ohkU2LfEjIKWELpQCRkSHHC/CA/SfRE4pB1W3UCPy5K3LEeYgzDHFm6tO6u/6+SuY42
	zQ/KoywcwKe5T0WCY0PRc0662712QnWvAVlEo9jW273e7VBTMqz4IGEIU7U8H5dF2lErNVrn2OIhb
	NjJlLPsKLu9SlwAQJZziiHd14tMmTif9woFw==;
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
Date: Fri,  4 Dec 2026 19:32:37 +0000
Message-ID: <20261204193241.5907-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.1.194-rc1-03871-ge9a2d946c91c #1 SMP PREEMPT_DYNAMIC Fri Dec  4 10:33:48 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
