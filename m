Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440530;
	b=iGxiR3cVkCuTReLwq7mbTVJo6czVDGB302CKABlUZwhZU2S72b+qllvVWyCxXEeuC59Z
	 6cMm0otDxD9vYw6fzklrgWgubUy42tRbuftF5d5GIrWohr0Qyy/AAiKQrclFCuIKwKrQd
	 /6enoxzMFHDwXeZFygkus6wGD4h4G+q4dmIeALvu2c2McFqrW3pGlfNr0eLmMsxkl/T8u
	 qMSLCci4g5rWiBOIp8tBl4/YvuAgAM+Xp6VMIXU1sPwiw9a6Rp6RdsWVmgVrJ/my7/FGj
	 Cf2Zeqnt1GL4gp7668WVbkKOAz3c+t7YnsJkxCioql1xR5qO17dyouo/VLRz/aoyQJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fy/SNiMRwkqdUIBOEIOKMV2t6WIGYC6R/OhwSi1WxG4=;
	b=0gVXbEsQRGfBMTrg/Izg7awvzpXwp0cOrORA7pFuGMfy3AkP33iY15FzP1FRZRK9qfAW
	 dkMXIdH2GJKzRq4HxuFv1gbk4U0hWqAv+XqZU1qZvQkLHz0F9CeIZMwkjKW2FeQ3u+xGQ
	 oyYi3CVAtT31Juq6xBKw2J7Lh3vYjOAh7fmqJS4/UYSG+SwIc1+LyKSa/QKcKIkMPH8WP
	 ZfJqNZWpeC1rnsUEOOetcmEglUv5l+u5nW+EGtHOg3VQinmTxW6+5v473Yafa0nAwS83N
	 0KpN35ffAp6HXoVPi4yOnT3t1yQj+mpRPwSyOw58RKE2Gmdv2Pxk0NVP/wWJIZotVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yrf2O+QN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26020606A31D;
	Wed, 16 Dec 2026 17:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yrf2O+QN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9B21F00936;
	Wed, 16 Dec 2026 17:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440530;
	bh=Fy/SNiMRwkqdUIBOEIOKMV2t6WIGYC6R/OhwSi1WxG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yrf2O+QNaLC2demDsh4x/ALki4NS2O7yfErfRpVILRcDELRKOxJwzop+BUODJPv9Z
	 eBYVHUEBQANahRWoi97ASSCce6JeONeZR0iPcD+NQ9gwVUjyvHH6vnJTqNgY2lYFhP
	 qPt/bfiUHWp9vnnUqyDAcWMM5k64TfdvfQI9gSNo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Burton <jamesburton@meta.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 063/747] af_unix: Unify scc_index when finalising SCC in __unix_walk_scc().
Date: Wed, 16 Dec 2026 15:42:13 +0100
Message-ID: <20261216145307.345364461@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

commit 4a4263dfeabad72f95e8ab6e15146861fa4144dd upstream.

Commit bfdb01283ee8 ("af_unix: Assign a unique index to SCC.")
changed Tarjan's algorithm to update lowlink with lowlink,
which is called lowpoint (unix_vertex.scc_index).

unix_vertex_dead() assumes all vertices in an SCC share the same
lowpoint, but this is not always true if an SCC has two or more
back edges, depending on the order of DFS.

For example, the graph below has two back edges from B to A
and from C to B.

  A --> B --> C
  ^    | ^    |
  `----' `----'

If DFS walks through A -> B -> C -> B (-> C -> B) -> A (-> B -> A),
each index and scc_index will be updated as follows.

  A --> B --> C    C = (3, 3)  (index, scc_index)
                   B = (2, 2)
                   A = (1, 1)

  A ... B ... C    C = (3, 2)<-.
         ^    |    B = (2, 2) -'
         `----'    A = (1, 1)

  A ... B ... C    C = (3, 2)
  ^    | .    .    B = (2, 1)<-.
  `----'  ....     A = (1, 1) -'

Then, unix_vertex_dead() thinks that B is passed to another
SCC with scc_index 2, and the SCC is not garbage-collected.

This does not happen if DFS walks in a different order below
or starts from B.

    1      3
  A --> B --> C
  ^    | ^    |
  `----' `----'
     2      4

Let's unify scc_index across the SCC when finalising it.

Note that updating v->index was previously done in unix_scc_dead(),
when called from __unix_walk_scc(), just to save one loop.  Since
__unix_walk_scc() now iterates over the SCC anyway, the update is
moved back to __unix_walk_scc() and 'fast' argument is dropped.

Fixes: 4090fa373f0e ("af_unix: Replace garbage collection algorithm.")
Reported-by: James Burton <jamesburton@meta.com>
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20260912030852.1467872-2-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.12.y: retain unix_graph_maybe_cyclic fast path ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
[ sashal: Adjusted context for the u64 GC vertex indexes on this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/unix/garbage.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/net/unix/garbage.c b/net/unix/garbage.c
index 229c77f0b7e1a..ad12968eb16a3 100644
--- a/net/unix/garbage.c
+++ b/net/unix/garbage.c
@@ -359,7 +359,7 @@ static bool unix_vertex_dead(struct unix_vertex *vertex)
 static LIST_HEAD(unix_visited_vertices);
 static u64 unix_vertex_grouped_index = UNIX_VERTEX_INDEX_MARK2;
 
-static bool unix_scc_dead(struct list_head *scc, bool fast)
+static bool unix_scc_dead(struct list_head *scc)
 {
 	struct unix_vertex *vertex;
 	bool scc_dead = true;
@@ -371,10 +371,6 @@ static bool unix_scc_dead(struct list_head *scc, bool fast)
 		/* Don't restart DFS from this vertex. */
 		list_move_tail(&vertex->entry, &unix_visited_vertices);
 
-		/* Mark vertex as off-stack for __unix_walk_scc(). */
-		if (!fast)
-			vertex->index = unix_vertex_grouped_index;
-
 		if (scc_dead)
 			scc_dead = unix_vertex_dead(vertex);
 	}
@@ -504,6 +500,7 @@ static void __unix_walk_scc(struct unix_vertex *vertex, u64 *last_index,
 	}
 
 	if (vertex->index == vertex->scc_index) {
+		struct unix_vertex *v;
 		struct list_head scc;
 
 		/* SCC finalised.
@@ -513,7 +510,13 @@ static void __unix_walk_scc(struct unix_vertex *vertex, u64 *last_index,
 		 */
 		__list_cut_position(&scc, &vertex_stack, &vertex->scc_entry);
 
-		if (unix_scc_dead(&scc, false)) {
+		list_for_each_entry_reverse(v, &scc, scc_entry) {
+			/* Mark vertex as off-stack and assign a unique ID. */
+			v->index = unix_vertex_grouped_index;
+			v->scc_index = vertex->scc_index;
+		}
+
+		if (unix_scc_dead(&scc)) {
 			unix_collect_skb(&scc, hitlist);
 		} else {
 			if (unix_vertex_max_scc_index < vertex->scc_index)
@@ -565,7 +568,7 @@ static void unix_walk_scc_fast(struct sk_buff_head *hitlist)
 		vertex = list_first_entry(&unix_unvisited_vertices, typeof(*vertex), entry);
 		list_add(&scc, &vertex->scc_entry);
 
-		if (unix_scc_dead(&scc, true))
+		if (unix_scc_dead(&scc))
 			unix_collect_skb(&scc, hitlist);
 		else if (!unix_graph_maybe_cyclic)
 			unix_graph_maybe_cyclic = unix_scc_cyclic(&scc);
-- 
2.53.0



