Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869183;
	b=W9jgfLxEl7o9mMgf3HiF24LimsKhtps0l9AQG1lXrdBwN1ORIMvV3zIwnRcaXavB77Rp
	 +/12IJSbFu4qTWShLMXSqIGftvMNt1ASbme9y7B6ZvuYQ2Gl/Xkc5rRe+GP5+gfI11E35
	 skac06e014vBt0lSwkLoocBk19o0BRqmdDuU8pV11P24V+l4fnn18JLrmEgyoMVUwZsaN
	 GF/Xj3epltw/FmQXWga9D86CthrLkfic8+m3OVeo6WBpZRqxXFXj+I8K0pvyZV5fe/fob
	 uAn2wEjGuWeKywqOvxers5tU9kZ9PhUpzHFiEOHVYTA9jdnbVI88cjyIJKDZangV+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=evDoCOzuwgABCJ+Tcbu/7mVlTzHYu7xJbC9n8hcY0F4=;
	b=VzruUtKrO7AqEe82IuDeYuqc2SThex0jS9SRFGncAvM7ZdwYvQQQpDy8jIQaERI/YmYF
	 Srdy0Z8cwLgV0lYh8ZotMJlObYEKWXtr7t8IbE2eRFWrF0fgPhfUvmRYzfBidTQpAkJ7j
	 YogJmgZvoo6OXAknlK6MC40uo/EN5sW0mrwxBw8DzBCJjLrxcxeqX6Z/nMGa1XkkuB8jL
	 zL7TZL0ki2yAHUt08qNOZtVtUGNHPs4iCrXumRLkDUvflCxPjSdcaS5lfBd3JhGc/rfmZ
	 939ZbTejcsecgskucGvTjboIhPkgo7iA2zf6Mt8N7IULWxfUL4A1YsXSVQ2iZbH+Euw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i+NqPfLe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC8D606A33A;
	Mon, 21 Dec 2026 16:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i+NqPfLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CCE01F000D9;
	Mon, 21 Dec 2026 16:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869183;
	bh=evDoCOzuwgABCJ+Tcbu/7mVlTzHYu7xJbC9n8hcY0F4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+NqPfLeoVZyjQdJOvjJmWtNKUgMjek6sxBolsx4wNTZ5Ki0nBfzeoO4g501RLyel
	 HArHF2Nt8xdi55CG8HpUUDInZhUyfWPDRN01omoWoWBbfAc2JPfpDy6C1B1WZ7e12m
	 g4CyBRnr1X6atWjbSAkojAL4G6+j7pjqnEQIIiug=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@bacik.io>,
	Tejun Heo <tj@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 295/359] kernfs: deactivate a new node before publishing its id
Date: Mon, 21 Dec 2026 16:53:15 +0100
Message-ID: <20261221155112.896333695@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Josef Bacik <josef@bacik.io>

[ Upstream commit 868e8aec9a0658d8f0e466a81bddfdc5ea4aafa0 ]

kernfs_find_and_get_node_by_id() can return a node that is still being
initialized, although it must fail for one that was never activated.

Commit c25491747b21 ("kernfs: Add KERNFS_REMOVING flags") made it test
kn->active instead of KERNFS_ACTIVATED. The flag is clear in a zeroed
node, but an active count of zero reads as active, and
__kernfs_new_node() only sets KN_DEACTIVATED_BIAS after the node is in
the idr and has its reference count.

Fix by setting kn->active before the node is added to the idr.

Fixes: c25491747b21 ("kernfs: Add KERNFS_REMOVING flags")
Signed-off-by: Josef Bacik <josef@bacik.io>
Link: https://patch.msgid.link/20261202-b4-kernfs-new-node-v1-1-25b4eb0468a2@bacik.io
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/kernfs/dir.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 9ed8b326708b0..cfc95009b0717 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -666,6 +666,9 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	if (!kn)
 		goto err_out1;
 
+	/* must be set before the idr publishes @kn to lookups by id */
+	atomic_set(&kn->active, KN_DEACTIVATED_BIAS);
+
 	idr_preload(GFP_KERNEL);
 	spin_lock(&root->kernfs_idr_lock);
 	ret = idr_alloc_cyclic(&root->ino_idr, kn, 1, 0, GFP_ATOMIC);
@@ -681,7 +684,6 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	kn->id = (u64)id_highbits << 32 | ret;
 
 	atomic_set(&kn->count, 1);
-	atomic_set(&kn->active, KN_DEACTIVATED_BIAS);
 	RB_CLEAR_NODE(&kn->rb);
 
 	rcu_assign_pointer(kn->name, name);
-- 
2.53.0



