Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917018;
	b=FoxzUWVnV186vanUHHxkGt6nY4tOrwXtn6ZMrl0VhhZU9sZoocdkF3NgRNGClH4hZmrH
	 tNKOMWEIsIgdyOm1N8ukasl8ekmZu4EdpqgXhMCIyaQ5EcpKNxYCVT1lYS3XzO4omEr2V
	 gp3C5JlzGHbCXH43UwEfJ4iysJMb3yzPVDY5tOEcQ7e5/HwBL7kPu19sUCzDRJrb/Fplp
	 c4wXEG/2oDUHQ4NLFE29bM3J/4ynHZE2f0V0DCXjXauXpwtGQSJo5LrFoM+cIqbboFLfs
	 hzQPCo9p60RChqu1g3yKiWv1r0Cb0CGh7VrKkcWv3BiOCQYskjyZTCUGnuiFOFWf9Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TUwgvDm9AydgmPR+BHatUkKkZ0IvIYUu2W0stOH2L2g=;
	b=LsHRDWLWaKpTejIRWt2ButBHXPq9bOe4fh1/GIxT2/hRnIjS4S1mbIE3rR5vrLKhiugt
	 DnRJe8Tit5D7JiuqNslkEEsbvbIYxmJ+LlppzFCBJ39s5vD0JjpvEYmt27Ok2NyKyQB/H
	 hPAAt+LSjV3hi3z5gAdw/+GGU4NT0gakjS6/CqJttxdeYbwsKo3+F5NAn47ZP/D9nQavU
	 /9raO0jNXAcawYfGBAl7fSIKfxZ0ZEXTDMWwnEegJ41nERAXBJ5ksTmxR8/N71B/AG4Pk
	 SHgATQ9mCXP1+b+43/qPTxuRRd1InQpcgcpinm/nyqCQeaVBnOBP9JT57s0VcyqHlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BehJOA1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C29606A31A;
	Thu, 10 Dec 2026 15:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BehJOA1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35D831F00936;
	Thu, 10 Dec 2026 15:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917018;
	bh=TUwgvDm9AydgmPR+BHatUkKkZ0IvIYUu2W0stOH2L2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BehJOA1vb2YhNsuAJqWvo2cpgp66ZgwQUSc6178qkqNZ++9NroCdj5RVAWdAzVjqy
	 DjqPXG9+CT9XjaFxZ/mRwL3Bi1+Vol43tmjwGdcVq+1SgxzFxuUioIFDoZ74vvxq44
	 VnezBSrz8n9xIO2KBVl0PlWsZHC3H+H6bbQf6b5s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.1 081/443] bootconfig: Fix xbc_node_compose_key_after() for value nodes
Date: Thu, 10 Dec 2026 14:34:44 +0100
Message-ID: <20261210134022.125915512@linuxfoundation.org>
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
@@ -297,12 +297,12 @@ int __init xbc_node_compose_key_after(st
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


