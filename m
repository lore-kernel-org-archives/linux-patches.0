Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916295;
	b=THHwcVRtlwuvgaINJWQHL0Sn/Lsfv1p9v9DOvcfl9b3YQloTbtpfOwuhUtdGCe3IbhEf
	 SWEU8CrfBEJIxC4IiL4bN3bztki3JgR+ND8BB7A7mKraSoG1grVnFCcWsXuup36fSv/Qs
	 IkzAa8WFuteaeIHaVGBWPMdzOYKPh2O9WtkfxqjaOlvn2OXMzhZRp591AIcJmQpplLdmc
	 RL1veeHHuCsef2Y5od7WBNeEmSpQTSd6PxkBJ2Vl0Q3x0SVPf+sl7EEut1xLqD+DnO8fR
	 FJE5u7d1MLmQjCJ/o73w4M2PQS8ZiaxLBppNg7ngJZvy61nF8JyWHXhHGdn5W/nUmlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916295;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G5bm0IHi1sx0grb/IobfXrRB2VFHsry88+oV45qY6Ew=;
	b=EqBrUa/XxV3GBw21I+nY6IJ+RjMbADY+FpHV+6js14OHunFrub/UILX15jhuYkrmMJbk
	 pUujJuxjWwd7mqbuW14dlNGacGJ4DziXCgOQvsW8dwrbV75pxXdqj1+kQkXeIEfOPxy6G
	 ZxcaVaPED+5T52hI0/zg12TL7/+AHchIjNB7uW3eWgXAdS/zEV8hAE8iJ+2HnGJ4CE+BH
	 CmaHQBJ0xexfMMspdq+vUCFPdMUfsSF4vWH02hsnu95s2nOURKGMtUEcXg9Bhw+AhCo+y
	 cIkU3YHPWsesDI7FzUCDSsMqZrp7sUBY+mojUrYfyQStugaE+4JQwqL8SzHPYMkHh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=AljZtPvi;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96150606A32E;
	Thu, 10 Dec 2026 15:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96150606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=AljZtPvi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=G5bm0IHi1sx0grb/IobfXrRB2VFHsry88+oV45qY6Ew=; t=1796916293; x=1797780293; 
	b=AljZtPvi0Xx3EtG5lugWirKchPAltq+LzA+bOPNdJl7/aSNo5vER8TVDoHfTiTYVJpX8zRFsHeK
	C8mgyz7bN6qsjaL2cAxqMBQR5+f3Cr1UBqYXh/+B8KGnlI60cakuGGYk4zzi8qyG4BrNnhUBk70YG
	QL0XSf2orb5541+X6T8HC7KRNpM1rcOFq0wD0E1KVN5+hu01BDcs70tJiog66ZYQVKdHus6UCsR/D
	KahqqqzxHBlXpZLR8YacxBFqNiWi2QaNoPiBQWYFptZgdUABfBek+uwhYhhZvFegxcc3g5CKqRV1n
	sxFv3Ec4mVbrDDkOmz8HEUkcaRTfr56y8Ibg==;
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
	sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
Date: Thu, 10 Dec 2026 15:24:02 +0000
Message-ID: <20261210152414.49964-2-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=8bit
Content-Transfer-Encoding: 8bit

Build failure:

  CALL    scripts/checksyscalls.sh
  DESCEND objtool
  INSTALL libsubcmd_headers
  CC      fs/nfs/nfs4proc.o
fs/nfs/nfs4proc.c: In function ‘nfs4_proc_unlck’:
fs/nfs/nfs4proc.c:7283:24: error: variable ‘cbnl’ has initializer but incomplete type
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^~~~~~~~~~~~~~~~~~~
fs/nfs/nfs4proc.c:7283:54: error: ‘struct cb_notify_lock_args’ has no member named ‘cbnl_valid’
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                      ^~~~~~~~~~
fs/nfs/nfs4proc.c:7283:67: warning: excess elements in struct initializer
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                                   ^~~~~
fs/nfs/nfs4proc.c:7283:67: note: (near initialization for ‘cbnl’)
fs/nfs/nfs4proc.c:7283:44: error: storage size of ‘cbnl’ isn’t known
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
fs/nfs/nfs4proc.c:7287:33: error: ‘struct nfs_client’ has no member named ‘cl_lock_waitq’; did you mean ‘cl_rpcwaitq’?
 7287 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                                 ^~~~~~~~~~~~~
      |                                 cl_rpcwaitq
fs/nfs/nfs4proc.c:7283:44: warning: unused variable ‘cbnl’ [-Wunused-variable]
 7283 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
make[4]: *** [scripts/Makefile.build:229: fs/nfs/nfs4proc.o] Error 1
make[3]: *** [scripts/Makefile.build:466: fs/nfs] Error 2
make[2]: *** [scripts/Makefile.build:466: fs] Error 2
make[1]: *** [/usr/src/linux-stable-rc/Makefile:1983: .] Error 2
make: *** [Makefile:224: __sub-make] Error 2


