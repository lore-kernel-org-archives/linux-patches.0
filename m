Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917512;
	b=kEv3G7Gbo42hG1LDKpt3buwuh9SrhdGlgcpVUR2JqhFFKLMMdUCNGg5Val8tiK3aYd9S
	 L9c4sDIRzhdIlmTawUntDQFf5hOjJvxTOyJtEWoM7mDEYRD1OJ8lyFirSRD9TC+rPFheq
	 SqmTNyTyjoAFiFHtoqPFWbOfD0X2icaxTZu24dcwsCIVUWvr5Wk3dR1fMPeTz8viX/hRG
	 KGZ3t1QAzTN4Q8ySJ/npUU4C3ra31USxF8LTkuUpkwd674c40PyPu00XbWGs4oPN0UBMT
	 y+RWhP+wbaqH+jGxXo4uxmZoweWSDuIGyU+lxDfEecqbsJLAWgBLrb0SNW/TmyULbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OFoH33lRc6eDyFqXPFW/WePrkXUD//4SYYRVpownoCQ=;
	b=UGWVDyH9gWyr6JGJLCyivtvooNkyT3p95lZoXQglkuD+/IzqleR9vMWFmS+Evw8RYxoz
	 urgHaSQUL9J3MZ1+VqNyuevNjx1b9hUTfcrPyLdnqoM1NiufUBG1BTPP6Yhgp1V4jPY/b
	 WY0tvAwz7LZjaEocyPLRNLNY/LSaWuLGce2b/L1KKlxLORc61nljG450Iwm1QawiFAepQ
	 PI6NP5iGCkl8/nUrTBY99tA5AB+cTiZNBmncmuO0RQMZYJnscCafbaD/IkvLzrcQVe9ZB
	 YN16wFz+IuD1lY0zmrvn85W4lN4LjeoYbkF+lLljP+25CALSLvXbpXbGVSPNfVKOXXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=03v+dd2Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE6D606A32D;
	Thu, 10 Dec 2026 15:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=03v+dd2Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81941F00936;
	Thu, 10 Dec 2026 15:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917512;
	bh=OFoH33lRc6eDyFqXPFW/WePrkXUD//4SYYRVpownoCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=03v+dd2Zi298zn29f/ctW45+FW+CNziGr/VrVaeAD7hWBUCaJzC9X6eZx1lblw0Iq
	 4VhuJeiZgjENpu2KXejhRaih7QWBfErjhgEBfKep9Zx9eqBtWD93t48U3LXWONsItz
	 6HhQgBwoh7izhGxHeeMJjCEtl8t5NNejXKcCwIRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lim Chanyoun <onleaf322@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 256/443] af_unix: Convert unsigned long to u64 for GC.
Date: Thu, 10 Dec 2026 14:37:39 +0100
Message-ID: <20261210134026.923892190@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Moved the unix_vertex struct field changes into the header where this tree defines it, and dropped the cyclic_sccs hunks since the older GC code lacks that bookkeeping. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/af_unix.h |  6 +++---
 net/unix/garbage.c    | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/net/af_unix.h b/include/net/af_unix.h
index 339d41d9a5867..6a9c3981426d1 100644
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



