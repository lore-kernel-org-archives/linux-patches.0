Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442235;
	b=aaOJlXBEpfiH2OqtZ3MvUPbsZ42FKOldpxrUl8tcu9C8eGoPuYW/Ghe78eh4T6uJBYDD
	 i/oAyZ5obGPtg65JnHn1Fb2piA8+GTByzdw1Hp6Ph5VP9N0EgBb2V2FBtPmsfyjbRPEia
	 GpndYmwa/mnc/1+Y1IE3yUVoch61c9uv+GGbkW3OEKFhTb5IJl1hOQxFtBYbNBrVqDoz2
	 iI4wElGPI9ruTg93GYKYp7suOEFjOV8H3J+SppDCF4s4Jixq/pJmAkwHhfJbquQ5zRlUU
	 wgE3xYPBI9+pISGPWkETImwjSqSpnCyqdIVNF6AZX/JZivt6IpIyNP+p4fFs8j92Qgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AgasNGBFZR19B+rUmtk2+CCpNHxK2+oYcmuxlaoIJ14=;
	b=TOvqtZW+eQ37uEbvWl/em2TBc9RHeQ6kd0on5zUrCEVJ8ZIOQO0zKvbOsCKGVN7I0Q/g
	 DBPnmzhqhWWlVE+ez4bjKaEtERpAIaICA6xMTXBJ+aD6wLQZgOjO9lG6oU6wmlw25PvST
	 tFZH77d0SbS3XD1dTANyFjQ4ykB8TzS2T70oScuWZpwhvFWUxchmXFsQG1sa8v0MgdcJI
	 SeL1zNCHMENKdr3EiqblSJt03CPJ2CI81UpoZEIYwd5m1SD2InGU0K7a/hzH1Kir07wA7
	 1R+e4czAyzzcezC/cbnguz4gQUU0adZV6c4VvnR6m+mAzS4VE7u6AnRZqyj99vdaoxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="xeXE1R0/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8149606A322;
	Wed, 16 Dec 2026 17:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xeXE1R0/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62FC91F01562;
	Wed, 16 Dec 2026 17:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442234;
	bh=AgasNGBFZR19B+rUmtk2+CCpNHxK2+oYcmuxlaoIJ14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xeXE1R0/PBTd1YD3dLl6ACrShZd43mLjs6/mDGeCkwGQ6pczKPmQQykBQrjdBZC+Z
	 /WIIgUYtMFjV/hrcvj0XRfIU0gUDQgjQYoHc9Umvzbeh2OBkubBW+XckqP/BMCePiU
	 +LVIIe/cGZNjMQFrPlXXoyxxX0IBAaODlAzBYrzg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.12 707/747] wifi: cfg80211: initialize BSS nodes after failed rehash
Date: Wed, 16 Dec 2026 15:52:57 +0100
Message-ID: <20261216145324.313165343@linuxfoundation.org>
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
@@ -1680,8 +1680,9 @@ static void cfg80211_rehash_bss(struct c
 	lockdep_assert_held(&rdev->bss_lock);
 
 	rb_erase(&bss->rbn, &rdev->bss_tree);
+	RB_CLEAR_NODE(&bss->rbn);
 	if (!rb_insert_bss(rdev, bss)) {
-		list_del(&bss->list);
+		list_del_init(&bss->list);
 		if (!list_empty(&bss->hidden_list))
 			list_del_init(&bss->hidden_list);
 		if (!list_empty(&bss->pub.nontrans_list))


