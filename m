Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868581;
	b=5CS8NOdR3rc4ulkmNU2OSsdKa8HtaLUX2vx86WCT/hZtXdlFiLjlQ/G46CqQE3AJtGFC
	 KYt0VC2cZxWaQBaIIbO6ptzIfAqYkZCLyP129aUnJkDGcGWyBGRchI4teC0gPqJCmXqaM
	 VGanqyOX18qC+wpuZnHJ5qXPkSjvlHPohMAC0RJkhau4mIZYNef6uXO+PV732f3+zlwmk
	 88gWinIMJNwg4nEw2AggA2kbDdgiLM/2X4NlclG1nnYn2+7HFh566ssjNjjHzaqlvrSC/
	 eFDHX3v60mj5TuCa8bOtrrZYwBwCTmM6Z6G+7wG1MyWpzLswe1XERlq0E4sF+1O6b8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DY5bjYeKBmg0fCwtuyP1xDLBj+e6T9bglhlp7T9cnxw=;
	b=jCKWm5NmQABdpXZzXDVKsazmf4GPXvijH8XNqNEa1HfE4Ws1MrrXlYtjeGn6qXprnTvA
	 sK57zQezinS0fGSh0hIPFC3ZhJIo61BcquwJIZkZuRjM9dOT8t7vGhBUgHasRLHzAC0bR
	 mBnVdfjrA1A0B+tSgMf0D9eDuWN3gZ8G2fef8IZv6Vw0ZUD94crTfTHfX2NvJP08yctYx
	 wZghEaD5sMXejewWWD6Gw+7hDrwzTKs7REFlzu+AN8mzBlX7lx0JPLYnbkA77YiUgQzBr
	 GHl3RadzQQM6TSsfJy14RWW948J3E5zPiAQBg7U0E9wavetpOQ1YOtz0zCbcaDf//gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nekBG+E1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDA5606A31A;
	Mon, 21 Dec 2026 15:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nekBG+E1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1B21F000D9;
	Mon, 21 Dec 2026 15:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868581;
	bh=DY5bjYeKBmg0fCwtuyP1xDLBj+e6T9bglhlp7T9cnxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nekBG+E1PmQED+caeDfIj3NVUiUJdWAqYkFmuyDgk62g4PnJrKyEhSdG0Ju59eqR7
	 Z2Mu1oFiXeWJUe5+AVSJPCm7dTHOhD2LvoMi97/58uHjY7JN7qpHqAClEEbEzAJUwu
	 vuITE/2s89ZvQJ7nDzQspjHa6TUEOsZwMlotY0iI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alastair DSilva <alastair@d-silva.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 054/359] pmdomain: sunxi: pck600: Initialize pd->pck in probe
Date: Mon, 21 Dec 2026 16:49:14 +0100
Message-ID: <20261221155107.268543242@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alastair D'Silva <alastair@d-silva.org>

commit 1f72ce5236bebb40366627962874512e1338e4ff upstream.

sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.

Assign pd->pck = pck during probe.

Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PCK-600 power controller")
Cc: stable@vger.kernel.org
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/sunxi/sun55i-pck600.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct pla
 		pd->genpd.power_off = sunxi_pck600_power_off;
 		pd->genpd.power_on = sunxi_pck600_power_on;
 		pd->genpd.flags = pd_desc->flags;
+		pd->pck = pck;
 		pd->base = base + PPU_REG_SIZE * i;
 
 		sunxi_pck600_pd_setup(pd, desc);


