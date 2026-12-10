Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.211.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916308;
	b=HeqhbDG37x2wY8UEJv3o6o7Qt1gRQ8aX5gVLiaBXIWtqNKnFXJEKuJbylDye5j+bhFVw
	 gISHIMTdCQxedHfbOJlN4F+KvQbwYlusHDb6BtzUQ44NLyeQFf5190tbp/PpX7+JkJxGc
	 pzu7dXB7DHBf8KAEmGqJDiaY06ewG5ujxyacStB8SCh5h7xRYou6nYZciCMjd2qkvFTJg
	 F45otK2b/kiO7vXdEfWgEGI+vyZa0LGWsbxn4AlbmHHoZEzfN0DKAACWfWuvVjzVaDEbe
	 sAhPZVIgtg+FZ6Oxu4fvqbrShwtp3kxUKl8ycn9GWknXoUJjPSbneAu6DB2v3pHlJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916308;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dIsEgJb1O99DSeHwlPh3DKt6/q7xfnTT3ZP5mrW6yk0=;
	b=LFYwQ85WtW29GbG+53iWGUMlQ+krn/JLmHt7YuktHUpgsE1d8dDgE6MRLA9DA7eWGFLl
	 yeYUbTvJqcIdyTNnp2CBroeFJcC9M5/0CZQvinrjzra5hADnoh4xKXPNpl6FtmOvZ1/eh
	 LSc2pcwt5KOVeohtgkaiOmeDDwvlJlKp9o5WYuqR4ByNYbYkDtu1Ry046ZbN1dYp5MEyv
	 sSXRLaqFbpruhb1l6V3O5A3HGB3wYzGJF0tlZ2tgWo6304m9gf1wIr6Nb7LMc5m4v8o1A
	 UslXqj2Isrkj64UAvYc1DHNbo/4IIBhtGCjGSSfPLpqK06QOZvtAKwiJmCC8aqZqJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=GEILOrZ9;
	arc=none smtp.remote-ip=185.128.211.58
Received: from bregans-1.gladserv.net (bregans-1.gladserv.net [185.128.211.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EFE606A325;
	Thu, 10 Dec 2026 15:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89EFE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=GEILOrZ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dIsEgJb1O99DSeHwlPh3DKt6/q7xfnTT3ZP5mrW6yk0=; t=1796916308; x=1797780308; 
	b=GEILOrZ9APEZ1kGiV9vjps6Fyj/ZldFuqd5Z12mB1fwXpu/cExKHoT8KhgIdn09gBYrN+LHClhE
	KD/rK1HxCiuKLAucefALcuEWdakGUNfcuaqH3FYoVR2kmpb6EI6NgByEGI4RNriHUKjdlB3uyMVi+
	G7eQoTPekSFmorAwHfY2Zq056sn406Oiu8dRUUQ2QQJ/YNC+YuFAAXICCT8YxfwYK6t8X5Oe85slU
	y3xknURz8Pzn22qtmDME3BvHZTILLyNzzfjLnnioTqwaLDTI31J99rqCp3Hgwvm0aI3g3ckUrP2z7
	KCDQfLrekCDiYnBtlsIjZ85QAl79sJwCzG3Q==;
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
Date: Thu, 10 Dec 2026 15:25:00 +0000
Message-ID: <20261210152502.50094-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

CPU/kernel: Linux auntie 7.3.9-rc1-g3bb2a594139b #1 SMP PREEMPT_DYNAMIC Thu Dec 10 15:20:59 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
