Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916297;
	b=ngpFj9g1HsXQnuSbh9kGxu1FfH2Qwsdo5W+xk41tz5agvTgXsuucHvnwrsIcKJslkPai
	 SgnbiTkPj/ZigfIiuOD0pyTWjjEzNJsPisBrjnH28+8EPHSKSVM/jYPEZBbJ9WUerktKg
	 LVfkCp+/DAnE33RV4wQ8Y0PKHtcOJxrGsNcXpKiD4PVHfCI1RoipAL/nQqjp90kCbbzqY
	 iMQWSXvXzW6DCkWSry/jTVojeDMYXMIM412Wboy5/HP4vGgdgV+zD/wzYZklSPy97jbag
	 5rDJWqE9bfoktNzGg5xWPOgTSqBqEyr2kdftdbeRXD8V54xoyyzsUd2Izo6WCHhaKsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916297;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TnPAWA0DCN6vUtSsMPqYBZl63Ri5yseJxjBno0NG9Ro=;
	b=3zPZRPr/b8zfFB3gphSX+5F5iCTCbpRcS4leh5l0PFANFuRCNAShmuxSIfApjrlyzmQO
	 H7NwU5NcVZTyeiT3cKRN06HcOR1Z8skeT47Tmv654opiw85ktSIQ4E8KRBLoug4HSwJQj
	 RE+cHR7VhdFRZCvAHYnoCFT9E8jLxmAg2hXYJWL3mrqtjL/sVTq3yxTMzHIPl+4yxsL1H
	 50zTi64FX6/uAivkTnnty7Kf/soz8vbioZZBn0LDmxO+VDG+4eyT6nl44nVhdu1St2quZ
	 3jyr8/ZimiDrltoj7B0PvmDc/XUwmcHvYaHg1pqkDwkajkpR8MKIlPoKX85iTnCUDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b="lpoEV/IC";
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E242606A325;
	Thu, 10 Dec 2026 15:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E242606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=lpoEV/IC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TnPAWA0DCN6vUtSsMPqYBZl63Ri5yseJxjBno0NG9Ro=; t=1796916297; x=1797780297; 
	b=lpoEV/ICL+WCfu76Wv4mZL4H2Vce7qg/9sLXVDocWj9yLV+++jK0wm92uCmZZ98xi55dQDG8n0/
	+uBWRxyr1RXIWATikB6X6F2BPoG5qmrn34EjXX9IMwrqBR3K1f0ruEZmZA53+qk0un24XbbCehnut
	NG1ZBhwRtuP3hJcXbUR/ukYEkJyK05ICol8AMpNnAHiJ9el7PDUBB6Tg6UpByINr3ApLWxRsCV2ca
	J378deZoEwOM1q6WBnEfyS5Q4sLfS329RFyN+IXe4v7Cv6mJ2qurgaOuZhTFWIAk8bGaD2/369iFR
	4JPS0qh062c4w2nXYKTkpN9iVJJKMohMEZZQ==;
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
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
Date: Thu, 10 Dec 2026 15:24:41 +0000
Message-ID: <20261210152451.50026-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
fs/nfs/nfs4proc.c:7333:24: error: variable ‘cbnl’ has initializer but incomplete type
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^~~~~~~~~~~~~~~~~~~
fs/nfs/nfs4proc.c:7333:54: error: ‘struct cb_notify_lock_args’ has no member named ‘cbnl_valid’
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                      ^~~~~~~~~~
fs/nfs/nfs4proc.c:7333:67: error: excess elements in struct initializer [-Werror]
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                                   ^~~~~
fs/nfs/nfs4proc.c:7333:67: note: (near initialization for ‘cbnl’)
fs/nfs/nfs4proc.c:7333:44: error: storage size of ‘cbnl’ isn’t known
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
fs/nfs/nfs4proc.c:7337:33: error: ‘struct nfs_client’ has no member named ‘cl_lock_waitq’; did you mean ‘cl_rpcwaitq’?
 7337 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                                 ^~~~~~~~~~~~~
      |                                 cl_rpcwaitq
fs/nfs/nfs4proc.c:7333:44: error: unused variable ‘cbnl’ [-Werror=unused-variable]
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
cc1: all warnings being treated as errors
make[4]: *** [scripts/Makefile.build:287: fs/nfs/nfs4proc.o] Error 1
make[3]: *** [scripts/Makefile.build:544: fs/nfs] Error 2
make[2]: *** [scripts/Makefile.build:544: fs] Error 2
make[1]: *** [/usr/src/linux-stable-rc/Makefile:2051: .] Error 2
make: *** [Makefile:248: __sub-make] Error 2

