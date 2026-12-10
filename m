Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910811;
	b=kKtYxCnZGyFPP+YrYq3fz/4WdCrP1K4N56CW0XwXQoWMdAbAdgURqGS0FEKB6wL6joXk
	 eT7DcZq/Idg3sj3qmZ10EJHMJ15EfGQ9Q8YdoNAcmtNUDc3j7e/EhAYu1SDSD7i+9O/9j
	 tbekASrmrqykDqUDqY9U0S0PZz/8u4VGnsHmA8U2d/B4Hcwp5NNqnu9OZQRROgtQrYab6
	 geXOxNs0+wl7C0RZv7to933ZpmD8wjby/PO0rN8JmrRA1RLOURxZIgRflhzVtvdFoMI/d
	 VSgoPr/+SGaPrQRfETBf27fqnHQ26VLGcTKSCCQWhmyQsPxO7urbmi7sitxih0owrgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3s5m3vKr3+xQjKBYNsmkfjzPqrVqGaU2pqBRNlcdXz0=;
	b=zymLVa1KNjDgo3oK9tUPrfA06wRuSOc3G/6eUN3Weyh/2u+72yI76nZUFKl5y1OhGwZn
	 tnQJwZfZki7bKw5NSQMXZ8VHnN1b47WwgAmTjyxBH1pdcfdLBvJiuHXglQqDTNx8HgTKw
	 JENBZxkofXGoFsQEFDkGBpJT+mheEsCRzTcyTMqaWo8jdC/jDP/fSvfcQF5HcSbqpzYwx
	 vRnAa1ihLbWfkVu+WlMRanpMCSX4SHEE0vCMLqFF/jpwHksPY7k+HBBXH6v7rRAv/XTdl
	 sc8lah8NksmX5toEOR7p08Sgphc/+yzVNZDj7AfEVkH8e381P+a9Mlt0NkS/SDzQgpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VYzbvC7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D487C606A31A;
	Thu, 10 Dec 2026 13:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VYzbvC7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CFEF1F0092B;
	Thu, 10 Dec 2026 13:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910811;
	bh=3s5m3vKr3+xQjKBYNsmkfjzPqrVqGaU2pqBRNlcdXz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VYzbvC7z00lXR6fj/v12oqbXPHSr+pzjNKKBP2WclOSoO/v0A6tNi0gyKMB1tD1KV
	 tXltzlAMjHWG1dlJo/gt5NlN3ip8W9bFe7+ZffAiYSkuI1meKQ456+wNOERulyN3V9
	 dFIb0qL3upZS4W1yeKCQiaEQTzwZ2RDTrQW/0iC4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Keon-Hyeong <leegun25@proton.me>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 206/509] mac802154: look up children by extended address
Date: Thu, 10 Dec 2026 14:35:53 +0100
Message-ID: <20261210134028.830081152@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Lee Keon-Hyeong <leegun25@proton.me>

[ Upstream commit b6148aaa5eb5b9f5471cc215f37eafb1299afe1c ]

The source address of an ASSOC REQ is always an extended address, but
mac802154_process_association_req() builds the lookup key with the
address mode chosen for the new child.  With alloc_addr=1 the new child
has short-address mode, and cfg802154_pan_device_is_matching() rejects
short-mode queries, so the lookup never matches.  Every retransmission
is then appended as a new child, consuming an association slot and a
short address.

Look up the existing child by its extended address.

With max_associations=2, two association requests from the same peer
exhaust all available slots and prevent another peer from associating.

I found this during an LLM-assisted code review and reproduced it with
mac802154_hwsim.

In a separate mac802154_hwsim test, 64 requests from the same peer
left 64 child entries on the unpatched kernel.  With both patches
applied, the same test left one entry.  Kernel selftests were not run.

Fixes: 601f160b61b2 ("mac802154: Handle association requests from peers")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20261124085905.710751-2-leegun25@proton.me
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac802154/scan.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac802154/scan.c b/net/mac802154/scan.c
index 943641702646c..6158ef41c0e0f 100644
--- a/net/mac802154/scan.c
+++ b/net/mac802154/scan.c
@@ -881,7 +881,7 @@ int mac802154_process_association_req(struct ieee802154_sub_if_data *sdata,
 	/* Ensure this child is not already associated (might happen due to
 	 * retransmissions), in this case drop the ex structure.
 	 */
-	tmp.mode = child->mode;
+	tmp.mode = IEEE802154_EXTENDED_ADDRESSING;
 	tmp.extended_addr = child->extended_addr;
 	exchild = cfg802154_device_is_child(wpan_dev, &tmp);
 	if (exchild) {
-- 
2.53.0



