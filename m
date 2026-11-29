Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978816;
	b=mJn5DU0Ihy1tgh7+JjARPcf8NXN59H56f5+B/AV2CNYOIIf6eRU5UoPyyS8dckYZEbdo
	 O0CqSBTnBnrT9qhX8LcJaHPAZNHbBjwalrtiFjP1tdt8LWorLx8LRik5yw0PrpYW3jTQv
	 FoG9Dn8V+rSAU5w79M8bWf2hqZMHVJiHcBrSuko9Rn5OqBBQ6WNmsbKmR74Rx1OvuXg0a
	 RtBPeZJcea7bhsB410xYXKqjrT9a63v1yradJwNlm53G4QSukvMaoOq5gz4uj1gQ+eYrb
	 6MDgPnvmQqNsZ3IxgtNNTJlDrvie5dYqzF9tlyHEpYTyaMgsrstG54q0T+0PHNcEAyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=arWeJ3iraYP89FOQDBvpQTumrssDdVwjscIkZS4FDlg=;
	b=H5dAs3wmIYuMX3qo/XWvxDn+uxAJCnwbbQxKbkRluOP8SmUZyDn4sCqK47tacfWss5uD
	 m9bkxFDYZP3OGQyd4ZfUs3OJsNdWiQJ50bCWx9nxg/pxglH/dQERcJmXxoaa24xWWdo7v
	 Ebv+8hXouyPONxp9e1FaO2zF9Zj6mqCAZkin2AVVCwZW5Kahu97Xt7ZGZLaBCDfAZDSRz
	 uixAGI9E0ZLanp5tvNn5nLHTJ6HY3JOXpv070s0eQ8pDpGxbExh1o63XjtDKjPRuNGGVe
	 73Zjxh6tkJ6imDf093X21+kTqN/yLC6D9hHzCrjpTlU349HLiX6lBd6ENAO/wDt6XZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbJiO+8d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA107606A329;
	Sun, 29 Nov 2026 19:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbJiO+8d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1171F00897;
	Sun, 29 Nov 2026 19:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978816;
	bh=arWeJ3iraYP89FOQDBvpQTumrssDdVwjscIkZS4FDlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JbJiO+8d/QLh8C6LZcCnNvTDeLW7H1q2xlFKyunrnbUbjeR/Xx+q4fxvCyJtFa7NO
	 l+jpNPJMjc0nfMfVytxqklG1pH+aiEzX+VoWqcm2uG/60Qu2uKn8zCLNMsErYUuso5
	 8lRiAhIZfUjsDMSwywCnNoER7B1bJ72jJlEu66zdAQUY72BvMwoD/5cMDtFfbTQEGH
	 LL9bLUl3dc5kEOFXsBS1cTcs0y8DNPvUieMvZvw82vDbBjB3wKM6LA/0avNiFZ12Cd
	 lRtjYVAzr4UgETetXF6zb5zvSisAwkj/LWjXLhPrMyF+hoL2JLypo3SOR5un15u7Bk
	 FmbDuxmWMh84Q==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 230/816] net: stmmac: set XDP metadata length on the page_pool RX path
Date: Sun, 29 Nov 2026 13:59:37 -0500
Message-ID: <2026-11-28-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e13f4dbe-8041-44a0-ad2a-f6b436ca6494@oracle.com>
References: <e13f4dbe-8041-44a0-ad2a-f6b436ca6494@oracle.com>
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

> This needs a prerequisite of commit 68bdbffcae08 ("net: stmmac: fix VLAN
> tag stripping on short and non-linear RX frames") before this change.
>
> Should we drop this for now ?

Dropped from the 6.12 queue, together with the df542f669307 ("net:
stmmac: Switch to zero-copy in non-XDP RX path") chain it pulled in,
thanks.

-- 
Thanks,
Sasha
