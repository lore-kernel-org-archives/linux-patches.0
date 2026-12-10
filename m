Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928044;
	b=U+tRr5dqCFlSSyNrpbEf4MpH2Bx1Nb2Zj8FebgXNy8qcnHHHSz0pLXd4WxuF8+/+0xZT
	 B1wxBJIHp4uLhX0gOSprH3PBGiuzItSla9pj9R2b3qO/FlsEmvI0VOo0ZQ2GSrQA9ghYg
	 Zn6eLtkmiFo4Xqu4mY9MiwWr6wrOd99d+flNufQuNhJU+ao+EsH2HFCSEB/qHcTROQEVk
	 Z+gclxHktFF/ariSpbp3PBzj4mmw26x7REVH4nMxDcp2YogTF2cU4ZfmA2ZJygMkVYT8h
	 jjTAyiBn5U5FlznlRhZkbO1r5Y3YaE2w1uqRfMW417WjtsCBBhRX6T5W1d3S7oqn40A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qSJ7MFf0S+dh4dVWpGEFXAkPP4pvBY54vJh9PEbiVjA=;
	b=xA2+BeVJ7vwMJbStLNH1MlJoICMFxkVH4SYsXNsWIiTeAi+wTUoUiGNKGPPk6cgoaoyw
	 RmOVi5f+EegJ8+pQuVYpSX90L0McD+VP/5IU41Y8ond/oMNRCGo8wAqbdiI8919Z6972k
	 W34FU+suTCTeC2w4vCf3iasiyZrr9mPrxAchEr1H4et0F4OwZKQd8WRTgdrk5vfeBOU9X
	 kWf2DdTMzDTvW/fvooin8w3s4R/OmXQTtFjOKQuYFUMuJyTalaRWTu8RV3/R+VpK9gbHC
	 J7Wdvay7OFpscgU8We6hZGlL0/a3t0jjrSBYgpoj1iarMPKKnbZOde7hnLCHHWq2KHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3pnGi90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB6D606A327;
	Thu, 10 Dec 2026 18:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3pnGi90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03E151F00A04;
	Thu, 10 Dec 2026 18:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928043;
	bh=qSJ7MFf0S+dh4dVWpGEFXAkPP4pvBY54vJh9PEbiVjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W3pnGi90ozS3W3cIm6A+QvKwKFG7VVrfg5YYikOkOvFl410cZYeLViG83xCXrrxLl
	 jNcaSFcL8kLp6gPWjmYS4+tJJg8ePdftp+rEqv3pftZWb+c9Poo61ZzfZ9UthY+oVS
	 R878OHt9/QhNhwBSdPWaQs4plRh4LsHIpkjY0gF0h47cG6LJ9B/qlf4OZ1EDitS9IK
	 khzQv+gXuikpSW1vUVEZtgGcQY5r6vVIbvBjR7RslOQUVnmaryY3VwE6+mOLUIks9t
	 lIsSOPwtl7JZk/KfdcMsvktdPU6qfenTX2LyMq4Y2T2Y7PH4tXA7oeXYYDzfrd2Iho
	 NgFrzTBpIwbtw==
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
Date: Thu, 10 Dec 2026 13:40:29 -0500
Message-ID: <2026-12-10-1-daily-reply-0005@kernel.org>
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

The chain is back in the 6.12 queue, so rather than dropping this one
again I've queued that commit for 6.12 as well, thanks.

-- 
Thanks,
Sasha
