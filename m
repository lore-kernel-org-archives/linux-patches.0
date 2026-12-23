Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029545;
	b=tGYSXXDjWpQwAG2sYmsDglvGPd9O4NM4f0FB0mGsokeeV+7eQpzaWZCwsarl6aG7I5WM
	 KsNEcn0fjbJb49EkKQYGUlxORa/VY4raM2kkdFpL1scW7LbVZFrMUzYl0McYEOPXMfCJM
	 +G7K6l6NsKYazJirhxrl7CZ6f/d+tQUdibfHQw73CZfd+Pxe/mT10KbcmCKQ3m42LNR1M
	 eTlDPiqKwx3hKdc9GRgKITQzC2Q9DQ3LhoxTIvtvH+fJRWmuSeMyw2ozXW1Q+td8p1BfN
	 Mh7c6zgNq832WYrqdI7tsQOc/KoKATYCoBq0m9lHPpCvAi1WlWeeJp0FuiTsFqYRnng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029545;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U1E+NDMQJTMJ2bDL6QZeB69NrHeFQd5GAopwUREQKbs=;
	b=2a/CgypQFp7xgYZYpVEG6J+uiytmzhD/BYJr0ePpLV4yrYC/gdTwUZ2lj4VcY1nszsRX
	 zw8erS7Z5B+jN6YKgDhvk66kDg14nXNWrGWayYkcnozqay06Q3y3LEZHhLFddeUWBoy6L
	 UcoFVNMg/AZFvgC9R/12GUKETRWbDBEHFcKAxMFZ//sKElY8Dms2mv3mPu+2oBz92HDE2
	 H0q/K6UQ4u6+3pBGaTOQ5sc7oIImoe7bra+kIjXs6LkfQmoVn+fS1l21soMgYvaP+ydcS
	 QlGMrwD4RGAkJvN+gL2cXP2hhPN89FIlG6oGtH/z5geHGhMX4WYEVP9rDZCq4oMQuMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXLsEbSK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C70606D8B7;
	Wed, 23 Dec 2026 12:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXLsEbSK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2CE61F01551;
	Wed, 23 Dec 2026 12:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029545;
	bh=U1E+NDMQJTMJ2bDL6QZeB69NrHeFQd5GAopwUREQKbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aXLsEbSKf4G1O8RuSkR8mz9YFhhG2ZUJlyV04/Ze5OWUSOobK9U9Xy4G50G1M/vaI
	 VQXSHaLO+PT7Ev46i5IdFkp1NZ9g3kmTaFHZ1JzSJAlGPa75pjPRCeOdoNEnoObDid
	 z3j9Vod8Hk2EiXqn4GEb28SqKKv+bMvitwX2GDlAze09TvPcFTOZR1NXoKwWYml+b+
	 UW3kxhzPcokbWfcs9QDar0mZih+KqmZrYYB3QXrELrjc5toCYHkcH2j7Hk+jHUbVr8
	 e2Tscrx/+Ojw5DriM4fNlnvwJNlbs6QKC/UIJEzU+TQ8uzJCGmWuOOmIwE5SNYUEGV
	 UF/kvTb5ldNLw==
From: Sasha Levin <sashal@kernel.org>
To: Alexey Charkov <alchark@flipper.net>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	sre@kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] power: supply: bq27xxx: add support for BQ28Z620
Date: Wed, 23 Dec 2026 07:39:03 -0500
Message-ID: <20261223123903.1590575-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAKTNdwFvm8yJ5aP3e5Vek5ZSNFS1JQLCmWmGZNVrrvFrNJ-FvQ@mail.gmail.com>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-1042-sashal@kernel.org> <CAKTNdwFvm8yJ5aP3e5Vek5ZSNFS1JQLCmWmGZNVrrvFrNJ-FvQ@mail.gmail.com>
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

On Mon, Dec 21, 2026 at 09:58:50PM +0400, Alexey Charkov wrote:
>This patch is purely new device support, and nothing in 7.3 should
>rely on this support being present, as far as I can tell. Doesn't
>deserve backporting IMO, even though it's trivial.

Dropped, thanks.

-- 
Thanks,
Sasha
