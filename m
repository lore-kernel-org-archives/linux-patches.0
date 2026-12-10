Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915026;
	b=4prpHmDCqIMlgggjMz4sM4nJzvripTggLdXsJBYS9A8Dkxj5GLENd3xOeRFzpZB16jv/
	 1fKGbFUu1N5FID2HDA17EydxdoqPxoYCTWqeZSiQcoZ1wasKU+It4DW8IWd+Tcb3NWkrK
	 pZjUOmtZN5kZW4xWN0POPqLziGn4cln/rH5ljnPqvgopSBju2OZegWXrhlTu+VN+BxVlo
	 WcwA4vwd09ElB/1kUg6zf8Cw+XdWOnlZX4bMOwPxW5sMfBm+4N+0KBVbSEMXViByZaYUY
	 0b0vxkJR5MlQnzlbaDN92rFRTi0ZQ4LPe8IEzmkuVkIFf/zvnO8+xK9SuR9SPCdmFLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QGMKf8tT/C+sZb8vplqUyNIRCXc7oR6rdJra7AB5B9Q=;
	b=M5AO/jHo1KcXqJHFNeAvjvr6RrM9qvCNoqJaARJp4szm8goOI7Td5jY2r5D3rvJbDZro
	 SZrIE9qIwq3PES5ltxlsaJzhtZo78WJEnWne824fxa9J/Jk1QvPcafuyOMSh7siNhzcAJ
	 92wHKpdeHCAnVDSmuo+05XLteJZ7lxLjobxVD3wrwHAd0rt5fPvBq0d5eIoAVO0SQNQht
	 TFy5tJ/ZwkC0sl0RUNUyvqqfwXm5t/emnjt113Dg5BdZxe8OnTdKjyt24pFEpMoLm1II8
	 /3QFJzoXOjHy4+cNsieqzyEKMgethCaBlh6cOaRgZDeZf2utWdXeDYi912ujrrERKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtxUXbmC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682CD606A31D;
	Thu, 10 Dec 2026 15:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtxUXbmC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535441F0092B;
	Thu, 10 Dec 2026 15:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915026;
	bh=QGMKf8tT/C+sZb8vplqUyNIRCXc7oR6rdJra7AB5B9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CtxUXbmCPmedSqnEuMm/yX0641JEFwVNxnIoWz3UNgeC/CGYDWgADRKrK8mQD8fJM
	 Ex5UaopR4ka38B+/6hDySx69IuZZxn3/OF8uLNl+Aq5Rkum2/lXLSfNXh9WtaAypsv
	 FagDHaqAko51ye+5oRff2m3kwPF+dxi1Sg+11pHgEQ8nF70ueugToD6uptizECj3o0
	 7fz/wy5vLAPokUSCDeHHjJBlsCiaSUOuwEsqf8I4su3Hs4/jnPC/8Yy7ajGZCdGZfm
	 rgMAnGDs2Up7Qr0f1FUrXBRhwphs2RaemTyhpuvK4og7770qtNuK6rGwKXE7PzAkFR
	 IrJP6hc964k/A==
From: SJ Park <sj@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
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
Date: Thu, 10 Dec 2026 07:03:37 -0800
Message-ID: <20261210150338.99002-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: 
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

On Thu, 10 Dec 2026 14:31:11 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
