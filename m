Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083693;
	b=RaSxWEIb8xYyE9kEskZpaSEIvTO0uMK3bW0vUHagshmuSSrlsgSX6f4h0FjD5SXglTW4
	 01uN4xWMburs2l+QDrphCfVc5VDO99Ej/ZMe1+pWTgMjINu6xyZmNmyXkDjwhbeU3rP5Q
	 64AHvEJBPv2fq8CzjXE3tB8TRjAA11txM1FBppbIu5wx3+nwJ5JbmP9NNTx34v0If3IOP
	 LpRgONoLCk0gQJSDh+146tzHMOaA3tkF0YjP5N0HbAQEjeRbuLOGP1kllshax+OaWbprt
	 1OdRgcFuj+0NH7EXNlkmrioJmBAvNoIi1y1pfScQgP0JRabGlDSmD7SzEW3AL6A7BCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fzki+PSqE7RGpUbNc4ci2cLekhyqOP4eN/Jda00/kRY=;
	b=spxJhFHYF3ufCLVWZQSBXpZWdSKxz9zSSzfjGcHsq3xiGOT/jPN8/ni7XTvcHlHw51md
	 I5K+rP0ak5D0NxjZEPyn0WI5QzNfnLwqlh8LB9CTotrIieYQKrwBOIjYrCGp1Hyc1JD0a
	 7Oo1Hij3jOeahHepeA4iBIDG6dP7Ayk+pm9MeC4Wo8B2ThIcxKhHBXblnvg9lrMp1uVD8
	 vEUoVLtgzWHafQOQcrcPyunTnpvcV8iiFJkg2q6a9pk0HbHrbSJwp3n0/GO/FZ+TdjjsE
	 c/j3ZN8HWEq38YEZJqeZWdzCEJsD1aJT3myhW2GipYTGj5yAS3BiHWuqxrSFEeNgn5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpZCX4uO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70273606A333;
	Thu, 24 Dec 2026 03:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpZCX4uO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058B91F000D9;
	Thu, 24 Dec 2026 03:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083693;
	bh=fzki+PSqE7RGpUbNc4ci2cLekhyqOP4eN/Jda00/kRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HpZCX4uO9JJbs4VVHe+2GKDOv8/qOMJvpCYqLLf08vJ+vhp49GrHoOqV/tyMA4++Y
	 BX4OmPmeC2z5+tVjUgrJ34oc8QWqH2purP4WntjPSKKpOGprlYSYdKWwqoW/XPG/JS
	 2t7JJ9ahLpSI60XhHzofxulE1PnZr3ujk+U6uIKyFsbAM/oOGsQtFkqvSewIqAbWwq
	 wPt6s+I6FV2npBBkGjW+Yf3nG+F8706v1Pe2C1LNXmEzaYexpiT6lVKGwfJ8DFIlod
	 IKOSDy05rmeapzZS6CEtGyPjcEEibpvjiM7D1GkEIy/9Ra4lXrFd2cWD3DF6FXt3jA
	 6tTQbGPHvtA0w==
From: Sasha Levin <sashal@kernel.org>
To: Marton Toth <marton@martontoth.dev>,
	Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
	Greg KH <gregkh@linuxfoundation.org>,
	luiz.von.dentz@intel.com,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-bluetooth@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path
Date: Wed, 23 Dec 2026 22:41:22 -0500
Message-ID: <2026-12-23-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1796755965.e9e408db17dc@martontoth.dev>
References: <1796755965.e9e408db17dc@martontoth.dev>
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

On Tue, Dec 08, 2026 at 07:52:45PM +0100, Marton Toth wrote:
> The retry (#386) is rejected the same way. Transport_Unit_Size is the
> only field 3efdadae3a25 changes, so this older Intel firmware refuses 0
> there regardless of what the spec says. A spec-compliant default still
> needs a fallback for these controllers, e.g. a quirk or retrying with
> the previous values on 0x12.

The quirk is in mainline now, set for 8087:0a2b, 8087:0aa7 and 8087:0a2a.
Queued for 7.4, 7.3, 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha
