Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877751;
	b=nL1x2E/AA4HubWbrNUdkjDLJWDWo6v7GbdOgTfkJSt9eFRPRA3TYfrV9Oz0T+pICU5/C
	 qIpFe01yKRV6y26KAMhxDSQ9L4cpAZlGx6c+iPCosikmgOytlOye9k0P78kzYgV/IzwsV
	 4uIVc9rqnGEgBIOdGLZrGQLKZd54BMoH2G2aKxy1KSMhD6NC9NDCYyiQQbgw73qaESDLC
	 zpNPpO2Kaj9MogmkRbXtb56JHJ8wbZVmBXSZL9OsFVUzcjdJgJY/FKCX+6j4EpVfH4gT8
	 /blCf/YvT6UxMRKrWyBDcJ4JbcIlI3Rc/XipfIHN/UZUWvB5PvLrEqf9NHNQnmXLXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877751;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1YiqXLQlwk8iAPpqb/hlOWXdRDhRIX4yhid7CNReTdY=;
	b=V8SnH6G303ve++ppiCnt7SSJxpf/sfZvS0WlcfdhDjTq5ePOvJZdvHgOMaRyEwD+JDdR
	 v4Xiwr8YpQgBSBEfNUSVg3slW2vKnqWW7YgsE6opu45iaY6M55Yw9UrX5lE1z55RiKrsb
	 KpleE7FaElCwWIdgr0FCtnTqJw1sV13rp0YJEOq/b794adR1JqE7Lhl5vOzSe6jfLd32A
	 TBWqoyLQYOlVsEcyeuV0TDZdRApgp9T2MP391jmzcxNtKcVF533GR6csbftGLEHJLNzl6
	 IJeaHBT5YnKZxO2J+ji0/gktYxAWOi3EMm6kLayH5XNFo68/aBWQjmfapwh0cAW7/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=irDS3QeS;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1F16071C87;
	Mon, 21 Dec 2026 18:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1F16071C87
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=irDS3QeS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=1YiqXLQlwk8iAPpqb/hlOWXdRDhRIX4yhid7CNReTdY=; t=1797877750; x=1798741750; 
	b=irDS3QeSj31Wsytc8iHgk+SqHJ9mlYfZhFlrIoVtzWUGSoNZn5rh4Ghqvoij2ULaf69meLEMMs3
	Cz1TTS2SY8U3meXLBqq15RYSQHdudJcrndSD9hoKhiPkO//reoTUpgl1lcnkj5NnlH7pupeaMOI69
	LRpTN1fCLifL5WAsVevNd5nmU4QFCXOjwRBIIF0vz+rjjmA7Orf96PlXle+OLBJA0jzAqxyHk/8Wk
	p0BdZMVM7OqxlPRlsCoKc/mEfv6P13igT/FXLTxrDeCatH2o1GS05pRSLiYK8cDAPk3QWluxJOLSY
	xSt6ynzT3D3UW6SbdPxqu4B1hpnP8f90eTiw==;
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
Date: Mon, 21 Dec 2026 18:20:05 +0000
Message-ID: <20261221182009.38382-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.18.71-rc1-g47c8b367caa3 #1 SMP PREEMPT_DYNAMIC Mon Dec 21 17:57:55 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
