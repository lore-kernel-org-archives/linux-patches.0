Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400129;
	b=KubQxNIOPd218gS6CES+pD9gfCwx7dtf6I4ozB/3bze45YtfpQ+O8EgG6bgj5IfSm9te
	 TzdCi0EoLcev1tBtXbYGYySV5hKDVdtBOS2rkgf/s19wKVAxZJfUP8uOQTc70kG/FgQsr
	 uObB89AEUfrWwJ718eN6ILO+Vh34ouxRx25zmoLUC2XLB96fgCnn4uhkNxLVpLZljMx4o
	 piY64xMxbGQj0dI9VyGmVhi6+QGuhm5DLazEQ9GtTQrFDu6VQ6cWW39+xiL4tcX8OUr2l
	 y1tCvQqN8+LghbPvqwedztv+sbSwJitiFQ910j0Ke/plmauuFKQdo2eu95fuEMpl78g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rxH2L9QuUav5uveYTVzAx2L7qPE6PTgG0jeUR5AanJ0=;
	b=CxewP2Yn83SySJtYq7g71XOvimtEQ12pPss6S6Abe73DNl8PGlzayCadXit9wcb2h+5G
	 pz6jcuhCwXuTKXDzMXrtjm2icpkrTtOkvPHGZyWg5vfDZ2Rm4NvXnd8qM5KOJdXldblAH
	 PfmcFGujKrLKWAsSX5urU98J2hzHFSmaoYDJf+V8UVVyc3d55oEAS+wmOII1aiTATpmQT
	 t7Lm/9mXZTvRfNjyHsWCP5SqLtGyxYH6EHbiEK94dGo8JQ8I/Tb26hkOLJOwlLOaVboOS
	 jBqWou3hLd+yMqBCdldcHePIKnB+DSephaiHaM35u49RNNzmWkklnHyIYZnLDX0n/kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaQEObje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA47606A687;
	Fri,  4 Dec 2026 16:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaQEObje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF21F1F000CE;
	Fri,  4 Dec 2026 16:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400128;
	bh=rxH2L9QuUav5uveYTVzAx2L7qPE6PTgG0jeUR5AanJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YaQEObjeo9n8gRC2MqfqlZi3cQke5tM9tP6lilsXGg4Fd6FkEnlpil2F8jFLtFtYU
	 rcUkj4qbK/Oxddyh7tiYZ6OpUJ0/4QYVEgGOoFRlM1gnhZcjqRzUBPHOUBM2M7k/E2
	 fXX2s/IbxP4hUhRDlCyx4gk+valZ2t/rnPE0EAXZNqhmCIsXWN65S4lDsvX8wsbQp8
	 F5gnuU9axZlgN+j1Z1euy1LqQC1tGUVhSQQcayMNi5Y2HpOh6+G09VKWolNty/WR6J
	 C7xX83Z00zrUUkbVMAKd66JUI2e06ZFnUgJIino+V0u6+nDX4mr0H+0RWJ5LsgFQwz
	 Skn50SA7qPybQ==
From: Miguel Ojeda <ojeda@kernel.org>
To: gregkh@linuxfoundation.org
Cc: achill@achill.org,
	akpm@linux-foundation.org,
	broonie@kernel.org,
	conor@kernel.org,
	f.fainelli@gmail.com,
	hargar@microsoft.com,
	jonathanh@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	lkft-triage@lists.linaro.org,
	patches@kernelci.org,
	patches@lists.linux.dev,
	pavel@nabladev.com,
	rwarsow@gmx.de,
	shuah@kernel.org,
	sr@sladewatkins.com,
	stable@vger.kernel.org,
	sudipm.mukherjee@gmail.com,
	torvalds@linux-foundation.org,
	Miguel Ojeda <ojeda@kernel.org>
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Date: Fri,  4 Dec 2026 17:01:54 +0100
Message-ID: <20261204160154.106422-1-ojeda@kernel.org>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

On Fri, 04 Dec 2026 18:50:27 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
