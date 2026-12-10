Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914046;
	b=JpNRyWcH4M5gUlAR0us1D+j2uIGyZX8IZaQXV6aJcEMwx+5RB9sMxi+9uc2PweBq24KN
	 zXAQKTylBp4XJSylWYRQMkZp8k4+F2VrhWmv+Xt0Vzo3/IZTEsqBbI85o2kNRAKXQ7Vyd
	 xr3Ji1mOEk9UKZ3/XGTMpZdLh3uZK+tX86rQoaEAfKsZ1v4zswJhvhw0T0dsL+kjt7W+3
	 xbvD/9f9ORQlWqgC9rHdVq6pPTeN5q8dWU5kFvWlx5072rv4CAQUEiIezbK9g1DodIrny
	 S7ucUfH+AqTKqJ8AUk6oV/3b27yyCiCNnGwqudCC/jLfps2UiJH5cqM9xIsEZ2Zl7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u2oPYSU9ZnN3NPCSnez5LofwUCLl0OINWGkyJTLg5w4=;
	b=dmAP0Xt854ZjbZ5e1lXQ2BqISAevyaIOT5p/ykaG6rkqQ9rlcoTvdGjPZGLcwvZHWFAB
	 bEilZCFmWUAJ5ObpSXDejfFGNClWeO1xESr22fGJPk1lN5fs81vxBUbDEJNJgUvr7kyq+
	 +tH8FKo3hsg2149CjFEP8aq/hXO9f1QKNDaILzEJZyR9htjGV01EqzT5J4spmmaavxZAB
	 2XgkV1awVC/IxbfPS5qTv70FeBZtvVat+vWYcfJbGWAStbKGkrvwT0RmLdwFMNELAyRYi
	 90gucCLe1z6zqrTJgpDeAhABrSjJSlbPOz/jEawKrvyn6UUdPW1Ir27jUHq470T80gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HC1lAQfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E552606A31A;
	Thu, 10 Dec 2026 14:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HC1lAQfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714CA1F00A04;
	Thu, 10 Dec 2026 14:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914046;
	bh=u2oPYSU9ZnN3NPCSnez5LofwUCLl0OINWGkyJTLg5w4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HC1lAQfAV80WhuYr80F2eV/MWxcgsRyJWauB9WxiSTS51PXs4tLGG0wEA7LZrJWoW
	 jrDBP6Q60Hpc3+ao/13f0KFC6wEn3Vb+mSD+MtXE+2TD8Wt4a4DTUb9q4zasv3ikL7
	 M0CQk58+TTzjgkMMnmtipaW9wmarKxkWqeTpbsWE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.12 127/592] bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
Date: Thu, 10 Dec 2026 14:33:18 +0100
Message-ID: <20261210134035.658904698@linuxfoundation.org>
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
@@ -889,8 +889,8 @@ static int __init xbc_verify_tree(void)
 			return xbc_parse_error("Too long key length",
 				xbc_node_get_data(n));
 
-		m = xbc_node_get_child(n);
-		if (m && xbc_node_is_key(m)) {
+		m = xbc_node_get_subkey(n);
+		if (m) {
 			n = m;
 			depth++;
 			if (depth > XBC_DEPTH_MAX)


