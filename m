Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912097;
	b=trndsKU8riG7eeLJxQECysC6R8KImCG4rcV0VThVOhv+Uo3cwVaLPpchDse7hL/AhZoy
	 HOj3fpbNrkxiaRpqzFlGP0E2bRAkNmQHgdcHRL/EML4X7C14Jdp7TBYMkJ01JC2ojbAJ3
	 U1ctlEhEi/1F4zjiLQEiA/AFl6nCFNXpJjTfxnvnkYsw5xi3082ZXcpTo4lSxhxKkfSWy
	 isS2Ajvxq4LJRDi0596JKDjHglBVdi4uTq7GqMCWu3vuHqqkzG6lJn4GZ4h0lj7UL1t98
	 JaxxkKdEzbFgv0Vt28b+P/NOEYNmDdTsTbUvEfl3icUuTcfgU0c8zwZp6yQ2uz8MnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6tWj3Ef0/ZNUsocItn5CaDbRTcG5EUCYDLcq2hkkjuY=;
	b=La5MZa7TFpniIgR+wLBdC20oKP8rKE8BbdWzBmtV0fQFWhA+vguW0hBCDnc3zJ9dKuEM
	 drxFnXHE8nNBmcszSBZJMl59TsSPNobt6FlW4xvwdJrpYlDADtazcxuZP767W7jXhZQjf
	 xDiopB7hylWUUcFuIdbpFodLIAO5/JfIyonIb22X3lBSsw8uWzCSzHvM+fcr2ZOTZ4aZk
	 rIKsQiK2bW/Q8/Eziq1AcW0RlGyw+2xxp4pLSgL1R4LGQMRHsmMFTLrSphIvZff5yJ90O
	 nuiQeJJRhD5d0rUqjq5wCQBz60G/8AsI6rRrx600ih4tizI7BGhH4fAm/A3P9eYAvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ajqIMof7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFA8606A325;
	Thu, 10 Dec 2026 14:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ajqIMof7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02FF1F00936;
	Thu, 10 Dec 2026 14:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912097;
	bh=6tWj3Ef0/ZNUsocItn5CaDbRTcG5EUCYDLcq2hkkjuY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajqIMof7wKRo361qGxIzKoX6orRY+IiZtYH0IjaGI7lgycQAAZddRHuZPF83DRo2M
	 fD4G16nF9mUl5nuuu1gp/QYsEa82PJCWJBiLCAL6rJ4fnhU4JqJ6xnuQgBbOlQkYfW
	 5tfO7TfqaMgX5oleNNdF6PMyztGrsbZ4f9JZPImQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Keon-Hyeong <leegun25@proton.me>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 194/588] mac802154: look up children by extended address
Date: Thu, 10 Dec 2026 14:34:26 +0100
Message-ID: <20261210134037.108649322@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index ef41d246d5b4e..f3c6947fc257e 100644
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



