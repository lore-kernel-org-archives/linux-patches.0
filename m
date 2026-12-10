Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914932;
	b=c3JNFDmkBfAbNPg46OccaKrl+J4UaNnJXGZhLAVUzJoQsXCFxGWu9jZDcKjKthqsfg0N
	 NI51TACCdbMOzlT36PHv6PdONxKW1tWpN06q3AUxRi+W0sYAttyi8zZl4Q0GzXOdDkeA9
	 jGF0AYo0whl3LBpIeIBvvOIqzwJx/obFI/krWCdGRdtwj5eV0WpymM5rJOKjLaGQkvqxA
	 Ar4VDoqXNnnVeimlcO8e8JP2Q8dZooj/E/bSUEWZVmfWk2zBZbKUodyHoPydpw1FCdhG3
	 IfM9mOxPLyzsByojn+T8HH6SHQVSpTsV/vSqj9dTLpdY04qMYYm7yrlwuVeIO45Gjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LtfG1Ppj+Tfy6bQLGZfOhzEThGEJMRat/o3pgC15spo=;
	b=wwXkrbQDY8kGfBh3cEzwF9KgA/rAyXXY7LWGeYqANxp9SNmazLYg2KvWjuAQEMt/D1/4
	 g2LfV2N3HMlwgIM6TCwDnVCrK+EWLiQhTAn0HnhVw3GXLgXxFi841Q9+/94T46xeRMU32
	 uJPK2HSXhCV30Fevk8S9zDLK0FQN4Of43TUjXjasVUlCuEuHh76B9N187nNWG8VcnQkiO
	 gjitpzP2qTAy+ZZt2F3ErZBqJYYAp6hdkADpUUVeY9mHCvoOf0Wh35Rn4kMLKR6y1h84d
	 Xm8HM3DrKNwD/1F4RMqgw9oozadVjWdEZbHJWr1UYISr9EUEqKz31t01ewZjI0eyq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2mTZLa7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD626606A32E;
	Thu, 10 Dec 2026 15:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2mTZLa7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7B9C1F00936;
	Thu, 10 Dec 2026 15:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914932;
	bh=LtfG1Ppj+Tfy6bQLGZfOhzEThGEJMRat/o3pgC15spo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b2mTZLa7gBwX9wC9xy1injeZ2B4omZMzplu2t7jOS2z6KPEBLC/7z+jDZg6QlwMrk
	 bPBT8UJAoAUu3O3NpeYzD5O1MoFE3eYu5ZOAONxn4U9CxaYhsUww1nKP+5bOXUKh2u
	 PbKF3g6O4H6nSWwXacSCvIR3cEQcZPrF76GFJDicgXPLjgO1Bubh67G7KSxphgSuCD
	 9gNl6WU9kTJoby+9a4j/ghXZFbjNLu9R4MXIj2FiOiOaPU9APffZTWQvqlFnUKl7wI
	 tKcSXjBx1KGclwtciZJ/DteFc7Og3CrO8eliTz9FemUvKHfmPcEypKtllWf9lMyCmD
	 w63j05Utvm3wg==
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
Date: Thu, 10 Dec 2026 07:02:03 -0800
Message-ID: <20261210150204.98838-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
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

On Thu, 10 Dec 2026 14:32:27 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
