Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441552;
	b=4RjrU2HAL51BPFoU//ga4XilFg+2awA7NfYT+Eb1gE8+OatxQfLDR6V9ZmrGYXA9ltzh
	 +BQgjz4NtA+mU8bdSRayAXzntlojCWFVcW2EXf+ak6eN2KG+hiCCSxkhC2b39kxlwGBaD
	 dQrPX65kaoRCICWgMTgsgbzEUkHqbTMysBXziKgBbrMWtf2gW8ysGxQ+AZkleHgrLtHZc
	 cU013a8yBohE6vkbMWMCfSHY/M5n7daA/yNW/o7G2WL9v+LeCG/hUKuoQU2kgU7zhDdKl
	 5PYk5r/QaaP0p7GP7IUS/fm5uw1qZbgjtgCYwKKnpuU+fWUj9WQuGtsg0K5hjGcj6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sNt7YPerdrVnfeRvOlLqDf3EuRxbI6US9ppXttb97eM=;
	b=NlBZIgvgzAI+w97nbipKen127ulBWVpxZYm/Xa9wqPcwKowOiV/gjCloFNfsxZAs2/Jl
	 zcm4msXCCvjI1d83QQSFFuT5aDUdbUbaBjST4vn+GnGBMAgbE6yddyEi5hqldAlpdJ+EI
	 wfV9awD+8ZWMfGoxOzpn4LUdZcQjy2N/4yWvyo75IFcmIe3MuX/aO1IYMzLCOCy9PRh3t
	 haeklCqdWKQ51+ZkUtv9GbTw7YTNz7Smo+FcPPXx9geF6wxYymVWppdJC0blB9k39aM/C
	 W99gCleBOUYTmD+0pjv35xaDmi+/sPf6zJ+78/rCBZyI0LCNs3BQODe0lvA/OBunuaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bQ+XV9J3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D462606A31D;
	Wed, 16 Dec 2026 17:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bQ+XV9J3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28F41F01562;
	Wed, 16 Dec 2026 17:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441552;
	bh=sNt7YPerdrVnfeRvOlLqDf3EuRxbI6US9ppXttb97eM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bQ+XV9J3ssjEACrP4UKvesDAL3tsK6eNRbZG8qStVU7kVLuv4cDdPeZ9eguYkCo3C
	 KedofyWTtENVmFRMjEyHt4AzrXz8KlSZBNOdGlC/E8WdIJkTT0RbdruIW0/gtkr4EB
	 l65CLzYD9R3KjO/3QFau70kMgdVqwoiSk6an8ck8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 464/747] ieee802154: keep the original error after a netns rollback
Date: Wed, 16 Dec 2026 15:48:54 +0100
Message-ID: <20261216145318.605765333@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adjusted indentation and context for the rollback loop inside if (err) instead of under the errout label. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ieee802154/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ieee802154/core.c b/net/ieee802154/core.c
index edfbd57aebc2c..bda2ccca73f08 100644
--- a/net/ieee802154/core.c
+++ b/net/ieee802154/core.c
@@ -240,6 +240,8 @@ int cfg802154_switch_netns(struct cfg802154_registered_device *rdev,
 		list_for_each_entry_continue_reverse(wpan_dev,
 						     &rdev->wpan_dev_list,
 						     list) {
+			int err;
+
 			if (!wpan_dev->netdev)
 				continue;
 			wpan_dev->netdev->netns_immutable = false;
-- 
2.53.0



