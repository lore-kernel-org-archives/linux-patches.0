Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910248;
	b=YDSEGry3VZkJeaHUWj+nTAcekApY/4dS4z7LcL7YlvA7P7rUuM+1Yjrt4mV2+zAi+T68
	 iwQZUBQjSaiKj9HsaYPc//+uuwaGwg0GLJTEfvPYOdblzlZNern7J9mEmUzu75qhdH+Jw
	 5/ZiQv+8N59Cl0rI524MWGEdqPCIhJfu8cIZjXgndC9QZA7z6bo85RMzQH/atbZ2iyWj1
	 HenScHvd2lmCdI+6iVFxqD1d+1uQKXGjaHTDKCuZJpGZX3fdvvg5jaXkLOmlTCZkbUHB+
	 oeBeJos0ORrF7zgEa8XYDNZsyTUfD7JG8TZVUZA0POwmIaNaXkKmdrHIT5ubA07PsHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fp+IQkxL8A+wxt4niw150QwX1Rf5+9pBDXrp3389JA8=;
	b=cVMYWcxe0XBrQtFHgDfwDG5Mrbf9j79nphMDXtVaCXocv+EDGbehYu+nYzv+ElfWZrwN
	 wsNV6Calo/aSLvhakjigoLm8FbpDJCmw55gFGdBd7cxzvIrGwueGgpNGDjBrTSiJ5jZZ2
	 z8wrpm/C2NE+FumqMTKKSehmmTKlpvHLVj+jR3Oz0PXj7wNv3hvJcgsByJ5AjjXajqk6S
	 UvrDGuVaNDxvKHN40jbDniS2+Tc+n7Vp9aDsOBw2/EynRO9Kci8nxalQWo1bwOBVvJZA6
	 6UKz4fpx79LrL7FENK7O95O44iXyLlMpxPfDBfUO1RUdPmrP0GYQRf0r0nDZZDX/6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PGoeLpKK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D77606A325;
	Thu, 10 Dec 2026 13:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PGoeLpKK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F911F00936;
	Thu, 10 Dec 2026 13:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910248;
	bh=fp+IQkxL8A+wxt4niw150QwX1Rf5+9pBDXrp3389JA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PGoeLpKKXfN7W6/EVFkT5cQvpkc8nIqooP6Mib0XRpoWfDIJlcrghtL4ciuJOvIzX
	 sA1ouVkdcJ8WGib5AHorgNscCw3EnK52Ao1AmWwN9AHsircFmPie3iw9gi6uunnO4b
	 HRmypdhqBLvlBaSDvkOdPujO8nOjCa5A+OaBrvUg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 046/509] bootconfig: Fix xbc_node_compose_key_after() for value nodes
Date: Thu, 10 Dec 2026 14:33:13 +0100
Message-ID: <20261210134024.509743530@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -424,12 +424,12 @@ int __init xbc_node_compose_key_after(st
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


