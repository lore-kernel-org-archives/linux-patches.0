Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978845;
	b=vmfD+0PuwORQ4nj7wLX77Z+7igPodAOzITTn0qtmDLxoMb7WMTV+WsqZDNFxkdhn+5e1
	 lPes3CzVhqulyzy6YDDzDv1j8E5bW67FmZkshXxXGaQfsJznj1ad1ELH0xUcz9mwhb1bn
	 /kebk/Pgv8sgSx/vbIWeuFjtbS+wY2lM/csnGmxgmWqcVwlQONm/J7BK/tUrM5MGfGgjt
	 7aGQyyt3ab+J27s7B1hyqm+JFgSWpCVYntr9jb/IPdIgrGLZ1jnwtgyyRpvxxVn3LI1Vv
	 rffjDibRKwH3M47Yw6zS655U0oNp92YNaDLsPFTVC++BhI1J1Nn67H/GVWk1OJHAiqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eA3TowLQIEFjFB1kJAOkI4HHV7K9bVLmoCbtjNXwNgM=;
	b=IYvVU7DAbcFMcfj3NaoUA1QInXvba4TRVbARB+5gPcsg2pCxq+1/ftxjLE2WOk8CDJOR
	 5CiGwb9zjm3OnF/3AxLOVcMOxaQEVdfw/B3lqXzhXMLc4/V8Z7olLftwntKR9Gbe/0qlr
	 phf0ATvHYWQ7qHeKw0pmNybpYV0utt/Avz15yht7oj1WoB8YGhM95Rq21fQyeNrNO8RvQ
	 4hOONa+bO6qfSn74+sL2xF8mdFu/ISbOlARrPLmU3S2NYAIQM5lIYDHKvlDWJYFnVuq09
	 74UL7xoGZEDJwKq1OcpMddizn5rVJbcnAIV1kf7YCMifyFFlPzF9wWbNbht/lHC+JYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo94wpX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31D8606A31C;
	Sun, 29 Nov 2026 19:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo94wpX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D80A01F0092B;
	Sun, 29 Nov 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978845;
	bh=eA3TowLQIEFjFB1kJAOkI4HHV7K9bVLmoCbtjNXwNgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bo94wpX72Uf2SFYmelo5kZqRbpoMJNxGaBolLhNZBsmNOuikTcZnshahpzzfbTLpN
	 u63BCHNbbgXR7Tt/sSVfSWg4Em0xGndRu89jmA3JQEUwp5hb5hOKmCTpQ/3c8NZnH/
	 8/5hS4kYUxngz7ImxF2Y4acd61XBtwldtMaEukJQfk3KatKaiOKwCgjp5ooioFJxPo
	 SCM28EXJpFZBaF8AAJhcWRkMHuLmaENV3Pe+zLUBFf/uFGiJX48WtiKfFogJKHQr3H
	 cumP5M+sbWKDoWEYOU9s66RIoUNe/a6HpwLLFgQ5Kfucm32Db0dNGwWcpf3Fsw5wi6
	 wGxdwu8+fp2Dg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Kalle Valo <quic_kvalo@quicinc.com>,
	=?UTF-8?q?Old=C5=99ich=20Jedli=C4=8Dka?= <oldium.pro@gmail.com>,
	Edward Matijevic <motolav@gmail.com>,
	Zhijun You <hujy652@gmail.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 5.15 026/319] ath10k: add encapsulation offloading support
Date: Sun, 29 Nov 2026 13:59:58 -0500
Message-ID: <2026-11-28-1-daily-reply-0031@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <43b40424-3605-430b-9944-d08d94cee8f5@oracle.com>
References: <43b40424-3605-430b-9944-d08d94cee8f5@oracle.com>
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

> pending station airtime can remain charged. The missing behavior is
> in 2587d5198aa5 ("ath10k: improve tx status reporting").
>
> Let us drop this.

Agreed. I've dropped the three dependencies of 2a87e367c628 ("wifi:
ath10k: Stop unanswered temperature reads") from the 5.15 and 5.10
queues: a09740548275 ("ath10k: turn rawmode into frame_mode"),
af6d8265c47e ("ath10k: add encapsulation offloading support") and
b8a71b953653 ("wifi: ath10k: Fix miscellaneous spelling errors"). The
fix itself only needed them for a comment line of context, so it stays
as a context-only rebase.

-- 
Thanks,
Sasha
