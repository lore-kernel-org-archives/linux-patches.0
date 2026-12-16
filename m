Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437224;
	b=xf+a+kjzPbFaHggsWsrF7i/ywoenwKecfjlnJsEX872YdkVB/TSv+42GHf2k2jamyKYO
	 3TlzSdU4qjVM/BQcTEgk1PoRMLCZquHuiyL9fwEAtSgeae8s26KOElyeceDed6YNPwyVR
	 GUkNrp9YbBIOdGlckuDaYV8E1N85J3gY57piPdUEXogXPsDJFC2HXv2dK+vp15NTSJpHE
	 yZFZySWhGhaD/ngyu/gKgT8navsYInr/Wo7D5bFfY4alr+a6gTNS9/Pno4caZSUSvzSEK
	 TDHMYBpk4fwX9ZFVg6G67WU2EN7UVcJwm8Xiv9uzCW40/YsH37PCqncIuCb+dkYoo/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437224;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I8Js2th3syKBM1R2UtR4CCrCGSheA7cpP5ULm6Gr5Cg=;
	b=PwtBbFQDi/BdsoZNKwR1soXLa29kwCpqgYd/lq+sLBoX7Konhv6c899hlV5qKfbBPsy8
	 3jpY75bMPVAPYXdWZbyJXNayJDESSOeNkeyZPh4JwCMkAQ5+2QdelalxDARTnxhHSB4zA
	 FyKGfciM6ErxYDHRepso/PD/gCNmIOSJwo5atWpGS+VlM0wVFgNL9+BNIYOqGq9mvBJ0c
	 y1mTRdj3CPWUTbSHqxU6Pneu7cMOZOl2XkkYiLLXMlLIeCzWk264zUx4p0kLBJ+5eBCid
	 1q/fxnmV8Y1+GnmdxDYmnfRlkeHmAE4I5dBOEypzYeqTConTjMbvECxpErTVAgXhUMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b="YhSD/1/v";
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DF7606A334;
	Wed, 16 Dec 2026 16:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DF7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=YhSD/1/v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=I8Js2th3syKBM1R2UtR4CCrCGSheA7cpP5ULm6Gr5Cg=; t=1797437222; x=1798301222; 
	b=YhSD/1/vjROipjpIv2xNp2B9KSLOhaCYB2vjDJyDuesMULXMSuFm0VSO5LqknTOEvtmLlJHqHj2
	7pSyOn/iYbIOSqiORgg1lMLmpXPsMry0mq/ytIchCk+fXeasQtsx/7+li+3FkgBTKcSWzKXWyQp8n
	synYho66NFqfY8Ueq3YFLfaOLmcuU2E21PmdcpqOXLlAFAJa8yFgriLS9EBg5VV3dWgCZS7/razPk
	uifL3uoVDXeTsgLly/jtoAKtarYdH4zG2rQuFYs9fz0yoVtxGx7SGIOx0wnf02vmqkWvmHylZOK79
	RQfvIit2PpFWegyCJn1k7ynx2azgE2heC7tw==;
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Date: Wed, 16 Dec 2026 15:58:12 +0000
Message-ID: <20261216155814.34368-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

CPU/kernel: Linux auntie 7.3.10-rc1-g8542642e70b9 #1 SMP PREEMPT_DYNAMIC Wed Dec 16 15:37:37 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
