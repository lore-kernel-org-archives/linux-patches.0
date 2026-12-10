Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915766;
	b=MWEUmV0yCiSrdPltqDHfGq02e90lJhfrcfbeBYFT9YmsJcUGrQb2kV3wY1KmP3w9WK2n
	 jwWFXHxuIe/MTSIk2IfTby6pY6W0v5bCnT7SsikVSzz8VeMeufz0B07NZE357/bG+bvqg
	 LyIZ/N3I0yawjFHJ+ISY2FCNeuIqqKsVuJBGNqryqxlelpcp2iYFdVU+hD+W3YJevnr9N
	 v2aMZv8EfIkyMjcYrTvh0kHQvR/eHFSdqdVYGq1ouz/m2apL4B+BHTaAUFVd4aVl25eEl
	 TJvRp79nqox12BC5Qp4KtMV9lq2tdGe+gCqJloVCFJ6mu38x2O+J7OAM7TqsC8Oj+sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fUorDhDVqTaFlY8jnYd7PZXTtdf7LP8EU2OrdDW0KYM=;
	b=G+cffxt2/ksd94Diob+sV9AF9rstMEonA//N3LNTWuTV2kVHmG1Xu9BfqTYXBKW6gdlw
	 GIHQMLDNhpdvfdDe12V+siHZDNGdjUBHzHtb83qV56tslAjVcNMC4B3M7j26GoCu/IJjA
	 VLnhDnY6lh4Hn0hMs+ljkAShZQd46vZV80yJUzraRZLiVESX9LtOfScLtUAxflI+f+Ap4
	 s4E4R9g3/jJzVaB/bOg60L38rpChtxbkqVvvm7IIAtv/p3kS5U07Z8cx0riko9DrcAPpE
	 n6Lgjxf8M4/9mLdUx8swBgmx0L+XUbrM0GbVyk/Zp3aVK7gPuOXUo85Y6QKQPue7kcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=07N8MLib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BAB606A31A;
	Thu, 10 Dec 2026 15:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=07N8MLib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC61B1F0092B;
	Thu, 10 Dec 2026 15:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915766;
	bh=fUorDhDVqTaFlY8jnYd7PZXTtdf7LP8EU2OrdDW0KYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=07N8MLibNdnPFV93aZ2H8CewZ0mfJqen5wLiRJK+ugo1o9p9nRuHM5LlL64J86Vdl
	 yVY0TIMIK38JUz7bNXbflhFekPq4SevjrjuoF/B4m4m11led+2HgRBcrbe95JKAVaJ
	 hMMgxLXkQFN/QZ849Bo5AhriH/1/1iAm1Etq/yyQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.6 108/502] bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
Date: Thu, 10 Dec 2026 14:34:16 +0100
Message-ID: <20261210134026.076315572@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


