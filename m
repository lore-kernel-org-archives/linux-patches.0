Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437224;
	b=C+SXp3jTqfiqLDpD705A2ozf9EytUaFaegm4LGRw3ArCMA4+ixPXNXr1z+rIRT3EamrU
	 sbPGDVH/xooPr8t8NBg6SjHUDy4oxHSkDYu8JirruPqPNju0g4zI5VP5DCwbtEYtvEkax
	 zQ+QqtmsRLUh4ALM3NuAD1P5+SsXM9LDTrTGj+KKo/WtCvph/p3VtUm5p+0pIwwKlaJmH
	 9fVDSGUxll7u+ZJsx4S2cdZrKGKNYJtPmMQFiNwv5gdrhvM+DgXWEJDhkQfkOHwcKH4c4
	 os0YyBg5yRfCAv4KYq/edUGyMIHmVx5CsP/HOp6CIxPr6crTmq64cNI8mL94FBCCgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437224;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qzzzPIf5rVOOhOAnsPY6UVoYkn2DxHSV7lG2Vtn/AN4=;
	b=RbvyMmxV+J/mQZ0/r2vc1teVPX8wfMujI8crv0MLwnGIA1uXrRzzJ/Ed98R3DwbLoMKG
	 9gMdO+Z9BIdjfleC0xYS5/b2B0/b874RzZcbztxo7zSxGcx9C0Ts9/2yzCx/XyhMQQ1RV
	 BN1fgaZXH+luOom8CZpGIiKaLH/fGFRIzhEf/j9AiRYkAOStVkQaUR3hHetyyZmwAxTu/
	 54T9cQ7Shn+NXZyFVtVg3megJpomR6DFG/bzOUTuABXEAb8+vbNoaykAG3F27S7fDulO4
	 xrbNGDA49qdxuNFwPQbkKFFJKk5G4MvMGo+O3K2GvwrO1GPCqbTZuGxP3AFK+R3ck2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=Vc2OSfaa;
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD02606A68B;
	Wed, 16 Dec 2026 16:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD02606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=Vc2OSfaa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=qzzzPIf5rVOOhOAnsPY6UVoYkn2DxHSV7lG2Vtn/AN4=; t=1797437223; x=1798301223; 
	b=Vc2OSfaajnEmpXWsHehL2LD0rboGWFK81OUt1MoFJ35zmM0CMRc2I1m6kGn2dQz5vQFbtKA6XNN
	GFs9E1cqn3feZkUGrdUbZ/xtVkeolz1Ce6KhVxHIYkkdqTb8z2UzQjEW2STb1rYCWXRSdkPwmTFK8
	7xB0Thmb2aKArGCA96PAyxBMt3GiZ9hoIJtI1tBarkC7onMURlhuqUuiWq6kyA4+8ZyfceXCugzi5
	NWCwGx0OMjyeGujINIh59N/S8F00yKKaan0qgy/4C7xhNlQJcl8Fr1920KxQRaj0RPbKSd8OcaXVp
	uELptdNBblGDbrxKtmp3gKv73BT7qpW8cqcQ==;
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Date: Wed, 16 Dec 2026 15:58:09 +0000
Message-ID: <20261216155811.34326-1-bacs@librecast.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

CPU/kernel: Linux auntie 6.6.166-rc1-g1f6a4a8ff926 #1 SMP PREEMPT_DYNAMIC Wed Dec 16 15:34:02 -00 2026 x86_64 AMD Ryzen 9 9950X 16-Core Processor AuthenticAMD GNU/Linux

Tested-by: Brett A C Sheffield <bacs@librecast.net>
