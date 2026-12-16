Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445299;
	b=L8rIgnPpJL7n5GBy4wPK3s3+5bmkejZwU0ULu0pjVXGU1SBFj9Tb8wNbj+7/m1qVWmRW
	 BvDhxaLT6x5YUjSAxKRz2bbRqQAv+5HV+CB/IxTEIL/mmfTVfTyAPt1KJ3tYSM++c8Drs
	 YDd2try9TawAdHYUlifgP3+4S7qyoSUbcxZf90tGeMefydIg8ZknxqxrQ1XYp3snD9enC
	 J+l26XdVQSpwFLUUo5q62oJmoygdiDClEXy2tInMm6LW0VHkFross1ssG3LPr6ZpKcIBT
	 wuDxacI2OKDgLiBphP6VQhhZhnsctwTNjOGl5rRrmVO/iwSNVmC4HwfAYKAtDfoRK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xIEaK2LgSgRGjxC+ylW0bkM2eVf4JOIQnJRfRwLEhLc=;
	b=jGdudSrhgxzQkv6Bl+TYDOQeFVtOD+cqjM8qdbGFAA9+vCuJCt5ryDa9YUJFnW2XKjS2
	 efcULHqV2YF03lckcsmn9dm3j3ZK7UoSYLe9r/FhxH0HZLeNdUyKwjsbuMWRE2AWsmVnN
	 pkgS/7AVa7S00y3jPYZw5K+D6ZsudPUnbHq9LBeGcmxn01zX0BqLXvdmAaeGFZVqNDPJ7
	 +JNGqA4V49iTeiRAKOlWCjQsUBHKjyhPjF30uH9xdlmP4VhfdGohpYGToe46iMSCpmitx
	 7qHxxcTh0tpsMsPvjEEUHUyuu0ZJkaHJm4pyVgxfG37JpFmbO8BA2kihqZ4of0o996g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SRb8IJTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23E9606A31D;
	Wed, 16 Dec 2026 18:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SRb8IJTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241921F01562;
	Wed, 16 Dec 2026 18:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445299;
	bh=xIEaK2LgSgRGjxC+ylW0bkM2eVf4JOIQnJRfRwLEhLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SRb8IJTsFX6fTvdPsjn9cQtEhetrG2UWUiK3QqYDTsOh1qtlW5tjisKftmRofFKHj
	 DNBS48E953DCHZtcq9IxndMJsZjTvyHNjXn9qPvy2hPLvk5svJG5tq1M1JUlOygBXb
	 xrttFu9JO6zZ0SdtHqUEg/xk9miAfPRoqgTNmCyc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 353/540] ieee802154: keep the original error after a netns rollback
Date: Wed, 16 Dec 2026 15:50:10 +0100
Message-ID: <20261216145256.071400738@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

[ Upstream commit 006dfe9c1d686698e76c72872dac22d3962a9ece ]

cfg802154_switch_netns() moves all of a phy's netdevs into a new netns. If
one move fails, it jumps to the errout label and moves the already-moved
netdevs back to the old netns.

That rollback loop overwrites the same 'err' variable with the result of
each move-back. The move-backs succeed, so 'err' ends up 0 and the function
returns 0 -- success -- even though nothing moved and the phy stayed in the
old netns. nl802154_wpan_phy_netns() then tells userspace the move worked.

Give the rollback loop its own 'err' so the original error survives and is
returned.

Fixes: 66e5c2672cd1 ("ieee802154: add netns support")
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20261120065750.3274661-1-amisiurov@cloudlinux.com
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
[ sashal: Indented the err declaration one level deeper to match the rollback loop inside if (err). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ieee802154/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ieee802154/core.c b/net/ieee802154/core.c
index a5b1795408831..23b6bd003c4de 100644
--- a/net/ieee802154/core.c
+++ b/net/ieee802154/core.c
@@ -220,6 +220,8 @@ int cfg802154_switch_netns(struct cfg802154_registered_device *rdev,
 		list_for_each_entry_continue_reverse(wpan_dev,
 						     &rdev->wpan_dev_list,
 						     list) {
+			int err;
+
 			if (!wpan_dev->netdev)
 				continue;
 			wpan_dev->netdev->features &= ~NETIF_F_NETNS_LOCAL;
-- 
2.53.0



