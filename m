Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910251;
	b=k2N6067VXmJcNnvzX3T1Zn5+LrrGLXywYDeLulw+B3vhob0Zo4Q7XrjuITmRo6VMNyhv
	 Ut0BFxSjaKq3CsmxEFSgdkO/R49tIqsngXmx/CuoPSzMueoDZwogztUVN8iBbpAKwlIco
	 zho/8/8j4Ncx9mLi+n5ZoES0fyOLq+RAcPjI4AnbLIXqzhBU2RNZMIFo7CynnL6D1lfKI
	 6g39qu+LFWN+RSoOgOrsHDJp2FBSJHAgbWF9dEvUPexlTi35WQqepx2e/LhM+hbyWpEOD
	 NQxOOL/dDNZasn+wYGiq7dYzWbev7c/zqRHjMU9umiaj0nujELv8Oqf9lgkWMKWApfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R+i+pqFxGQD8U1/sRGmkYrxuIs2YW/o5dNufki4PjgM=;
	b=oqNAGdCIpwWvZLbcC7n7+q/PB/iLZrSQZ/Ezb+X/ItsNjyiWKLdLGQCGXD+krMEjkbrV
	 5cbPKpK24T5jpWWIpmHMOnwF54TAGFpHfJuF+c19QHVwy1LJxGuqmPHqb/Rk6OhrQvG0J
	 xhl03Ph9HENsuAsiOfnPLv1wJ7RT9p4Kuth7d4vbyDMWNX42I65J0HvYTWNHj/cVP28PJ
	 VOJ9fRstQPagX+rWfzwx5DIr24rbrZvA/uy/3f5ZZXj5Esj/s2BCyVs1iLc1Tohak2jGQ
	 GJggowrsichsu5LSBLMIy/Q+R6ZnAToOb/Zehj6LqPSSJF8PijBIx0rkCJtkvCx9vwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iUH8xySx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0A2606A688;
	Thu, 10 Dec 2026 13:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iUH8xySx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CF31F00A06;
	Thu, 10 Dec 2026 13:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910251;
	bh=R+i+pqFxGQD8U1/sRGmkYrxuIs2YW/o5dNufki4PjgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iUH8xySxiWnfNxfN+U2Il3Npi/nEjMGQ88ULKE/kOgwELgPJinAe05xf1HM7mc8pg
	 YA5WJ+WX9MlMZdEq29cM8nydPal0T6Rr/nbAREj+a/j61a8gbJSZmHMK3by8J+kebx
	 4A6vn0wXn29/J0ftsa4U9sOmLLFDu0oBagWiJmdg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 047/509] bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
Date: Thu, 10 Dec 2026 14:33:14 +0100
Message-ID: <20261210134024.536839450@linuxfoundation.org>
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
@@ -1047,8 +1047,8 @@ static int __init xbc_verify_tree(void)
 			return xbc_parse_error("Too long key length",
 				xbc_node_get_data(n));
 
-		m = xbc_node_get_child(n);
-		if (m && xbc_node_is_key(m)) {
+		m = xbc_node_get_subkey(n);
+		if (m) {
 			n = m;
 			depth++;
 			if (depth > XBC_DEPTH_MAX)


