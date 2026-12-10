Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917021;
	b=vZcvABGYHsZDdTyDc6liifDw3skqE62jFL7CRBX4SWZqFBCe0wWaSsI648vPhXeCim2V
	 cG56MI5IcQAyVuOnq+a4/Gd+0IX0sV1YF46ZxVCeicB9vXAG04IAVeekuyvBQuUdNW8/4
	 LnJjNz+12Ol/LC6bnAsiqKiz3q2d9i+4h/aAuSNt7lxJuhEqC6cTdTiUekQ2jLP0/ylxL
	 0mPQx3jIQ0h+md1OTb0YTjbizMLeFeTnBCawirLtc4eFMNlLCByKFnBEQiYFkFjK0XQKX
	 DUHy4LSB2qwUeaaorWPJT+81sN+TT+kEUwQ3yDPH2TiB6grsyjn6kBVpxOz182ntliA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=unstH7Xibu5ekbCA7mGMw6h3q8CXVw12zFbQVphqJmQ=;
	b=N6y9PQwKYe/9T8/X9UUjPvehKgT24e7FHt6WztsxLc9ebPky1JR7RX7N8HoW7upIsxbE
	 gBgP9oLBjdOoA29N8NQD6NkAnev/ZZmzjoOu2fFERzSS8ePxWpkcz6jf231OCASLUAMVL
	 qGOc4eIXAiCJ8/9cjkPSYmeQ0MfwRHhRTUtbX8s6G4FgV3y1r/jKxibQyTME96eYx+Z0E
	 EOPKG5FUxGYqoAVCUkvu/4JErDunke5gjZh5L8FjXRhhqfCEUFOiH5Z2nIYgzMEp/iH5w
	 0t5DmD05cqpdjExgJWNuSpApTX4Y6MNmKDocCDkjelX4Ch3zChD9FBH3bV31BdjjZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="utxMx9/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983AE606A31A;
	Thu, 10 Dec 2026 15:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=utxMx9/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0B41F0092B;
	Thu, 10 Dec 2026 15:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917021;
	bh=unstH7Xibu5ekbCA7mGMw6h3q8CXVw12zFbQVphqJmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=utxMx9/WMSX/1f5ggzogTYauhrkJzG4pF9CLA2RowpS35SGBMeqblu3vKOI1L+KSk
	 +fTPvKbDh/1e9hB+dt4GL9EqNUGlSwV2rmgzXnGITFn2/zuzGDXJwLROKnrcjA2mp9
	 hkdoEwd8xukzAukFX30q73qv4pCFPqlupIxSrVVo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.1 082/443] bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
Date: Thu, 10 Dec 2026 14:34:45 +0100
Message-ID: <20261210134022.158315232@linuxfoundation.org>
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

commit 8e83fac77aa975cb0b2f2586d5072872a0147db6 upstream.

When a key node has both a value and subkeys, the value node is always
inserted as the first child of the key node (xbc_add_head_sibling()), and
subkeys follow as next siblings of that value node.

However, xbc_verify_tree() uses xbc_node_get_child(n) and checks
xbc_node_is_key(m) to descend into subkeys. When a key node has a value,
xbc_node_get_child(n) returns the value node, so xbc_node_is_key(m) is
false and xbc_verify_tree() completely skips verifying all subkeys under
that key. This allows subkeys under a valued key to bypass both the
XBC_DEPTH_MAX (16) and XBC_KEYLEN_MAX (256) checks during xbc_init(),
causing runtime -ERANGE failures in xbc_node_compose_key_after().

Use xbc_node_get_subkey(n) so that subkeys of mixed value+subkey nodes
are properly verified.

Link: https://lore.kernel.org/all/179530929234.109991.150550090881188440.stgit@devnote2/

Fixes: e5efaeb8a8f5 ("bootconfig: Support mixing a value and subkeys under a key")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 lib/bootconfig.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -891,8 +891,8 @@ static int __init xbc_verify_tree(void)
 			return xbc_parse_error("Too long key length",
 				xbc_node_get_data(n));
 
-		m = xbc_node_get_child(n);
-		if (m && xbc_node_is_key(m)) {
+		m = xbc_node_get_subkey(n);
+		if (m) {
 			n = m;
 			depth++;
 			if (depth > XBC_DEPTH_MAX)


