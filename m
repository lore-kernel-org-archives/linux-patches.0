Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445624;
	b=HsVAR+AoXL0z+txdT+NsHsDXkbZMDNY0qNOfeag3GmsXKqvEYlvTqNN+48MxIgbV8XUJ
	 p4lf3akWIo2n+YcFWWUzpA6wVR+gc9pcWl3L0bY26fUgrKr8RA1bd69JmobIZEKAM0EY+
	 +bXWSozoru981R80OfWTPd82pPdWDk0Nj8MijfA/RhaMxWhFsWhWYtB5M8e0afK1LXXV1
	 KI2Ed/9tzPlv5/vlkM28bxcBNITJaIpPc1xmpB8iZO3Ft4rsuoMiPeHDK10izdVmAlLUU
	 kQeXNqzAXuCcer0uIjBIezXxrnM1XO15Po8sNzeL+O8NnlhZ4Cn/gmtSKlHpSqG1r9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsegNlPToIrqvp/wj8LjYZ/sLfUpD+/sWVFRF1YpDEE=;
	b=z/BhrhwSJtrnQlP6OGAyETqiK8Qyw4H1EGDcbSGlouPZ1ZD7uGERJTNSYpkeWfdJimSI
	 MndTgRhEVSHtAkcYU1LK9ov2/AExBvhOvoaJFSJywKl79u5o3T1L8s7odxA8V7qNSEQk7
	 NbMoL6KYDpqiBS/KlvHMzAfLGp5AV0A2+qMsSNb9VPyqM4j9fwIqw7KpKD35/MxwHGgkL
	 LhObJry5HTU23PhZKde2qYHSbvzHbM+t1F5VOoLCIVEF5j9g8v8c2dx11zhqHBxf0J2Ft
	 +lktpdjupT9du/J+lVtV3gwRKR9phWUqhoIMho1qj5VnB5mcdyLR08/TX33/X5lDaig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Adng+wKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F3A606A321;
	Wed, 16 Dec 2026 18:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Adng+wKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075081F00936;
	Wed, 16 Dec 2026 18:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445623;
	bh=NsegNlPToIrqvp/wj8LjYZ/sLfUpD+/sWVFRF1YpDEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Adng+wKX/nVHR4hpTXaorIsTbU9ux19bULCblN0+ZZlw8f9vqxx8uAINh6XSq5q11
	 kaamILQ72gvIgY9cVO2nYblqCBnzwNpqsTg/loHqjpZy7hWT5wxQfTO+WQ/5+WOyjD
	 277eKv1c/oxTaWor1yDQS7rhcTEuFAXaY26/03NY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.1 525/540] wifi: cfg80211: initialize BSS nodes after failed rehash
Date: Wed, 16 Dec 2026 15:53:02 +0100
Message-ID: <20261216145300.683987036@linuxfoundation.org>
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
@@ -1641,8 +1641,9 @@ static void cfg80211_rehash_bss(struct c
 	lockdep_assert_held(&rdev->bss_lock);
 
 	rb_erase(&bss->rbn, &rdev->bss_tree);
+	RB_CLEAR_NODE(&bss->rbn);
 	if (!rb_insert_bss(rdev, bss)) {
-		list_del(&bss->list);
+		list_del_init(&bss->list);
 		if (!list_empty(&bss->hidden_list))
 			list_del_init(&bss->hidden_list);
 		if (!list_empty(&bss->pub.nontrans_list))


