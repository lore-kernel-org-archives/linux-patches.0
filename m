Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380127;
	b=bJvheJI3fUGiIg/Sm8G6PobqGYYb8/HqhM6cMeHmDJ2LkG4DN4wl6SMCqRbtveQYK9d7
	 Yz8sIwggteTceGcluOcj/duLIqZqoZH5ByAEg7zSwmgUnYyQe6ngBH3CMyZ7gJTgFv3pM
	 YdNJ6iScUN6jGY2hRDIkz1svR1FhIakPTO9cFViIHGaI2J6ROlH4xJbjhgfPIF1OxX3wO
	 p6amLqzlnwanIBgJQKa8+P0bQuHyGHw8DUNyTYxRwpNkC8hHy3XSv8TpaWKCVNMI2P2J3
	 3sFSgN4TjecJ0hs+a9Buz3IFiXgeWP9sWs6Vv2kuGqyBhP86/FmQXfETXRzQdneSBAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fbOegF5P2Pop35Ai1k2o4qDV0y34IDzW7mb8i6GRhr0=;
	b=ALrx7rwjerxplxM1mjgKQCHQszWREvUqlkuKohaRbwemizLE481RzXXyk69bTu60o3UB
	 e3Jb0XF6qLFLzi6ice9ujfiNAlbdDC9MKUpqX5eCgJRnV0WBc0i2QxKKHENxHzucN4BTK
	 nxGvr1NEvPziFDg2LrQgORlxtpTkf10HrP6Sy6BxqtBiWPhHa7eBkn7BzNtdUUnSnb3He
	 puYcpNeaZtDQ8beZHJrtdRxMlkXqTy291VwHUcXu5Dcvb6ddJ0+AVTtJT/J7zczCfowTs
	 GFkFe+4zkv8XFcAhTG2SUl1YTB6XMoV3IjA+vZmI0zoWbwgKCTZB863IkYjieMeEpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KeRdwujB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22F9606A32C;
	Fri,  4 Dec 2026 10:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KeRdwujB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31AA91F000CE;
	Fri,  4 Dec 2026 10:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380127;
	bh=fbOegF5P2Pop35Ai1k2o4qDV0y34IDzW7mb8i6GRhr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KeRdwujBlWzNEBZseMcA5/jffx921Cl6iD/3Dqwi6nZ9lr+wrld2LpB7/ItKk+p8/
	 Ffqz60oxLK5+7UyU1GZUgFqBcCZl9vCbwqsHKeX3hxZvfe+hctXTg1di5Y5OTMk/B3
	 /cYFpi9nUJC/8XTtBnl+65M5xBcl6/DkZ6bCCEgM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 097/742] Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()
Date: Fri,  4 Dec 2026 18:59:21 +0900
Message-ID: <20261204100637.682478377@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit 8984b72f9508b2d03c58a82d73881b5e1e5f5bc4 ]

hci_disable_ext_adv_instance_sync() calls hci_find_adv_instance() and
dereferences the instance without hdev->lock, racing with the removal of
the instance. Look the instance up under the lock and only use the values
copied while it is held.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-a364929c-cd00-492a-a83c-5425d042b09f
Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 8f90e5ffebd47..6227a07fc9566 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1224,16 +1224,26 @@ static int hci_disable_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	struct hci_cp_ext_adv_set *set;
 	u8 data[sizeof(*cp) + sizeof(*set) * 1];
 	u8 size;
-	struct adv_info *adv = NULL;
+	u8 handle = instance;
 
 	/* If request specifies an instance that doesn't exist, fail */
 	if (instance > 0) {
+		struct adv_info *adv;
+		bool enabled = false;
+
+		hci_dev_lock(hdev);
 		adv = hci_find_adv_instance(hdev, instance);
+		if (adv) {
+			enabled = adv->enabled;
+			handle = adv->handle;
+		}
+		hci_dev_unlock(hdev);
+
 		if (!adv)
 			return -EINVAL;
 
 		/* If not enabled there is nothing to do */
-		if (!adv->enabled)
+		if (!enabled)
 			return 0;
 	}
 
@@ -1246,7 +1256,7 @@ static int hci_disable_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	cp->num_of_sets = !!instance;
 	cp->enable = 0x00;
 
-	set->handle = adv ? adv->handle : instance;
+	set->handle = handle;
 
 	size = sizeof(*cp) + sizeof(*set) * cp->num_of_sets;
 
-- 
2.53.0



