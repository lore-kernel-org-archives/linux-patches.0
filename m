Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913979;
	b=qWHI4ciasiLnH+XkxlA7za++DD9XJhHSLQNZ4i15IIutyOjdkAEFFpmjNFQHOWNctxYt
	 L95KvDQB9ahRfSdtgmYgs4QZLt7uhSf/Oqzz6pLpEZtCB2hUq/7I5Fa+soaMyQeMO7CyU
	 GKxGd3R9TWa+d1MU0dHcV6Xrbm+Od83qV9FoCgoSHD+FrJhBwVq2dUKO8jfk66LsPiWen
	 ZKF/j0Vj+W8g9iG0J8jjVTiCZ0MjksDLC3fHloZeAI4p9PVqXp8wYsxkS5kFhtSIIv1pG
	 lQJ0CDNHzEWBtf8xgjG6KaLEbGulR5AMCFgz7cPWcWWqmE0LobFUjHMeq9Bh8ddjfDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fH3h36G0BeWjfAF52Hd0Ve07JrwzSHvJtsggwDPJAyc=;
	b=5hvmEobIF/d+LUZ0vfQBR2eVHg15gTzFv9Z/6VClWcUadAnJcypIjwqYOBrHNLvSQLLj
	 rwRU039/qmUILD4CWKT0FLjJdihcwRQczcL5182eLYOijdswwlsYtmgDvVbvkZFBExBp3
	 zVO40QoGOqSIKf1yDrXTu62OsY1taV9BxLgKdb+XtRqLhDOxGK4daTSWUHKbl/bw+/D6A
	 q4JSrUmCtaTBgQ/OdZEjmqIoImGKZsqnbRgglBnm3XOvisz4l+NV7CM3oNhhd0JmbRlri
	 Qv7c4L6HsNK0z2NYgZTOvaJe7MIVAWi+nWJ9pIX9omkBAw1kPQ2Ls41oBft8wB6UjiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FPFOdhNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD99A606A31A;
	Thu, 10 Dec 2026 14:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FPFOdhNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C711F0092B;
	Thu, 10 Dec 2026 14:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913979;
	bh=fH3h36G0BeWjfAF52Hd0Ve07JrwzSHvJtsggwDPJAyc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPFOdhNFd8cowOdO50aG5MlmEIFc/otAH6FKSzR96+2FemirvoHOkaD/VGNvDL5j5
	 ikvhe941JDNKkOyTnUHt5ZPfGRw/UJkZbdJxCSV5ipbssyJb4wWOeltycjew59nBj2
	 5+3fzZdzDhCUf4qask6du/Z5Dt4reF5WO/7MYV10=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pedro Falcato <pfalcato@suse.de>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 097/592] testing/radix-tree/maple: Hack around kfree_rcu not existing
Date: Thu, 10 Dec 2026 14:32:48 +0100
Message-ID: <20261210134034.857287024@linuxfoundation.org>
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

From: Liam R. Howlett <Liam.Howlett@oracle.com>

[ Upstream commit 551a6e757a95c23cd808533ef96e083d2a858ba0 ]

liburcu doesn't have kfree_rcu (or anything similar). Despite that, we
can hack around it in a trivial fashion, by adding a wrapper.

The wrapper only works for maple_nodes because we cannot get the
kmem_cache pointer any other way in the test code.

Link: https://lore.kernel.org/all/20250812162124.59417-1-pfalcato@suse.de/
Suggested-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: Liam R. Howlett <Liam.Howlett@oracle.com>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Vlastimil Babka <vbabka@suse.cz>
Stable-dep-of: f51d35b81fb5 ("maple_tree: update internal warning and bug_on code")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/shared/maple-shared.h | 11 +++++++++++
 tools/testing/shared/maple-shim.c   |  6 ++++++
 2 files changed, 17 insertions(+)

diff --git a/tools/testing/shared/maple-shared.h b/tools/testing/shared/maple-shared.h
index dc4d30f3860b9..2a1e9a8594a28 100644
--- a/tools/testing/shared/maple-shared.h
+++ b/tools/testing/shared/maple-shared.h
@@ -10,4 +10,15 @@
 #include <time.h>
 #include "linux/init.h"
 
+void maple_rcu_cb(struct rcu_head *head);
+#define rcu_cb		maple_rcu_cb
+
+#define kfree_rcu(_struct, _memb)		\
+do {                                            \
+    typeof(_struct) _p_struct = (_struct);      \
+                                                \
+    call_rcu(&((_p_struct)->_memb), rcu_cb);    \
+} while(0);
+
+
 #endif /* __MAPLE_SHARED_H__ */
diff --git a/tools/testing/shared/maple-shim.c b/tools/testing/shared/maple-shim.c
index 640df76f483e0..586194e50414c 100644
--- a/tools/testing/shared/maple-shim.c
+++ b/tools/testing/shared/maple-shim.c
@@ -5,3 +5,9 @@
 #include "maple-shared.h"
 
 #include "../../../lib/maple_tree.c"
+
+void maple_rcu_cb(struct rcu_head *head) {
+	struct maple_node *node = container_of(head, struct maple_node, rcu);
+
+	kmem_cache_free(maple_node_cache, node);
+}
-- 
2.53.0



