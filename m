Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992378;
	b=WDsnAV0U+UGNITkHfuJhrHHnr+hmqiE+KUVeCBIHSEwKzAaVNXf1+O00IJTwKj4FjH3F
	 zFRDGOMRhriAJsCjfkcIWjH+O85atnXc/h/PE48gp5GF2b9Q3qvkX6fisZhU2L325gj/u
	 FtwEJGxXEYgRQDGUB2jJt8+ztnKu1rub6N4MxMIWz1VHebuCnJ5sefsjlPHInLb8Sl7Bt
	 QXsl7b0XXFfWxGsQbIhMH+0uVo3AY+JUPHaDUnXLEFWm6Uhzjn73NQR9WD3FVaBmby727
	 Qd7zKHQ4h4VXhrKBgUI1pdXD78LcPcKXS8e+N+OIIQJuu9Is/sC0y8VEjC0wWv4tdfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992378;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tuImplsCDm9b8k9Nv24xdcX3lZ25AKwBU3sr2rm4fnk=;
	b=nrOGbmoiFuSKaK5mygmxpSp0HbwMeCw4PyOX6vgHQF0xbe4cEOWCvk9UigrqeS2ImUjE
	 rp4wUsBygZXpN233pEN1JkuNF3L00ggPbIPLTVuE6NVOU+pOxo/G3HOy/otNws+RrFOyW
	 wQSn4wOF8zM8h85Av2NBkjqMmda+447PDcEwQO+UgkW3mw8N6CrFG4VAIOGUh2aLhqjBu
	 ZayBgJgXBWnoNoidzXsLyd8lQuoXGmh45+S17MYtdO52+WpkM/Yp3e3t9BWfjaIUoDZ22
	 Jd2REPK3Kp+zFSZcWqVmURwOR+5Do5piVXERiEjCtE9GXsUZTQujwLmrEAnOuF1BJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=Y66UilhY;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB91606A31A;
	Fri, 11 Dec 2026 12:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=Y66UilhY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=tuImplsCDm9b8k9Nv24xdcX3lZ25AKwBU3sr2rm4fnk=; t=1796992376; x=1797856376; 
	b=Y66UilhYJigq1wOmkFFc2FkQb+eosgycS05Weq9qk8inDn48Aiy0tN/lNYgV9N1OJoqQh1U5p4L
	lDCM/O3UHznhMIbbUQPy0ys9LZM9yNdCxEGnS63hB5hNc9siokXoU0gG8qZPqKOGk9MJULpXVbf2u
	Yb5kuKPZHMZBhs2x+3PIHGc+AIY+FuXDvsS28u8OnmRGRNAwv2/CsWN8/evLoYNTBlx6jPr0Mgseb
	7bwIjNkmMsA27OFoJNZmS3P2L/+//XkFIQEMgmay6BLRHDZdDUWhQs3w2L9RRNnz10VE/dRyJplGd
	logiDeWbTUbIGWVBZinRHQrhzuUIATPA1kCQ==;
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
Date: Fri, 11 Dec 2026 12:24:05 +0000
Message-ID: <20261211122408.19311-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
References: <20261211105209.181041834@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.12.122-rc2-g54369daac12b #1 SMP PREEMPT_DYNAMIC Fri Dec 11 12:10:11 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
