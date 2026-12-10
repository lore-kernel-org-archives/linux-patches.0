Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934714;
	b=jUYZqn2EPzVx2xa/AWzCmbN0zDSVn3hkslNpJ3F+2XMM3CfsOGwKOqNEPtWosACcd7t4
	 wzKl8MCSA1Byfe2UIWg4Sq7FKOwbD9ctGNiqQLmNF4/l+NBf5BuYarFr2E7SRRg8PhVQk
	 BkUuqKMF0+B3OXTdha9HyER2/2DnTmJ+NjC5RBGX04sIsShhiu+TLERXzEQqFZKYvH+G5
	 B7DKZhsJ1jckPHDNPHK1PzmCFAm7yw9Vf016THnU+wUvBmwoQsD3mR91TKbqc+Y5Dh5LO
	 xxAmzUOv/8qp/5JX3vmCX+jgJ7uruCem4NyIPaoubGusq4ItM/INbs4vidRMrztd8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934714;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gAQGIk24dogXtl5ByQSCkUAxPA+E+0V+8Cbq7X5CLPU=;
	b=Uo42ZgZgJ5Stfe8G4FT907/WvLiHEHeGgWhnGbvChPrU1H3Q4cYetd+c1FKikI/5GHIj
	 CtXM5cwIxp9kl4h5WEAxQ9SdWVA8m4OeerW5+M1DicuVZjNgmFFIOpbywAwvlyVoYUoja
	 0x0fGnNakdGhHp7YuNZl646W9OxlP9fv4O2P/15bXXecr8GIKAt0TyEOzlfGUUzKqs0sJ
	 R28sEbZWOtEXQpaTCRHpvqXwD2tjJsDsPwvcjheMNM1CK5ET2MgSeNpiGJNqg04OkRxOs
	 1sBK+J5qEByAgmyIvCWYZTkKMGsGcLKq16wwNIp2F739uvfCpdl9AMw9ImsDQuW4WZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6LxWuAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB8E606A31A;
	Thu, 10 Dec 2026 20:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6LxWuAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA341F0092B;
	Thu, 10 Dec 2026 20:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934713;
	bh=gAQGIk24dogXtl5ByQSCkUAxPA+E+0V+8Cbq7X5CLPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J6LxWuAY/a42QZxnhVA3Kzea86H7nGI6zn30+N8kxeOVkBnaMZ5T66DbdYVImw9dT
	 IbJoq+qxazwCltX4H8+7z9Q6K7ArLZViUBdik9lkydsyf4wT9eT6+4VE0r9fpCoPfL
	 sBJ5QY1R82CYXUiL+p7d1ZGGQ9VDTgCoxQRx1h82ZNvd2bOq/6mIAD1TyDhrV6gK3m
	 ogjSESBU2RnEqZv7oTAykRH+O7tEH5ZO6HhlrrQkqwPhl/7DKemXdQXkEcN1lOZNJO
	 MD9COS9bHNMj1nEmvNjBgOoLu5FJv5NDcn+Yc/fEcb5iM1uS8y8x0Yc7cL+3seBAon
	 XwlhtyQh+e7dw==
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
	torvalds@linux-foundation.org
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
Date: Thu, 10 Dec 2026 21:31:39 +0100
Message-ID: <20261210203139.47917-1-ojeda@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 14:32:28 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:27 +0000.
> Anything received after that time might be too late.

x86_64 fails to build in all my configs with the `fs/nfs/nfs4proc.c`
error others reported (they have `CONFIG_NFS_V4=y` without
`CONFIG_NFS_V4_1`).

Thanks!

Cheers,
Miguel
