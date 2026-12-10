Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914043;
	b=QjZfeln7QerBHJFe01aomds2CKsR83hVYdUQoOkuZDklz7O8CNSnZtvA6S4lTLv5MwlA
	 VflxGu9dIXj3UguENi6U9M5m6xmf/0Dw8/D4QD9//FANhG7IA2qBTiXSiZtCLrzENyFGW
	 BLRkW6aj26IzjeazIGYLUgb5qFN6IdOUqajVxhT2dmUb3C30hlMG1eW9Um1obMlPGwjMr
	 vdIFGikpe/Db1Pq9LnTpzUokFLAfRmgpkfwo7HLLC25ORdQ35garkFP+M4arW6QqHpjcf
	 qgR2OgkTImAQs0/oOmJ0Jjh5A6GTS+7qKq/dn9f+0OSjOdhEaWKq0mE3nIGVIc4Wnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UCHfwHrKxX3U3b3Rjgc8XFOFiHrvm04uipMTHt2DvGE=;
	b=PglSezEFUCHNZa88NhwTLOGYjuq0QPYAfMi7GwUkKnyJdOIa4QYogDNJdvsxp+xkbD41
	 kGb6YW3zbHgRXcSdcmrbkUUhAnWyGwTVZNDNM1ZnKR5nNtfnZ5PjPEyADh/jNjsP0hIms
	 gIYkHhtLbHXVqiGk+8IGL/mJ8/ty/d48f08PfrD8FeMePAuItxRTednkLxvEto43dEVOm
	 9I4rhiM9flTq1IcHD35Z7WZc9PMWFMefVNcXK7QieHa4paRUBP7WXJVJBvm5YDe0FGkHJ
	 IIruAM2RRiTRxcdPWKRRJ+BUUHcjRThxy9lKpc4P9BbQe0sa0m7yUw2aLM5Bg6Haj0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L2Yw0zu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5834D606A327;
	Thu, 10 Dec 2026 14:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L2Yw0zu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75761F0092B;
	Thu, 10 Dec 2026 14:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914043;
	bh=UCHfwHrKxX3U3b3Rjgc8XFOFiHrvm04uipMTHt2DvGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L2Yw0zu9v4QgFuEDV9N4Gb84TWg9OfqLQveegD63XVIC8OtfJG211qZmGDqej5YuH
	 o7T0fGtQV44uL/3ReRHQ8y1mIltwVmM8GUSCQrjd6D/973peEoDgwnq84pKlici4ez
	 sqnGaJM/6Uj2Xx2RlD6PQa2Sh/qQP2qN3Fo9c6+g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.12 126/592] bootconfig: Fix xbc_node_compose_key_after() for value nodes
Date: Thu, 10 Dec 2026 14:33:17 +0100
Message-ID: <20261210134035.634313415@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 2913c7c94b786a7193faf67390a305895b8180ee upstream.

Fix two issues in xbc_node_compose_key_after() when @node is a value node:

1. Since array values are chained via the child pointer in
   xbc_parse_array(), the 2nd and subsequent value nodes of an array have
   the preceding value node as their parent rather than the owning key
   node. Climbing only one parent (if (xbc_node_is_value(node))) caused
   preceding array value strings to be included in the composed key
   (e.g. "foo.bar.val1" instead of "foo.bar").

2. Checking `if (!node || node == root)` before climbing to the owning
   key node allowed a value node belonging to the subtree @root key node
   itself (e.g. `foo = "val"` with `@root = xbc_find_node("foo")`) to
   pass the check, climb to @root, skip the key-collection loop
   (depth == 0), and return 0 without writing anything (not even a NUL
   terminator) to @buf.

Climb parent pointers in a loop while the node is a value node, and
perform the `if (!node || node == root)` check afterward.

Link: https://lore.kernel.org/all/179530930140.109991.1418783350874051238.stgit@devnote2/

Fixes: ca24306d83a1 ("bootconfig: Change array value to use child node")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 lib/bootconfig.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -295,12 +295,12 @@ int __init xbc_node_compose_key_after(st
 	uint16_t keys[XBC_DEPTH_MAX];
 	int depth = 0, ret = 0, total = 0;
 
+	while (node && xbc_node_is_value(node))
+		node = xbc_node_get_parent(node);
+
 	if (!node || node == root)
 		return -EINVAL;
 
-	if (xbc_node_is_value(node))
-		node = xbc_node_get_parent(node);
-
 	while (node && node != root) {
 		if (depth == XBC_DEPTH_MAX)
 			return -ERANGE;


