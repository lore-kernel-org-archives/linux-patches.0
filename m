Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911841;
	b=ea0nDAzlLHNMPe900dWB/MPEQdktQsdTbi8zKW9nHIDBk6banrvlPqM/f+800lChjvBZ
	 +0h4BJtv6iPrdzPpoFopoRhbmK2X0LlJmktPpyRqdNtq1PiGOWOmAg0cwN4OtBC7wlRN0
	 E4kn11dZO+4gClKwSw55CqlOtXkvVIZJHw+kFBFuZErjV9cKchap07nKYUSnktZoJ1cC3
	 nuZ74OXy6dbq8FlWCxngQGEB1dFCtLdAxFO6BBUepXO1UOSiUj2wEid35hcpskK1f83Z3
	 7uPLn5NnaUji6TAXvcJZsU4uogDybSDDshbr79g5OVx7JXRUpAU/eS4W6NMPIp+YsTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fXreEy17E08NG2a/kEEjS/RynVsuBZB7yn8fr7Zhq78=;
	b=kQURfdf/tzu/JNkKqT4ZNoKXPCHA8PjqKdTO3GVfm7GGv5XWTHDv7B4r0PCgSHMgDP+U
	 K//6++3yGGP/DkJbzzbD+LkwBM1g1saTtIfaxalaBpP1ZhSlMVHBbOyZs6qQN8gANDHuX
	 0Tam570o05MJ9Xu4hTy72EMOzA+BCcRmWS4ZrjyWGkQHZZX2BPVRPFQjVSLyPGMlMLcr1
	 XnEUE/V/CtjjWFh+zzT/2jEpZwOzRlZZnJ8DSWjuSRvDCsr2NwI18eIHxHhqKGE2iTsHX
	 OhGM/zPUw/O8fCxXqJyt+EeigquE8azjvDw/cYGFSF0htqul4trl7v9ogmDa/69PxIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OdkX0Yby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99748606A325;
	Thu, 10 Dec 2026 14:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OdkX0Yby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE82B1F00A04;
	Thu, 10 Dec 2026 14:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911841;
	bh=fXreEy17E08NG2a/kEEjS/RynVsuBZB7yn8fr7Zhq78=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OdkX0Yby/8OZYaY+GIFVAxX7N9aDzkyEzmKTQGi7vtzMllwncXDesmQCpbUgZokw8
	 zdPniK+ZQdxRf0uyIukR/BOg/2ofguTiFDynSCvOedB3HwKe5+7CQMDLWSDvraZYZ2
	 4eCjwydFqrRXQt3bwYK1u4AGWraa1aFU5yX2xC2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.18 064/588] bootconfig: Fix xbc_node_compose_key_after() for value nodes
Date: Thu, 10 Dec 2026 14:32:16 +0100
Message-ID: <20261210134033.687781322@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


