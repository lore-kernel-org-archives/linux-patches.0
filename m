Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914287;
	b=1l50hmEu1RLVUOPZiPwRs/8L891sOWpR3LrTbzcPIx/ygnISRieXNVQ0fgPJZC3xqlQF
	 R8essK6N0/a+mh7RFPkXlQmMpmYT+RXK1QT3KSmRyzvsq+wnvSJqk5naopzcYdxC1O4VH
	 mhMRxrkFsXiBuYcQ3T4wrG+Ehctu7z/kSR3ha4+pwb/A6b6zry00Gp/8dxBeKG1icZR/v
	 by5wxGtMFAO+IVddFPcS2XwEJybsaxhpQ+6bCoksxs5pEfxUxgnxLKSJN+euEKwueTCRk
	 cd7+6AisX2ZY9Bi/2E9g4L8WhUYf7SKLr+QeO1ReMtJgtinXzLKGYGmwTPAlZDKGAzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XIyJaZX3oEbC8dX0xA1S1dNUdhKNaAZopMG1NHta1WA=;
	b=fwiZtcVXZwvnTvp+2FinXIZGav9UmvnDLHeBBdG5E/C7swOBbzdJOy96wsS2djQ3q9tJ
	 nu1fsmX1bkVRIirFNtMmHhlKwl5sIO0dKVPUwVnPoNcddkRtjgT0c/C/Hg8sVMKIU4gcu
	 B9tYtDRZm+5VYzFxkPeI1sB1+too6unUewggFE0WXfr8lFh+y8kZtnWhKlzzhFugLB+8i
	 D38Y6C9raLeou97LC9uf7v2bn80twoqyc0tZ/V0apF+6d+i9RRt5ZvR/kNcdJX2osUtgP
	 YWcLvZKip+s/eC6eu7kDvrNdPIKtrJqiXfntsYCIkr/AW2Dt+RlmpvySgFgctUjrrrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ps6VawkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FBC606A329;
	Thu, 10 Dec 2026 14:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ps6VawkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21F61F00936;
	Thu, 10 Dec 2026 14:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914287;
	bh=XIyJaZX3oEbC8dX0xA1S1dNUdhKNaAZopMG1NHta1WA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ps6VawkXSHlESobabCTZ7/J5AmnwgQukL+iZ6Q/1bbewwHLXogvuGqPW29Ot3EIFU
	 agwYag0pmz6HBj4xAyfLMxALwvz774iOPWweGNnX10iR5BKsyiRnKXoqVXCpV3GzX3
	 0WoCIiG1AFfQBLJlwEf6ilITEaDJxV9G+Ysnj6lU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Keon-Hyeong <leegun25@proton.me>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 213/592] mac802154: look up children by extended address
Date: Thu, 10 Dec 2026 14:34:44 +0100
Message-ID: <20261210134037.876841158@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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



