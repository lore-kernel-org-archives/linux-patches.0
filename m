Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914951;
	b=K59P7tmVj8QLBAyPoZvhy9d5iTTiK6GHB3ezZMLVmWwo22wyDO6K6/DeAqA70xS63kWt
	 QGbB6lT4b9RLcY5o8yhoMy6jDgFxR5cjbLZY00zN3saghckqCASBllNHv+HDIJrGFwmPd
	 WNfQLIpc0fm6NYC1cYvQoaSSs9xg9wlNU64XVWz1j0BwdP50urcQqbpiV5Q/mG+TxKM7E
	 s6kWpzqlB8y83LVzyDQ0sX8OIqepnx4y9pWDIthHIqaJoORjAcLSissM7v9t+Cx5RhupF
	 mFII3wFJjT0pYY3IjjQhroujzF2JigeHeZaLgTUxVemHZZ8ejzYbZZpSRUp3cwDFLpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914951;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yqG+0pnlzS+vN3WEPoqzRkai4n3J567fXIMl5nRd5Is=;
	b=eL5OKa39awjAtuBqNvtJQkCOzxCC9zHZH1RkC9049Yf5/2e7l+436PogO3cBpq6OSyzr
	 Hwn3Mqmx8/6wE3picywL9GYmjifH0lRArWuge0GrbT+rIPdjYoE/tv7qnxqwn4tZIPrdV
	 Gzfqz6J0D+Mqis+Xe/W8YN7Gu79Gjx/jag5Jp9Eti4RCXl4hxII8CQcQOno9ciZBeNIYh
	 s56E0cCxaD1HaES7Db1EGAEpfidvf3z2e9k5X8k2aI+oo3sAxnSRfio3OsIP0ZUCw0ckZ
	 EsUBQEW0bWXzOGC6U4kYBB1YkuzWmqwN5F7gdj/OKtMkYmu0cfKHDO0ofo+UJnluCmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=bgvGGzkP;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E35606A329;
	Thu, 10 Dec 2026 15:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E35606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=bgvGGzkP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=yqG+0pnlzS+vN3WEPoqzRkai4n3J567fXIMl5nRd5Is=; t=1796914950; x=1797778950; 
	b=bgvGGzkP6F9UjEAUgM9BDZBXfQwS+Nzwm7KozpEyvuSCPQjUdwEY0FYfaPc1FXxzPhnSAG5u7g/
	By4re5Fm734MS9oHHMF72+lLGAeCel/YUCaqRpN3gIQ6QL0G3BpL0q0IR0gV82jqHnIDCxvXc+/Zv
	Cf9yKTeRxk20QY6+R1WO5+609tFHzLbEhcXXxjgsPA7Rtq0CpexBz0ePBYNloQQd069XuGYU8bmds
	Api5zU4Sk2yqVB4+rwj2e2BuzFr0HsbG41gVhm3PmDYj0HxljkKs0rFEKQnwbkn4hqEdgdngLeXMy
	3uQCZnjK83WCt4QPiPaPKAxCoQ0ZY37uqZyQ==;
Date: Thu, 10 Dec 2026 16:02:19 +0100
From: Brett A C Sheffield <bacs@librecast.net>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
Message-ID: <axq--3OK4tVnUPDd@karahi.librecast.net>
References: <20261210134019.829754986@linuxfoundation.org>
 <axqzBHb25p6Tev8v@karahi.librecast.net>
 <2026121002-automatic-undocked-c98c@gregkh>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2026121002-automatic-undocked-c98c@gregkh>

On 2026-12-10 15:30, Greg Kroah-Hartman wrote:
> On Thu, Dec 10, 2026 at 03:11:16PM +0100, Brett A C Sheffield wrote:
> > On 2026-12-10 14:33, Greg Kroah-Hartman wrote:
> > > This is the start of the stable review cycle for the 6.1.195 release.
> > > There are 443 patches in this series, all will be posted as a response
> > > to this one.  If anyone has any issues with these being applied, please
> > > let me know.
> > > 
> > > Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
> > > Anything received after that time might be too late.
> > > 
> > > The whole patch series can be found in one patch at:
> > > 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
> > > or in the git tree and branch at:
> > > 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> > > and the diffstat can be found below.
> > 
> >   CALL    scripts/checksyscalls.sh
> >   DESCEND objtool
> >   CC      init/version.o
> >   CC      init/do_mounts_rd.o
> > init/do_mounts_rd.c: In function ‘rd_load_image’:
> > init/do_mounts_rd.c:277:9: error: implicit declaration of function ‘init_flush_fput’ [-Wimplicit-function-declaration]
> >   277 |         init_flush_fput();
> >       |         ^~~~~~~~~~~~~~~
> > make[2]: *** [scripts/Makefile.build:250: init/do_mounts_rd.o] Error 1
> > make[1]: *** [scripts/Makefile.build:503: init] Error 2
> > make: *** [Makefile:2040: .] Error 2
> > 
> > git bisect start
> > # status: waiting for both 'good' and 'bad' commits
> > # bad: [d4daf846945b7d1ca7ed85939d5a0ecc163723f7] Linux 6.1.195-rc1
> > git bisect bad d4daf846945b7d1ca7ed85939d5a0ecc163723f7
> > # status: waiting for 'good' commit(s), 'bad' commit known
> > # good: [4560fa720c48d7341a248bbd0d722db71ba6b421] Linux 6.1.194
> > git bisect good 4560fa720c48d7341a248bbd0d722db71ba6b421
> > # good: [c9d91c9568ba5e7ea12ef9f0cf79a9a86f74b9c9] Bluetooth: validate retained LE Create CIS command length
> > git bisect good c9d91c9568ba5e7ea12ef9f0cf79a9a86f74b9c9
> > # bad: [08fa167bb8f642524f384895c5d03add4cf677eb] Bluetooth: L2CAP: Hold incoming data until encryption key size is known
> > git bisect bad 08fa167bb8f642524f384895c5d03add4cf677eb
> > # bad: [36dd0276b06501c56a36a18cdadd62c9955ac8a3] wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
> > git bisect bad 36dd0276b06501c56a36a18cdadd62c9955ac8a3
> > # bad: [50410f46dc28f298e56799824431a3e17bdde867] gpiolib: fix fast-path cancellation in gpiod_get_array()
> > git bisect bad 50410f46dc28f298e56799824431a3e17bdde867
> > # good: [cb950f67a18c7a8e59b1de0cb208bfb09aed3d5d] ASoC: rockchip_spdif: select REGMAP_MMIO
> > git bisect good cb950f67a18c7a8e59b1de0cb208bfb09aed3d5d
> > # bad: [beddc986431fec8af0e9e5f12f06e6e563c4e5a4] fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()
> > git bisect bad beddc986431fec8af0e9e5f12f06e6e563c4e5a4
> > # good: [be88fa7e23df0f2d8f26aec9dd31a26cf3321e4d] bonding: fix missing down path on speed/duplex failure after FAIL->UP
> > git bisect good be88fa7e23df0f2d8f26aec9dd31a26cf3321e4d
> > # bad: [467159a5151455b82ad7deeb2cafdb33a405fc8f] initrd: flush deferred fput() before mounting root
> > git bisect bad 467159a5151455b82ad7deeb2cafdb33a405fc8f
> > # good: [71fbf1484bf0addc066bc58478099deeaf7628c2] tcp: initialize send sequence numbers before deferring TFO
> > git bisect good 71fbf1484bf0addc066bc58478099deeaf7628c2
> > # first 'bad' commit: [467159a5151455b82ad7deeb2cafdb33a405fc8f] initrd: flush deferred fput() before mounting root
> > 
> 
> Ugh, why doesn't that show up in my builds?
> 
> Anyway, now dropped.  Need me to push out a -rc2?

I suppose lets see what others find.

Hmmm. Dropping that commit manually, I get new and exciting errors:

  CALL    scripts/checksyscalls.sh
  DESCEND objtool
  CC      fs/nfs/nfs4proc.o
fs/nfs/nfs4proc.c: In function ‘nfs4_proc_unlck’:
fs/nfs/nfs4proc.c:7115:24: error: variable ‘cbnl’ has initializer but incomplete type
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^~~~~~~~~~~~~~~~~~~
fs/nfs/nfs4proc.c:7115:54: error: ‘struct cb_notify_lock_args’ has no member named ‘cbnl_valid’
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                      ^~~~~~~~~~
fs/nfs/nfs4proc.c:7115:67: warning: excess elements in struct initializer
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                                                   ^~~~~
fs/nfs/nfs4proc.c:7115:67: note: (near initialization for ‘cbnl’)
fs/nfs/nfs4proc.c:7115:44: error: storage size of ‘cbnl’ isn’t known
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
fs/nfs/nfs4proc.c:7119:33: error: ‘struct nfs_client’ has no member named ‘cl_lock_waitq’; did you mean ‘cl_rpcwaitq’?
 7119 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                                 ^~~~~~~~~~~~~
      |                                 cl_rpcwaitq
fs/nfs/nfs4proc.c:7115:44: warning: unused variable ‘cbnl’ [-Wunused-variable]
 7115 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^~~~
make[3]: *** [scripts/Makefile.build:250: fs/nfs/nfs4proc.o] Error 1
make[2]: *** [scripts/Makefile.build:503: fs/nfs] Error 2
make[1]: *** [scripts/Makefile.build:503: fs] Error 2
make: *** [Makefile:2040: .] Error 2

Bisecting kernels is how we keep warm in these parts :-) ...

with 467159a5151455b82ad7deeb2cafdb33a405fc8f dropped:

git bisect start
# status: waiting for both 'good' and 'bad' commits
# bad: [7bad9cc80482fd89a85803ed6495fe36220d0b18] Linux 6.1.195-rc1
git bisect bad 7bad9cc80482fd89a85803ed6495fe36220d0b18
# status: waiting for 'good' commit(s), 'bad' commit known
# good: [71fbf1484bf0addc066bc58478099deeaf7628c2] tcp: initialize send sequence numbers before deferring TFO
git bisect good 71fbf1484bf0addc066bc58478099deeaf7628c2
# bad: [17ef000a1a08f2515176cfdd51528ffc4d498b8c] smb: client: don't write back through O_DIRECT handles
git bisect bad 17ef000a1a08f2515176cfdd51528ffc4d498b8c
# bad: [aad6b8e4e8f19647a9c464fec7ed8bb694e96689] scsi: ch: Remove the minor from ch_index_idr after device_destroy()
git bisect bad aad6b8e4e8f19647a9c464fec7ed8bb694e96689
# good: [ce258b208a0906a39616c6cb7228af206eb77626] net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure
git bisect good ce258b208a0906a39616c6cb7228af206eb77626
# good: [79456c8195f6fd01526f432b3aa086e1de4b9f94] smb: client: don't block dying tasks waiting for writeback on fsync
git bisect good 79456c8195f6fd01526f432b3aa086e1de4b9f94
# good: [ca273d2298b1cd492174f092faa8f168b682365a] mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()
git bisect good ca273d2298b1cd492174f092faa8f168b682365a
# bad: [97b30bbdbd669e71b5f349eda07151485f002e4b] NFSv4: wake blocking lock waiters when a delegated lock is released
git bisect bad 97b30bbdbd669e71b5f349eda07151485f002e4b
# good: [abdec0b4f671a3b7ac7f60c9219e19f485aab469] NFS: avoid spurious warning of lost lock that is being unlocked.
git bisect good abdec0b4f671a3b7ac7f60c9219e19f485aab469
# first 'bad' commit: [97b30bbdbd669e71b5f349eda07151485f002e4b] NFSv4: wake blocking lock waiters when a delegated lock is released

With that dropped too, the build is fine, and tests pass:

# Librecast Test Results

044/044 [ OK ] liblcrq
010/010 [ OK ] libmld
120/120 [ OK ] liblibrecast

CPU/kernel: Linux auntie 6.1.195-rc1-04314-gf19ed14af27d #1 SMP PREEMPT_DYNAMIC Thu Dec 10 14:59:46 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>



-- 
Brett Sheffield (he/him)
