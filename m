Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387271;
	b=29ZaO1gXlxr6a/4cU6F/aDZdzT9ICOL0sWY+ACrA6VC2OurJPTWyY5tlxxA6iffsT75E
	 WQJVYRxJjiqawgQBjM7lpsCiaw94p9FbuDmojZQhHjM6vwJ37BVUEEATNrkzCHZdrhPn/
	 /QSRyjOAUHuUlFWg558CO6/9TxZVfIg2wNldui9udqFrVvgnnQohDKEBGRmHrZZY85UNT
	 d3U8n4OQQLAETcvg+g9aWyEVemj9WuqjUJ5usg5Pugc/clzIebZ/cHdzg2Zo1nCTOtnZs
	 wzbn55JXS4QJ0cVGBteJCccfONvqCMkSVz4LS/2Nj45PtiXCG94Y3j04bJAmuoqDTig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=psp78nAU0dwnoEB3rXDcCGAas+IuiG1E7E7BF4+8LCA=;
	b=kzlRXr3CRYhNavCw+jbRnNRax8NwkKWWvdOOx/S8e+aaLCKB8uk0uBw52gHv8mNSEq8Z
	 bW96v/gQG2tqQnu8Z0CcnhL4w5Tm/bkzuTj+nIX2Ih37JeO16071NHMRvBk5LSp/hNuf4
	 bYKFX3zwmHRGvNIYAKzJuf7MjqniBPuRK3pON/TCkS6OvZLb3NlZnUaH5rC/Oi6kSQGKA
	 QaQpBiC3HE7uLmqQ8JY7blKeOeXx+rcYPTNLvaMGbii/Rrgd6d9n+06rfQcfSnuEtk7MP
	 kkHqfHswmghYs9vDsQj8E5Bl9Yq2XkiWzaZcixODIfLMobsam1EAIjVkRAd9qGl4lOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="aCyG/j3h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBBD606A336;
	Fri,  4 Dec 2026 12:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aCyG/j3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7931F00935;
	Fri,  4 Dec 2026 12:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387271;
	bh=psp78nAU0dwnoEB3rXDcCGAas+IuiG1E7E7BF4+8LCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aCyG/j3hP8KCGT4aRN2p24x/A07p5AI+g3KiMGybNTzklR56Fakf08yhhgmsoBDq/
	 2KcqdliHybEeCoXg6kZDODIGS+3yszxTYVbKfzqB+1Rox/4h2JvLUaPXixjMHMPVvP
	 hsgzExea1adX9JlFMSSeZl6Yj6qJZbyOJu5fSatA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Nikola Z. Ivanov" <zlatistiv@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0174/1059] team: Add matching error label for failed action
Date: Fri,  4 Dec 2026 18:55:05 +0900
Message-ID: <20261204100648.760063130@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Nikola Z. Ivanov <zlatistiv@gmail.com>

[ Upstream commit aee0f01b4f118844cb126a5f27e91c2adf087c59 ]

Follow the "action" - "err_action" pairing of labels
found across the source code of team net device.

Currently in team_port_add the err_set_slave_promisc
label is reused for exiting on error when setting
allmulti level of the new slave.

Signed-off-by: Nikola Z. Ivanov <zlatistiv@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Link: https://patch.msgid.link/20251128072544.223645-1-zlatistiv@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ff618cb00a64 ("team: fix promisc/allmulti leak in team_port_add error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/team/team.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/team/team.c b/drivers/net/team/team.c
index 63bb2e88c1a63..27067c38962c9 100644
--- a/drivers/net/team/team.c
+++ b/drivers/net/team/team.c
@@ -1312,7 +1312,7 @@ static int team_port_add(struct team *team, struct net_device *port_dev,
 		if (err) {
 			if (dev->flags & IFF_PROMISC)
 				dev_set_promiscuity(port_dev, -1);
-			goto err_set_slave_promisc;
+			goto err_set_slave_allmulti;
 		}
 	}
 
@@ -1339,6 +1339,7 @@ static int team_port_add(struct team *team, struct net_device *port_dev,
 	return 0;
 
 err_set_dev_type:
+err_set_slave_allmulti:
 err_set_slave_promisc:
 	__team_option_inst_del_port(team, port);
 
-- 
2.53.0



