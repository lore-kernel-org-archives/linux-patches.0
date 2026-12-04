Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384633;
	b=fCZ4DxkUEw1nDJDUaLbYKLxX1umBDlPT1HQFaO+UDHbaZh/2Sn2kVd7D21iqW7TB3Ve7
	 q45rso2EjRqxm+uaOcyJ/llOowfOQ/CAYY0XgeP4PKGeAlUdbkCd9f8M8TF4WrtTAg48V
	 EOT8ZLEa2YOO62e5Zhhdyf1tIMjHyE+jNtTk9qoAedqrzO4CDGAVSnpHDQUQGSVnTCsmH
	 Vh2305N6wixWXiB0Jh99A3miaUaAdyYGClSZgrk8iMl8LaAx9RqwXSnBMJRb7eG1uzpXy
	 Cv+d8S5KLCTrs03ehuB+rtKMyUd/hTMBCsOI2gvwo1pxdP/scvoo5isZlxGzmXXbLgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dVcpQ9SvuFxBjfQ1TkNrLQh3GWjAOo9WMCtuz1P0ScI=;
	b=GYpQJ9sZDxIvX5ZFJGIa2dRXsz9v5MEQ5KVBTp/gagHDoIQG8TkT7QhJQKJ7oEiJIfJC
	 dwXKkeK/g887CLgwXAD+lqBobvox9Ru4qLeUiZSva9Sv0QVFkk74p5GATOWYjq4c4NL/2
	 UbRzGi3KSg9zNpJezhrt5mYO8zCEr7ZYt2j/0nWe91V2fZp82gLCfBI1jYGQBrQYwHj1B
	 lO/COB+4b7Nh9q0AAShZo/fBM7pINqB9S6rga4q5QUBQURYBGYZEMivCoEMrK6/bEbS8y
	 YNDsPMMroR5yIfuizlwVjwgXykNn80tPisDwhLl1WQvuLp0Bhy5grYAojYY5NvkTzxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aLnEjw0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F6D606A330;
	Fri,  4 Dec 2026 11:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aLnEjw0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417F31F00A08;
	Fri,  4 Dec 2026 11:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384632;
	bh=dVcpQ9SvuFxBjfQ1TkNrLQh3GWjAOo9WMCtuz1P0ScI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aLnEjw0EraZkhommFSByMC7rs0k62P0bp+VNqAE5ZbMgZ4mYmKJx44McCswDWKsWi
	 kuXAkbiMNGCla/w6jnrgxegnbi0jABNB3ku2zj8CohSrDyiENJ4FKAAnSDAZbq2tns
	 /h5sL+6ZAP3n6D1Zlosx/bgeiKwvvT1+N4zOasjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Nikola Z. Ivanov" <zlatistiv@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0229/1167] team: Add matching error label for failed action
Date: Fri,  4 Dec 2026 18:54:16 +0900
Message-ID: <20261204100708.035307516@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 drivers/net/team/team_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index e9bce9cabf7ae..f28a9db42cabe 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -1310,7 +1310,7 @@ static int team_port_add(struct team *team, struct net_device *port_dev,
 		if (err) {
 			if (dev->flags & IFF_PROMISC)
 				dev_set_promiscuity(port_dev, -1);
-			goto err_set_slave_promisc;
+			goto err_set_slave_allmulti;
 		}
 	}
 
@@ -1337,6 +1337,7 @@ static int team_port_add(struct team *team, struct net_device *port_dev,
 	return 0;
 
 err_set_dev_type:
+err_set_slave_allmulti:
 err_set_slave_promisc:
 	__team_option_inst_del_port(team, port);
 
-- 
2.53.0



