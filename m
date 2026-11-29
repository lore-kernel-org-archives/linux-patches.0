Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978818;
	b=A+R6M5nPyclNUz5hyG3qdg7IOeR3DbgHBM0nYd0IxPWJDfebJCypIJBHQxr/F/2KkQi5
	 o6USZQiFkwaIWCX+LyR+3KBwlZ76/Ra3X1f5YZZW+TCFovfrsZWtFz4HFlo5KBRsN14Fs
	 elsEAIl1xnzPDR0Ckalx7UkWy6VPZ+jOk6CGS9TGwASHX9Y5ofwSsKlbwGr3akIBnQRHD
	 DiaYDIUVhe8z9yfxwwP1SmkfN5aYwgmG2BE4vBi1NbU9jFlJQzbn5K1E1RfewG6qWRkZz
	 KAKxK8ltJYyNbvmi+9BUdFxsqSxZEXwobkOnGqJ+923fiLax/S3eYLSZT4FCvSSijiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978818;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=niWp7Kv9Fu76yS6uL3cCxGYvQfL6CRLOcQSkRgyjHgY=;
	b=mDP5Su239MhPMC8i7oLSb3d2940qCIt/vsNHOuG6rfcGub01d8hLKXqkSHKEUPEMcc3p
	 F9QFe1pzszgynHzB8WCfXX+s1JAbRnz/E6Gz71RG1rT6cEl6lyKuCBDuNugMmFghVhise
	 +jVGNSGC0u332yS1yeL6ct01Mknti1odJRDOUyLBqdj0+BRqJVBaCBGYqycVnsJuSAl7R
	 JzFvsn7uzg9mq1QVt6NWrOXEP8Y1HejjFJVcteH+ZAvT60ZOJhhlU4t1EnmlPFUsjtIEc
	 IWNFMC+gl9g1Y7afvRQwAlSVGo34WPvqyAKUjMtM+x3bQeWNN31M0uGowk45HD8WX1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKocND5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96F5606A32A;
	Sun, 29 Nov 2026 19:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKocND5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DBF1F000C1;
	Sun, 29 Nov 2026 19:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978817;
	bh=niWp7Kv9Fu76yS6uL3cCxGYvQfL6CRLOcQSkRgyjHgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MKocND5DyJCX37HG8h/Ogt6kFjibhKOv8wmS3TA16BYT+1JlM3BXpBevRzs1otyVo
	 bxpkkjOqVPBxdYOiLyH13Xog/wNsjH7XjJxUSNLdiiFMVs7PT2EttUgmziXrffXPCc
	 xZdLJ65OhJwtZTx63O07OwZr2ku+2hpj7CkvrkCRyT0t2+uKKaOu8mIPxWNwJyErhI
	 lYoh2J34qfneZ18BLncDYs3lLKNG30efMUFGJvpXjaJx3oY0g5xNwHoBhhiNITaV5L
	 VKTheIHjSn60thGBbk3xMamlY1BGKUvNgi0+wa2lpxL1LLTdfSc3WLuyPc2c4ybdOy
	 LG0J7SXALZorg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Daniel Baldin <DBaldin@dspace.de>,
	Pascal Kneuper <PKneuper@dspace.de>,
	Jakub Kicinski <kuba@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 813/816] net: stmmac: restore NET_IP_ALIGN in the RX DMA offset
Date: Sun, 29 Nov 2026 13:59:38 -0500
Message-ID: <2026-11-28-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <27473f99-4847-4ba3-ace8-f3c74682ad7c@oracle.com>
References: <27473f99-4847-4ba3-ace8-f3c74682ad7c@oracle.com>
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

> Please backport 2324c78a75c5 ("net: stmmac: Set page_pool_params.max_len
> to a precise size") before this change, maybe let us opt for dropping
> this patch out ?

The whole df542f669307 ("net: stmmac: Switch to zero-copy in non-XDP RX
path") chain (228, 229, 230, 812, 813 and 814) is dropped from the 6.12
queue, so this one and its 2-byte overrun go with it, thanks.

-- 
Thanks,
Sasha
