Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733153;
	b=wGKtA9GdHAZf3FcA8N5JBFzTHdW0JdUepmgtO6y/lap1K3garSNFDfJD0V3WEWtx7YZQ
	 XOOB5ZYN8XJJ5kDztxK4EMmGB+tgboH52kKB0AyActEjYer1hiDCDPXxyjSbVJQQVr7aT
	 3ieWfzqPiGf0xrjmTZTq5+aHXZgN60zq/717/rugJBfmzj1DtxKHCHNj5+wE7faSOuPj2
	 Ymzr7MD+C3MhiYJsP/gdmCDigCR2dZYr4HT2AHVPyL9iqy/ckJnJRkp/wW8pnEnIIALC3
	 yqG48zoi6PAx0okmL4sl4BiMc14xvFhhAykGW2SHG9OKRAsTdBcIHTF/5oESuPhZS6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6cQkIB5CNF3izwxad5QHOvuSh/rtCuZ03I6wHzB0P5M=;
	b=fkADFf6mIUrE+dZf3I2RYf0jL9i/EeBSpXZ6rfBmfEvFCKNmu74ZHeQSqXzp04iuJ1K3
	 s/5IRLDA7fojiBHVQwNkuVhMr0VrcK7K08nt7jximre6At8FcsPvA3kU3zxc6fNz+26OG
	 BK9KE0hiYUDf+HfY9Pkgx2ClvF7JEnG7wya1GVC6QoYpB0K5dKNkdhOZ4Eq3kXIfz1HTG
	 7kj6cGmK6jCVrG70E6aJ0ieRKq9dMT/OGlmnGolXOs0g1hr1g55IWDZxJY2Au+QTofb9o
	 S/GnJ3Ey7IUNKjaNwD3lOMOUPj2PV8LKaWDg1ssWTD3yAT3w0pYuT5Y5bWlVoNaCF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QD/+7uYt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8088606A332;
	Sun, 20 Dec 2026 02:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QD/+7uYt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36D51F000D9;
	Sun, 20 Dec 2026 02:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733153;
	bh=6cQkIB5CNF3izwxad5QHOvuSh/rtCuZ03I6wHzB0P5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QD/+7uYt0omQxkERJniuUx3cRT1+EAvAQ24intRbKLrFhHe5G8EkcKHB3c1cwjTmI
	 AJ9ESp0L3kPZZNcGmcOBmVrutxskik7WDzj8PxMZpevdWImMVaHH36ARtrGwmxmjcJ
	 oYK+djTb8nN7RuaVEat1F/81ZQ2HW9wk3YjJ0kF67sduu/MxUeOBrlaG6N8+xz7HB5
	 s+7zfiId/kKxye+CiWmn6r6WhUVFy51ZP1rzcXQlxv+XUfE16T/MjWrYyXYGkTuKca
	 kWdfSAVvEC71gS59SZzriqQu1gW6GuTjvvMR0ieOjMiVr8Z8bwCuXWw6NCJlR0MFjZ
	 1knc1CXpvRwwA==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 599/747] tun: clear the socket file pointer on release to fix a struct file UAF
Date: Sat, 19 Dec 2026 21:18:40 -0500
Message-ID: <2026-12-19-1-daily-reply-0027@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <819a1cda-e7bb-4c40-be7a-91858e0922f8@oracle.com>
References: <819a1cda-e7bb-4c40-be7a-91858e0922f8@oracle.com>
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

On 12/17/26 19:57, Harshit Mogalapalli wrote:
> The new clear does not take the write side of the destination reader's
> lock. A concurrent NFQUEUE UID/GID read can pass the non-NULL check,
> then reload NULL for the dereference.
[...]
> We need not drop it but we need to do something about this stable only
> introduced problem.

Right, for 6.18, 6.12, 6.6 and 6.1. The plain one-liners already went
out in 6.18.69, 6.12.123, 6.6.166 and 6.1.196, so I queued a stable-only
follow-up for those four trees that clears the file pointer under
write_lock_bh(&sk->sk_callback_lock), in both tun_chr_close() and
tap_release(), as 14eed1b19c66 ("tun: clear the socket file pointer on
release to fix a struct file UAF") asks for trees before v7.1. That
also covers your tap report on 596/747. 7.3 is fine as it is.

-- 
Thanks,
Sasha
