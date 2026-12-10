Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914761;
	b=L/t+CoFdlaVqdO2k0W+VqMf34o41u7v3aAmcm/ygu3oBS4ioem/c8a+87wtzDONJlkON
	 +Kifwhn+COTMUC8HilKOgyRDHTeZOm7GAbl57xI8NhMiIlN0mtEk9YZyV249IwP0AOO1X
	 1+1q4TuPM7Hd8sdF8LdzRgQebL+CNDRupdZlHXnqH6a/bb2E9eDFfm91SA4Z0tNpuOFMi
	 JdzL6to3HTANgpvXgBNinO7d5aeSybNaYRxOdl4YbmmRT59hIk5lFko5eUdXcg3FfYASt
	 olOvFvo3BFhqkgSqzm3Xh92wGW69aJoha/fXdxbl+CX7dSuWrpb6WXcups061ef+F6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914761;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o3OHjWiG16zkrjIhMgvn7Wwr+Urc37qzYM7kCaq4EQc=;
	b=w7qb9xMbMYtiC74HiBy6Eapy7UoOExdN3W3fJQsWH2rUm+E1EqZVxArlABR/NDdaawr3
	 QRCDuEUkvouyRKaM3KkBEQnnSk9XuJc2RV867kE1/pzhFrqjEiRrA5TqymmoKg7e73ndT
	 D3JTbEnMzRPZRTyN6yiWs1yBlneX0LbVA4tQAenqkTSVs1qISKT8REbOy+1RTE+uotUhl
	 hTvjfLv9Tpe1sxGQLR0wFpdhkfV7uuIQJi3DBBkxHrJoP0eCATC49gkefbjvj71nGHz5m
	 tUKELQc1GCNMkDwyReUIyEqFgl8DGBsOxy4/BnDkW7bWGGi49BmgKdNww0GGDbrvd2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EAlkNQMo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37793606A32F;
	Thu, 10 Dec 2026 14:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EAlkNQMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E3D1F00A13;
	Thu, 10 Dec 2026 14:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914761;
	bh=o3OHjWiG16zkrjIhMgvn7Wwr+Urc37qzYM7kCaq4EQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EAlkNQMoT5tt9DwKMS8xCtRO7DcUqWrgA4Krj2MAq08V8W37sZvHuL5B/XsIH3vb1
	 V5dzUKWwW4np4Sel71Wp472qNgZxa93iAfdqNWNqjhOMXTB0+zI+VGEPqYqCwQ0wOy
	 uMk2tSd+r5DGJyLjSbfaMV8VqrpATKTExFpRz9DA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lim Chanyoun <onleaf322@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 382/592] af_unix: Convert unsigned long to u64 for GC.
Date: Thu, 10 Dec 2026 14:37:33 +0100
Message-ID: <20261210134042.012143343@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit d5f898d4c47217ce42506698a3a98741393217b7 ]

Lim Chanyoun reported that unix_vertex_max_scc_index could
wrap around on 32-bit kernels, which confuses GC into purging
a live socket receive queue.

I apparently designed GC with u64 in mind to avoid wraparound. [0]

Let's make it true on 32-bit kernels.

Note that unix_vertex.{out_degree,index} are converted for
consistency; they are bounded by the number of allocated
objects and do not exceed UINT_MAX on 32-bit kernels.

Fixes: 4090fa373f0e ("af_unix: Replace garbage collection algorithm.")
Link: https://lore.kernel.org/netdev/20240228030508.31297-1-kuniyu@amazon.com/ #[0]
Reported-by: Lim Chanyoun <onleaf322@gmail.com>
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261104082058.452188-1-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Updated struct unix_vertex in its header and omitted the cyclic SCC counter changes because cycle tracking uses a boolean. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/af_unix.h |  6 +++---
 net/unix/garbage.c    | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/net/af_unix.h b/include/net/af_unix.h
index 8cacc5290d8bb..f4aa7506d67dd 100644
--- a/include/net/af_unix.h
+++ b/include/net/af_unix.h
@@ -31,9 +31,9 @@ struct unix_vertex {
 	struct list_head edges;
 	struct list_head entry;
 	struct list_head scc_entry;
-	unsigned long out_degree;
-	unsigned long index;
-	unsigned long scc_index;
+	u64 out_degree;
+	u64 index;
+	u64 scc_index;
 };
 
 struct unix_edge {
diff --git a/net/unix/garbage.c b/net/unix/garbage.c
index 9c1afd8507c57..229c77f0b7e1a 100644
--- a/net/unix/garbage.c
+++ b/net/unix/garbage.c
@@ -135,8 +135,8 @@ enum unix_vertex_index {
 	UNIX_VERTEX_INDEX_START,
 };
 
-static unsigned long unix_vertex_unvisited_index = UNIX_VERTEX_INDEX_MARK1;
-static unsigned long unix_vertex_max_scc_index = UNIX_VERTEX_INDEX_START;
+static u64 unix_vertex_unvisited_index = UNIX_VERTEX_INDEX_MARK1;
+static u64 unix_vertex_max_scc_index = UNIX_VERTEX_INDEX_START;
 
 static void unix_add_edge(struct scm_fp_list *fpl, struct unix_edge *edge)
 {
@@ -357,7 +357,7 @@ static bool unix_vertex_dead(struct unix_vertex *vertex)
 }
 
 static LIST_HEAD(unix_visited_vertices);
-static unsigned long unix_vertex_grouped_index = UNIX_VERTEX_INDEX_MARK2;
+static u64 unix_vertex_grouped_index = UNIX_VERTEX_INDEX_MARK2;
 
 static bool unix_scc_dead(struct list_head *scc, bool fast)
 {
@@ -439,7 +439,7 @@ static bool unix_scc_cyclic(struct list_head *scc)
 	return false;
 }
 
-static void __unix_walk_scc(struct unix_vertex *vertex, unsigned long *last_index,
+static void __unix_walk_scc(struct unix_vertex *vertex, u64 *last_index,
 			    struct sk_buff_head *hitlist)
 {
 	LIST_HEAD(vertex_stack);
@@ -533,7 +533,7 @@ static void __unix_walk_scc(struct unix_vertex *vertex, unsigned long *last_inde
 
 static void unix_walk_scc(struct sk_buff_head *hitlist)
 {
-	unsigned long last_index = UNIX_VERTEX_INDEX_START;
+	u64 last_index = UNIX_VERTEX_INDEX_START;
 
 	unix_graph_maybe_cyclic = false;
 	unix_vertex_max_scc_index = UNIX_VERTEX_INDEX_START;
-- 
2.53.0



