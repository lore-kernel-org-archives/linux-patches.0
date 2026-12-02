Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219353;
	b=fN2Tu9sRNVOkd6F5O5tqbPovym065HlikskC9kwk7haDb2eHyv9KqFxef/j9MCq1v6HR
	 Zo+gbKtDGhzf2s33zx7ACK6UcOrpLwQ5MnraaVqFQ+ygfVlAXHQ50CMCONFUuKURrcEmU
	 1AgLRyALu1bgs/y1cmLHfBsh4wNG3PZOYZhWZ29bN10sZDoAPBNEJcCXMnpCBlGVSDSeF
	 m3/kUkMvR2WshZAnauufjWLzJCDtZCxQYEbPO01DfKhzAhXXotjC41BsuZ4ylAZKuZ14F
	 tv5qYVm9FltOCEYVdaNn1iUmkeFIx24KWJEfM8iouRPsw8iusXLYV/iVqv9joSEna2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l2mEg28G+XODNcEEtDX/xPCxMAhTotA7Ztb2ORhjvEA=;
	b=fK/g4Li3+JYi5hAnj5gjtMgrytr1WiU3FYjBbCUm8dHJnZLPEbSXiGQ9g8fGvI1vTF3c
	 CDLwA18jkZbawFv8jl80Q1DsEoE9N1LjReQOX4n0oswFdEzS6CtwclnSSK4gyAbLll+sX
	 PxX6nE9Jyh1qUVZe5EsKrgKKpJApK719YuRTvGyTaq5yN6WE4QE4liK14S2+eLw2xY8To
	 E1VwoC6i2tAJJipXLaF96rI2kbNDv9vB6Lf1IiY7jO+wVEslPLM/BN540AJvyGLMshbdL
	 /pctmfXGpbctP0VmCbAiG6E/lRUpk/5fAeEQj7axR97mSVdeuAygDvHtt57+RXTT8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQEWFU4J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2440606A333;
	Wed,  2 Dec 2026 13:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQEWFU4J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB0A1F0089B;
	Wed,  2 Dec 2026 13:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219353;
	bh=l2mEg28G+XODNcEEtDX/xPCxMAhTotA7Ztb2ORhjvEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jQEWFU4JVneLAajbx2L5l/ZzVDpmH0fafjMMhekbXoYZgFG6koigPpUmLgUvM2fnW
	 7X+9AdkYGG0JXxbLmEpugE0UH2aofZMxuuCY/wuR+t/2jM7eAjnllYCKag9Z9YrrxI
	 E7ezXaVyBCaqHh6Sbnz0/5udF87sBC9MtdvRQlFyWA7JvrVC0P+pXxxT2aOWUJu9tT
	 iwURw2UoFWphIsGw+DcRg4QXtxFyNwLCOcATNJP0gNGYDrEQK2h/6AFVIdp/g1G5Er
	 oHpWjHgjC5L+hP+VHwJcfsl/4OYCt6+kC5atcIx/NYDP83J5XKCoPg3cIHX0OXO3+d
	 MAdSVEYN4b0lw==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Jason Zhang <jdz@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 205/816] ipv6: Flush exception route while replacing nexthop.
Date: Wed,  2 Dec 2026 08:48:29 -0500
Message-ID: <2026-12-01-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2def57fb-2b81-4208-be31-efafe2e78734@oracle.com>
References: <2def57fb-2b81-4208-be31-efafe2e78734@oracle.com>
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

> I think the needed prerequisites are 0346ec2f080b ("ipv6: Prevent
> rt6_insert_exception() for dying fib6_info.") and then c66d93e68728
> ("ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.") before this change.

Requeued for 7.3, 6.18, 6.12, 6.6 and 6.1 together with both
prerequisites (the first one only on 6.12 and older, the newer trees
already have it), thanks.

-- 
Thanks,
Sasha
