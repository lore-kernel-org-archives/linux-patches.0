Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916837;
	b=WJfAY2fLwa60J/iMjDXNq7lXX9GERh8xw/eWtzHUe33zUsfc3l11B+ecUo2eCoIuHg8M
	 88c/SUNViEqevQfv7MweUSFW/a4x8yKHwEPKuxoJgk2Rz2HB5CkVnNfn+ICtjG5Xzla0Y
	 omMWhRTHtK7OXeMmRKrG9lTJ0Q/Z/72Q0O9BuPN+Iz+/pZPQUZ+iD4Cca12dxm21XBTjF
	 C1gc4MDjxjisIkKdvAJHFc7UXMr8G/O6IoHGg4VQtcMCVZPnWN2gsaaCXGqtn30dmzxj+
	 OCKBxX5IlhtYdeOCjswuQ0mYT3M4dBi0TwRRDaYfM2QoMjCvULC8cvv21q9j9lXQcTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916837;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CcpU91ChXGHndTfkfMOlyKtDuhOnQQFl7iIaJScRZzI=;
	b=V8NIu0HVcxF3kINIzwf41Wv6rUD983Is75od/mSUsALaA2/yeRDqA7XOLjHjyld0hOQD
	 M3Eih+oOqNCyXUp2tggTDWfLro4mWVhQ0ZkODvXYWubJdI1r8joeJ7KHYFBaBsGpcjgI2
	 eP5ttWq2jiIUprmQdeIH7MOEwoc29MFFNHRueMucui/NuwoNpze5kPFRKvLMmzVnlob4c
	 70qIXH6fTXci/v4E0wz64FWEImtZ+mtdniPtUXQXgKk6zATDZ9SFU0qFNiEje2LMRnubv
	 EsI7xlj+lVbHCKrGJWkJOYmU0lzVpHPVEiNu+oXWy3FgXwKs/sN0vHC5lUJ6swsN8Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=dQKTkuo3;
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9B5606A325;
	Thu, 10 Dec 2026 15:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9B5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=dQKTkuo3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=CcpU91ChXGHndTfkfMOlyKtDuhOnQQFl7iIaJScRZzI=; t=1796916835; x=1797780835; 
	b=dQKTkuo3svAhU8a9AN31pDmQtCITonzT9tORwot3J/gQqHsZxM7txbr6aq3URFyRLd5IPxCtbf5
	3VaW/4+nK5cY0QeI2ph6htXJXGdq2lO9iZyWkMrc1YpbmRnuFC69z2wJKhFzelTBynsgZhogzrQVM
	hLWKG+dg8DabBECzSXCVEx86W06GT4A51lqidqNZMegZ6vb+rs8XoQI0qDPh+1sNdS0eD3mGg+SDv
	2b2qNHXl/r7krRvww5419WzUjT+t5hxiscGyfBqZ36sWmuPgPaPtTHN8kdbBXggUzTs+kGnEDTVTL
	TZaRDTMMkDWwGD1WTWYCJxn/jZO7PGbJ9ndg==;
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
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
Date: Thu, 10 Dec 2026 15:24:53 +0000
Message-ID: <20261210152459.50060-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
mkdir -p /usr/src/linux-stable-rc/tools/objtool && make O=/usr/src/linux-stable-rc subdir=tools/objtool --no-print-directory -C objtool 
make[4]: 'install_headers' is up to date.
  CC      fs/nfs/nfs4proc.o
fs/nfs/nfs4proc.c: In function ‘nfs4_proc_unlck’:
fs/nfs/nfs4proc.c:7110:24: error: variable ‘cbnl’ has initializer but incomplete type
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^~~~~~~~~~~~~~~~~~~
fs/nfs/nfs4proc.c:7110:54: error: ‘struct cb_notify_lock_args’ has no member named ‘cbnl_valid’
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                      ^~~~~~~~~~
fs/nfs/nfs4proc.c:7110:67: warning: excess elements in struct initializer
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                                   ^~~~~
fs/nfs/nfs4proc.c:7110:67: note: (near initialization for ‘cbnl’)
fs/nfs/nfs4proc.c:7110:44: error: storage size of ‘cbnl’ isn’t known
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
fs/nfs/nfs4proc.c:7114:33: error: ‘struct nfs_client’ has no member named ‘cl_lock_waitq’; did you mean ‘cl_rpcwaitq’?
 7114 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                                 ^~~~~~~~~~~~~
      |                                 cl_rpcwaitq
fs/nfs/nfs4proc.c:7110:44: warning: unused variable ‘cbnl’ [-Wunused-variable]
 7110 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
make[4]: *** [scripts/Makefile.build:243: fs/nfs/nfs4proc.o] Error 1
make[3]: *** [scripts/Makefile.build:480: fs/nfs] Error 2
make[2]: *** [scripts/Makefile.build:480: fs] Error 2
make[1]: *** [/usr/src/linux-stable-rc/Makefile:1948: .] Error 2
make: *** [Makefile:234: __sub-make] Error 2

