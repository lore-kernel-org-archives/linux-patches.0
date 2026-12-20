Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733127;
	b=P2CeDWAmQLPf8ZkSmDtaxQqR5Hv4PuOjRPMdi+1ndSUvRrvJ7J69wncT/ABITTD8TM9B
	 HBRO41Y02NQtMPheScb93MMDhajxCNJjZyYXVAZ0gqTiTYu/myHTItLj6m5PnxoppnG0H
	 zVngqc4mtbhVrjH4On80jseijhC0B1zhPDI6wRo1XaUqk9akm2z0V5+/q+ERB8MM0h8Zj
	 uxP134HRBFl6EIscI3pN2eyD1CbKqcoLAixH47NYx4/qwHiXjC5Ns2PsyqM/gHbv8CSSr
	 MTl4TJ+KTbvvOV1PYtImQfEUNQET7ynk+a+GjOVLGIFWnBfGhfxafidaU+GRoLj2/Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Aww8NrTIHvjL2jBw+N1sw1xmuvR6gOz9b50UOzoJ4W8=;
	b=MOtwpd/IGuISMxN7x1B6NLZy9W1f0iP/n3+G3n2iesCBwlh1dHV9SgeMI4eGffbrMT7U
	 KxEOv+C2/fGAiTvkQo3UF5Vo+RXSa6z6/A7nSjlr3XrwOfPMuiIMOHHRbTJIf/TsZrOKJ
	 IODuVHF161iwJzL8iC6IUgKosE5HoBpTfn+2Hdis/nnZ2yowedlNlqXoTluKzAcE0Tdbx
	 g9OD6sp/ddZcQJ9elTGC1BG420I8rDvToa1ZxVQ/dgaMbvrxGBIFO6nI0FcuZFV7Aqz56
	 UekHVDgAA/wu42gAQvoXgOKCEDbTKfKLhl30A+X0RHIOlnIp9pRzGUjXg6Wt/367amg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gctUp1Fq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68BF606A333;
	Sun, 20 Dec 2026 02:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gctUp1Fq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417741F000D9;
	Sun, 20 Dec 2026 02:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733127;
	bh=Aww8NrTIHvjL2jBw+N1sw1xmuvR6gOz9b50UOzoJ4W8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gctUp1Fql7kgmy9zP5PMBT88biW8YeFVsIBuuHCzLTbxIuCSoJSvYp7J4+k0ytNVE
	 3iq8DVwv0NxV1nwoeIru900RPP1iH+nOG2IArEk65jo27vPnxLjfQ+7A7uZkV7PtLU
	 97fu2zLoOsAWAZug6pYHIGieHnhZYheyRg/zVkuBmjh8kQsvp1GHbfpDE3ld70BEED
	 41uY5oLZzuFLR8Z4G+xRzN12sS3hJpMa94olxDITrI3raH8/QjR8UKPX3SlgcBU47T
	 lzg90CWsWdvZgnGTF3qJ7GTarhiv2WgYXkFcGcgXYRI/FFMF+0yaSEEobBWL/IUGIl
	 45c9HYTpC91UA==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Levi Zim <rsworktech@outlook.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 223/747] tcp_bpf: Fix copied value in tcp_bpf_sendmsg
Date: Sat, 19 Dec 2026 21:18:14 -0500
Message-ID: <2026-12-19-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6dd2e148-c1cd-4362-9e7a-c55ce0eb766a@oracle.com>
References: <6dd2e148-c1cd-4362-9e7a-c55ce0eb766a@oracle.com>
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

On 12/17/26 19:04, Harshit Mogalapalli wrote:
> This
> dependency is supplied upstream by fdf478d236dc ("skmsg: Return copied
> bytes in sk_msg_memcopy_from_iter"); its total-copy behavior is absent
> downstream.
>
> Should we rethink about this series ?

Right. The tcp_bpf fix already went out in 6.12.123, 6.6.166 and
6.1.196 without it, so I queued fdf478d236dc ("skmsg: Return copied
bytes in sk_msg_memcopy_from_iter") for 6.12, 6.6 and 6.1. It will be
in the next releases.

-- 
Thanks,
Sasha
