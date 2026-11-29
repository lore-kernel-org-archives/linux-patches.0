Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978819;
	b=VrkVn6l5Z/drrwCBXxFHv4ZNOr2M6fZBRbClfYqWhfrSVbHf2/hUspl1u1OTs5uvxXqI
	 QT9bjSnXGE4LaHUmX2Fn0DNAhsA698/gA162vSaOV5mVuTZkkQS/p+haCa2d8eFIXAFBk
	 AYEsQ1ON8NMP5EEohh76Ys+XQ/LBLa15S+T0EuqXVcO1R37/SCoUsIcS7fC3LKcb/lv4q
	 QVZGF8YnMgxG9O8NhlHMIPPdQgURws/KPCVBrvEDXtf383UUWVnJqjeJsu0MwMLCHrFSB
	 EXMwCdMqjBXmxR4905ywnlhnJCQujhfPIcy6iXh+UMf2dYW8iz6+vm9qUvufZBIDTwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JaG+UNdlla1X4nDoAgG4ealawe7IKT6/OBKYF0L0n58=;
	b=JcmtKxfI9ervY80fzphZtcZa/eGjJY20v7KjRWiUv9YO7RDDyev+8HLUf6UCgVRujo1F
	 PkN5pD13TKnFP5FPnXZ7OoBkIhh05qpVC9LLGadYEatLtQdvjT6frZqAzeCuIe07iYawG
	 EwgnKmPEXQPmBvJPxNawxmlgzIYD/hk667AJboelDp9k/CuM0mDezjlADFzRaUwk2T4kJ
	 j92hL/llvgQ/lWYVJKe8jD909jNHVAy1ZxcNOYqTqQXUr3eBCz+LAnrgdmUB8kOwbwHd5
	 71WXzMh2U79pufTU444SItWj0QeK/sFAImNLIpfPit9QvtIhAZb+Tg9SWwuPrcFGklA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YM+TsR1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CEA606A31C;
	Sun, 29 Nov 2026 19:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YM+TsR1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 194531F0089B;
	Sun, 29 Nov 2026 19:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978819;
	bh=JaG+UNdlla1X4nDoAgG4ealawe7IKT6/OBKYF0L0n58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YM+TsR1le3fN10BfnrvbJZ488BZxUSiIKKyHDJki30Z/96tOmfGOwv37tYExkIKv1
	 fXIOgsHsR+5Y5/3yuIqt6qKG7bXfbrsBTVGaqmGctPK+igp6BZukC/wEUELXn8hzdF
	 rjel79jwfILKdZt5SFCWc7rQhphc3sNVhmVR/ODny+05u8c+cVrVmupn6x3E9j5UP0
	 MUuJcYfYDrARB4tPmv31m+IL8m2uJQGolTEd2kE2IT14j7aVUulYD+JmDnPRJIB7qO
	 gI3UF5+JX3/hjba12CBADrpq6nt6WKdOGOphV7N4vS1HyocDXwdLnETfCZ8+cd459a
	 DcLgXgc0KzmBg==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	feng.tang@linux.alibaba.com,
	horms@kernel.org,
	pabeni@redhat.com,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Subject: Re: [PATCH 6.6 0266/3318] selftests: net: reuseport_bpf_numa: consider cpuless numa node
Date: Sun, 29 Nov 2026 13:59:39 -0500
Message-ID: <2026-11-28-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127220309.2088120-1-hamzamahfooz@linux.microsoft.com>
References: <20261127220309.2088120-1-hamzamahfooz@linux.microsoft.com>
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

> This patch appears to be causing the build to fail. Seems, like commit
> f2662ec26b26 ("selftests: kselftest: Create ksft_print_dbg_msg()") is
> missing from linux-6.6.y.

Thanks. The file only needs bool, which f2662ec26b26 gets through
kselftest.h, but taking that commit breaks the nolibc selftests on 6.12
and 6.6. I've added a one-line #include <stdbool.h> to
reuseport_bpf_numa.c on 6.12, 6.6 and 6.1 instead.

-- 
Thanks,
Sasha
