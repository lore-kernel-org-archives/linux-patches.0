Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413300;
	b=DYfY/Axv2IO7VdbFDCil5ORZK6tJW1BEGp5+Bmi57BfhE2K5KzcWUGcektQpxjfJB+d4
	 nJU02jVmyt7eQuPLseMzXhUZmCmET8baRYwMOWLgKprXIGfp1oLWPVPplEW3+fGeGhZj4
	 XEncGKN38WrFm3Tw1zy+gnK+lpqh3ShjKRwEwOsyBE5MYDUEe0gvM2IB8hztLlICVI0h2
	 t1zqU+6PHYPDmVXngAvUfxeR0roQDHcVKE282+Haq+C4FiGNra0U0x1PYwTeblITma7N6
	 VA6bqa+Eag+J2pdhVVpcmu+Lbb5TRmbmt4Q12/6cYJCryfQtWehgEWxZVwl+UTWknhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413300;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K50QK15wNAMhnhl0lyvRguY/iG1ZnEr6U0LCg9b53z8=;
	b=RoLFyKJbpB7AeRnB7bK/uBc6wqu61md066mfbh0SUnktjXYfzXAALplcDt6eHazRTQ8i
	 GNPKtg8Q/3ugt6QFPbR7S8hqdZTyNrOTJslW/u+PHhZ12JVLS6pD2+T9bN30iDP4oZh7s
	 VWQ3z6sJszzGsSEX4VsaMSTGj5F+vBLEccj1i6+P/riE4Snrw0A99FTAB/Uvn4hmNhxMG
	 yDqFAjQBARR+jlP65mxPguzk4kaCteNwezjpMgAY3m0JyFz0nBIHJi+bK6uytCGJ5wPpx
	 fWCPs9nMK1oqwyih2XkqHQjzBbbWyo32vJD23h8msuhD2tjphyuEXAwDtnLReY94Qog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=pNfN5+2K;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587B3606A683;
	Fri,  4 Dec 2026 19:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=pNfN5+2K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=K50QK15wNAMhnhl0lyvRguY/iG1ZnEr6U0LCg9b53z8=; t=1796413299; x=1797277299; 
	b=pNfN5+2KqxzPLAANLO1U/Dx+D4ubzy2OMMx6r31WByONPkz3MS1+VmibsLQOCLuzqA1mzq/5iEN
	fmjCsMjW7mM6RaZEOJIhCZJbjxB8Y/KLUvOl0OpVkzZjLvB+df5owkm75O+n37ij2RRs7wz1DZEGt
	dcA/mDQoIuEzN5qOsxjDJiLSkl44hJfpQZLrC96Gz3kMPEHzJFDCLKi569drJcWjbc318rq0E0S0C
	5pxmH9m7XXiwoPkGI30nfewkZcEQHp91JYJB73JWxt7JHyqaxSrgGT4L/WVIC9a4vCWoiS1GFgiCo
	bcv1gQ7piEzL1ft02ZgVxnAkp90C9P3ySCRg==;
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Date: Fri,  4 Dec 2026 19:32:42 +0000
Message-ID: <20261204193243.5949-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.12.121-rc1-g086b20d5918f #1 SMP PREEMPT_DYNAMIC Fri Dec  4 10:36:51 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
