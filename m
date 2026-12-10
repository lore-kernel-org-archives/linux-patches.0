Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917791;
	b=OBFrAa//J1YP/OvNNEqe/L4pakM9KaVyCZHsmcQNMzfJOjmRd9Qe0ksaSvB80WdXG8zQ
	 mum4GBO0L94tdd12YzvRq/r0uHXWZT0tjzULHOmQ6sc7UKIMKTKPt9coQN0erZhG7ft2e
	 +TTzZdzJc/pfNhgm2mXj+//096VX6V0LB79BAkSrigh3YEfKqZ44WD0F5kyLS8qE7xVHr
	 YyIpm2uB9q/YWPZRYkmXS/Zp1eb3sIuFX9ZZv8bCySMU+RWNAUMGv0iO5Dhh5nqddf2JU
	 Kdh/fa0UtgBIjmFv9d2CXtlL6vY9v6t3rZbN3uiPQLSOsyGmdc3ljNo72ne8a3tqRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IdqquHsYh2YZMYUMsB7Dibb/BRnVuY8QrrdC9dvcElk=;
	b=TUb2X7vsauq0bSFZxaZyBxR++AW0WUBuhV6oClFhxP0Wt01T2I8Uus8jJtWy79NMzkB/
	 VkNYkMf5EnAlwCKhvBr3qGMRlk/vhFiytZ6pbLlB877yrRnlymeNnZFcqe+gxRtnrJrDt
	 t7lyCMEk0QrM/zqcwd9Ti73bVXAxMpgESajt2BCdPMFoXjMtZzCOXq57b1bYTk/Z0cols
	 BI2dneX/KD63RULS41KJg7y81uzSlFSFTsM1SSrXTpOqr/8jP4ZsSJ04WYhutomOY+FLp
	 BCPzJ5rvVLODLNEAuumkeB0z8nOYdEPDwm9KyXmnicUmeU+Cvx/u5lDsW3vx8KU++/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zY+u8RLe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF440606A31A;
	Thu, 10 Dec 2026 15:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zY+u8RLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14CDF1F0092B;
	Thu, 10 Dec 2026 15:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917791;
	bh=IdqquHsYh2YZMYUMsB7Dibb/BRnVuY8QrrdC9dvcElk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zY+u8RLe+vc1oouUROa3qf4ZxaU/fYiqJHFwtp9conyKxEiZFHACdFfjjOIypztJc
	 lp19HfYGpbZUdP4q7Y1CaDP8mRHyrRQzwEmiv34cR38WL+ZStBMrAz+fHGS7AYBj1J
	 3ALNmjSMxOM0vBcYQBpWZZS5KdeAdfafHpzWYXVk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 316/443] net: dsa: b53: move writing ARL entries into their own functions
Date: Thu, 10 Dec 2026 14:38:39 +0100
Message-ID: <20261210134028.510241426@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jonas Gorski <jonas.gorski@gmail.com>

[ Upstream commit bf6e9d2ae1dbafee53ec4ccd126595172e1e5278 ]

Move writing ARL entries into individual functions for each format.

Signed-off-by: Jonas Gorski <jonas.gorski@gmail.com>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20251107080749.26936-4-jonas.gorski@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: c6f0992ff6c2 ("net: dsa: b53: clear stale state when creating an ARL entry")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index af2cd7e50a3b1..9890bc14ee662 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1774,7 +1774,6 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
 		/* We could not find a matching MAC, so reset to a new entry */
 		dev_dbg(dev->dev, "{%pM,%.4d} not found, using idx: %d\n",
 			addr, vid, idx);
-		fwd_entry = 0;
 		break;
 	default:
 		dev_dbg(dev->dev, "{%pM,%.4d} found, using idx: %d\n",
-- 
2.53.0



