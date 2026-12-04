Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413301;
	b=NxRNDoSP9Ib+TVkf33u2+LYW5Cd3vm86EAG7a+Tzp7CFO7SC0UHExGGhLDFWvAALOLym
	 K0AyaNHSD1/SFlUZ9jxq8BBsDtSNqrozohAhICgm8RteqGd3Y4bqTJcWJTrwtKy//hMEJ
	 l7gUZceX7mEZKdQm27+FAW+6ky69lkYfHFRVVdhPx0a3ULe27lLiUX3heXJHz8i283Zd1
	 vl2oMcB2vsUSRuDEbAVeh6e13teGqzMEAdxowl2XqriQ71AC/25KIkEBi4wibT+MubWOa
	 KtVZsArNHCC3BDjNdTe3F0CPYpqxrQ86dQo9G74qSccmVgAW06fePpo5jvaLawdW2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413301;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uxE4PNI6IpP7kX1AoyyLeqEkTrNVjaZz+pxTGM3O72E=;
	b=JutHz2jop8tf+cEVqdSnlR4JTDHSS6PCKXDI6yOmzbeg3z6Ea/cHIg269OJkWJVIsjUG
	 +XjepEqUPpmswyQrHpdgMuhYxMwwHkOpDhImtoeGOc4Kbob6hfTCiumOO6uO6x6UajQId
	 xLs2QuM1cpAj6j/BYMVl1uAyHQf9eN3T/1QAkjwT+7YHr19m8XpOXQWk5hB8FmM8chzBe
	 Uu3gfagtCZTsB9QQFb+xe4/q85WZRcCUHi4iBEmSAglsPbNzlKvw/UqKSFQm/t9m001LG
	 3qtkp8v/sDR9g8UoxAoYeWZ1YimHFlxbVHqKtCQzSg/rMEbB/UAQcq8oyV7Xkpt3MDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=XmehCtsa;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A805606A69A;
	Fri,  4 Dec 2026 19:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A805606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=XmehCtsa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=uxE4PNI6IpP7kX1AoyyLeqEkTrNVjaZz+pxTGM3O72E=; t=1796413300; x=1797277300; 
	b=XmehCtsa97P+cycX66W6A45Ms8geGRYjB90bNGzaYFlCMlX1vxTi+D7RkUM6muyxPANwnGsGfBW
	63mkEQw2wCquaG0r0ARUCY3J+ldSYbZzvDRHYNDzeej7TjpHBdSMZUc7sbugaYddZnnWCLj8c7LLc
	U5xOh9b9AwKaXjoIkQim6t2W9aI4sG8NUsWVQpRPUM50vgzYSc/qJ23dhISGKTr5YcwgdWHVnTdZj
	cNulwhw7sxLDNQ7dvvga2HkmEyIX2yvcXUecQpODnlVTFg2yOLu9dtRkCXDeRoRq8yRUiTcvzxd0E
	M1xIxGcZ9fWCksPMn0MFXGvCh/cDDEyA0QFA==;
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
Date: Fri,  4 Dec 2026 19:32:45 +0000
Message-ID: <20261204193246.5990-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.18.67-rc1-g9f3b1c30cd02 #1 SMP PREEMPT_DYNAMIC Fri Dec  4 10:40:02 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
