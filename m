Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389616;
	b=fIZvHxJ7uo/3vJg/ih4jNKJMRDjfw6r63R0Rgt8d7BiBOc/CFkN/oz2VJs3iLrc7Uzb6
	 4zuo6zuKdgT17Uqf9xHF9OH7AZTvhRHzh3P4AGzvp86LuZkVsIWC75xS4wTHqC+ZKQIwJ
	 6OylfM8i+rFNepgnRazGn1Uf/OYlOz2w++MBQo3qB3iqxVq3leaLp1S5xzcMs191SHr8I
	 RuWjKSEpXtXodHt0Icbz7BJ+OXWp/CNBotqmK+GQkJ4fL8d0bMgUvcPgq8NtbQOunhQNf
	 5e7NEMkML3yZNLYhRIHtuCYJafjSSBbadf/RFZNZGWnJf0xGzyKojAis9vhtNZwBZzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsskHlXG+RnY9Tut17k8S6r4vIbtw+FGzJb6p1GNyos=;
	b=hf4rcQBiomqFrBJU3JnfmnetxX6vGBbqVXWv9i3QL9WnvQEHISMWaSEwg7xgeQBtwH4t
	 5iUb9VEirRu9TdDeeJcXlxGqsKJErfsPgwiAQRCY17Iz1KqNQP97c9MYOquS3ylJoQ49f
	 JLTegyf7ukf/fZ6G5/vPoS7itOXnx2uTjq+AyhjsYIsZ4TAHBGFFblZ/v/E+cFVqGiYsw
	 OZ5UQqlvltZkUSw5DrFwv7QmYTb3HJb56lRArBZUSAJ1rFGEgTHD2WkuGes2a5mxmRLWC
	 L3Wdk0PjMbXidngb4+i1I+7dkh2UbQ9zhe03G/tVPobt2PSavc0XgUx/GaA+L9DwU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BVDx1eJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC92606A32F;
	Fri,  4 Dec 2026 13:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BVDx1eJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AABF31F000C2;
	Fri,  4 Dec 2026 13:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389616;
	bh=VsskHlXG+RnY9Tut17k8S6r4vIbtw+FGzJb6p1GNyos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BVDx1eJZZfg8/VKw8eP9ySTOXrPFniy4mP3qQo+C+1x/xjmnLYlzfDKd8vEd2SC4c
	 ZxcEr/FPase2Qhd8+cu4eVG5ODrV/+pkYd2Ja8QFZFSqUSkoMuuzkInfLoLP/1vuDU
	 ZJuEXsLGP79fuGmiPdIXWUv25TOfdfvzI/7Lama8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	NeilBrown <neilb@suse.de>,
	Chuck Lever <chuck.lever@oracle.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1021/1059] llist: add interface to check if a node is on a list.
Date: Fri,  4 Dec 2026 19:09:12 +0900
Message-ID: <20261204100710.420225242@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: NeilBrown <neilb@suse.de>

commit d6b3358a2813bb14791259a2227d9af1e7019ca0 upstream.

With list.h lists, it is easy to test if a node is on a list, providing
it was initialised and that it is removed with list_del_init().

This patch provides similar functionality for llist.h lists.

 init_llist_node()
marks a node as being not-on-any-list be setting the ->next pointer to
the node itself.
 llist_on_list()
tests if the node is on any list.
 llist_del_first_init()
remove the first element from a llist, and marks it as being off-list.

Signed-off-by: NeilBrown <neilb@suse.de>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/llist.h | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 85bda2d02d65b..dcb91e3bac1cc 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -73,6 +73,33 @@ static inline void init_llist_head(struct llist_head *list)
 	list->first = NULL;
 }
 
+/**
+ * init_llist_node - initialize lock-less list node
+ * @node:	the node to be initialised
+ *
+ * In cases where there is a need to test if a node is on
+ * a list or not, this initialises the node to clearly
+ * not be on any list.
+ */
+static inline void init_llist_node(struct llist_node *node)
+{
+	node->next = node;
+}
+
+/**
+ * llist_on_list - test if a lock-list list node is on a list
+ * @node:	the node to test
+ *
+ * When a node is on a list the ->next pointer will be NULL or
+ * some other node.  It can never point to itself.  We use that
+ * in init_llist_node() to record that a node is not on any list,
+ * and here to test whether it is on any list.
+ */
+static inline bool llist_on_list(const struct llist_node *node)
+{
+	return node->next != node;
+}
+
 /**
  * llist_entry - get the struct of this entry
  * @ptr:	the &struct llist_node pointer.
@@ -249,6 +276,21 @@ static inline struct llist_node *__llist_del_all(struct llist_head *head)
 
 extern struct llist_node *llist_del_first(struct llist_head *head);
 
+/**
+ * llist_del_first_init - delete first entry from lock-list and mark is as being off-list
+ * @head:	the head of lock-less list to delete from.
+ *
+ * This behave the same as llist_del_first() except that llist_init_node() is called
+ * on the returned node so that llist_on_list() will report false for the node.
+ */
+static inline struct llist_node *llist_del_first_init(struct llist_head *head)
+{
+	struct llist_node *n = llist_del_first(head);
+
+	if (n)
+		init_llist_node(n);
+	return n;
+}
 struct llist_node *llist_reverse_order(struct llist_node *head);
 
 #endif /* LLIST_H */
-- 
2.53.0



