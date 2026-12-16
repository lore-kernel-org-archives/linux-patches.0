Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444048;
	b=x1Tsc57GP+LvTmODWDXwXsM7VmKFZpZ8LwQ9AnIBoqKnQ1PK4/Fb8ZdXlsjhCTfkvbJb
	 Ko72x4oqoihq45Gcm2HJo1iv5u4uaX24Z8AmHsfiErYjC9SmI1kR4wdl8xFT/Z96ZwMfx
	 gTT2qi/DReCB4YkxyQ2TLXHU6oUf/wP96s592oNYFF5I/STsndyMOB7Z2m6icyyx3haFO
	 Auh5+8qmMVKqOYrscrxKBbOY+JBycQ6d/HTLfA4YoaOJXf1qxgRRrDOrJPQx08Q6GGnbc
	 OXdqKko4JS0llZHMN5jsa8Cx2zuXqDRpBr68Hu0SEf/FM388Qr4Hc44z92qLf4kS64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cwz+S9W8Wa8sMAAyUyWiRbUXkyk7+S48O2Pex2WZbps=;
	b=pgBEWD7hUCwhagrifqQ7xTHgzFB7u+h5yEkCgZJLkGSl5VWnxD+gwYWmTviHYCih9xq9
	 Hcbc3E9Ao2W5yL9J+28F+90wYsanyeUD1o6qsTdXc8ldS9SUfmAbEZbCFItC6pa7louZx
	 K8NKtcDssk4UauSjX8foJy4H8Runm8PNxWQxzESACdycOv/G3ra4bvFPivtVO8mLpXR0e
	 ZPJRq2JfvbL0Wzs4RCyGhsnc4CAl2IfRo7RjylLTx66SC1c/Lw6xWiRJkw8KB1/0kGsOF
	 vMXS5cxtL4tPFPwjI6G7V2l6cKBch8xgpJ8WveFvwInP0gu81nHapbYWIoWCPlxLSJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jRMSO2Cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CC2606A33B;
	Wed, 16 Dec 2026 18:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jRMSO2Cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1521F00936;
	Wed, 16 Dec 2026 18:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444048;
	bh=Cwz+S9W8Wa8sMAAyUyWiRbUXkyk7+S48O2Pex2WZbps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jRMSO2CcwgLqe3peH0kafjuZouoDJgAZybFaea2hkGzykmA77c6evYA1yUS09/cex
	 MC5ngvjn/SVhKkU2RjktA6o19wJncMQtIeH5SeJX1Amkr7dre1lVGaWRL+WTyyDg0U
	 fhgwyQQjq/Gqpr4X8ipr8BuQqNqRN73QVlsrBkJw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 602/631] wifi: cfg80211: initialize BSS nodes after failed rehash
Date: Wed, 16 Dec 2026 15:52:58 +0100
Message-ID: <20261216145310.239946652@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Jaeyeong Lee <lee@jaeyeong.cc>

commit d27d35947de7e2fd5e05f2d6ff69f95f3b333115 upstream.

cfg80211_rehash_bss() removes the BSS from the rbtree before trying to
insert it under its new key. If insertion fails because another BSS has
the same key, the function removes the BSS from bss_list with
list_del().

The list node is then poisoned rather than initialized. As a result,
cfg80211_unlink_bss() does not recognize the BSS as already unpublished
and calls __cfg80211_unlink_bss(), which deletes the poisoned list node
and the already removed rbtree node again. This can corrupt both
containers and crash the kernel.

Clear the rbtree node immediately after erasing it, and use
list_del_init() on the failure path, so later unlink attempts recognize
that the BSS is no longer published.

Fixes: 7f12e26a194d ("wifi: cfg80211: make hash table duplicates more survivable")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
Link: https://patch.msgid.link/20261118135524.301519-1-lee@jaeyeong.cc
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/wireless/scan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -1675,8 +1675,9 @@ static void cfg80211_rehash_bss(struct c
 	lockdep_assert_held(&rdev->bss_lock);
 
 	rb_erase(&bss->rbn, &rdev->bss_tree);
+	RB_CLEAR_NODE(&bss->rbn);
 	if (!rb_insert_bss(rdev, bss)) {
-		list_del(&bss->list);
+		list_del_init(&bss->list);
 		if (!list_empty(&bss->hidden_list))
 			list_del_init(&bss->hidden_list);
 		if (!list_empty(&bss->pub.nontrans_list))


