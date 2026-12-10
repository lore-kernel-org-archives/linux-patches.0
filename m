Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910246;
	b=CFAIw9T4kpPpixB0KI8XrLVWEmJVZJTLb6v2BYc9ukDO9pCMDrRcE4Y6QWscTval63l0
	 SJLYcFRn5PDnBBVX5BznMGriD2PrzzxtTyVQdCwpG7e7285HyJoLPOmrRujaBsMKr359Q
	 YaTQHiNzJQfMTu6YXYYnqj2RT5Vm3R0n73pK5Aixew0JEXIfv3rJyR2fJgoe/JtqCddD5
	 iOySPHAAnWEecgKtm8BiMWhrDaF/KQvtsf2nDfmlGPEmIy4P7KoApgMAZpAOqsd8Lvwo0
	 gnkF8PyUiKysN1hGrFIVfhXLNOULKctNEWE6T3ynuNBkkHSiUIp5G3Lfqv4z7FOVf0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvZ+hVYaJ6KbdyW5n1svXJlGLbEcJWhCAGN58MNIDe8=;
	b=G+Tneme+mJqQXUCNTG7Cr7z1U5iWgLGys6qIs0JJmwFbEsUKA9oltPxdZjj0O8dgFXDU
	 bLkyS2I8JDRnxwOQCTTquqXKNVibVVhUbl4q0PghnYvHIH54LUehqQUOMuYvNjkGfozPe
	 LCvjMjTHVi/VOgqQAOGjzWqHzBsaCOga8N8ViEJxYbefRIlxNtd04MN/wgcdM//ScaL5Y
	 2AKpcKZom+AefrqjJOuibsXy4XKlYZKlyYzIqTgQK49mMpj4Mqr3gKsHRiWDJp/zIPa22
	 r4E02GNkcSE3w6JBQOd6vM2crpbRkZ6httNhyPd1S5QBQ9IFX0R9JK4pskOYNtXWThg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JZla3968;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBFC606A31D;
	Thu, 10 Dec 2026 13:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JZla3968
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6239D1F0092B;
	Thu, 10 Dec 2026 13:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910245;
	bh=rvZ+hVYaJ6KbdyW5n1svXJlGLbEcJWhCAGN58MNIDe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JZla3968A201gBsFcq1YJVESx6AvaaVi3xQyNBG5Puij95nqcud2GpuZ7Qo3ue08d
	 7+pbMINPQOIyOs245DiZggHlmOJDf12sU72MCqLmErmy76rj3iz+iZ75P4BlaY9vcG
	 98pTbUNBlwC8omJwSU22PM8X6+mP35MB98KQnWuM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 045/509] bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
Date: Thu, 10 Dec 2026 14:33:12 +0100
Message-ID: <20261210134024.481450340@linuxfoundation.org>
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

commit 919165d94fb4aeb2e41b6d0a60118750b1f75f26 upstream.

xbc_snprint_cmdline_filter() passes `buf ? buf + len : NULL` to
snprintf(). While this avoids NULL pointer arithmetic when @buf is NULL,
if @buf is non-NULL and the rendered output exceeds @size (len > size),
evaluating `buf + len` forms a pointer past the end of the @buf
allocation, which is undefined behavior in C even though rest(len, size)
is 0.

Pass `buf && len < size ? buf + len : NULL` so that snprintf() receives
NULL whenever the remaining buffer capacity is 0.

Link: https://lore.kernel.org/all/179530931041.109991.12049130742435464205.stgit@devnote2/

Fixes: dec4d8118c17 ("bootconfig: fix NULL-pointer arithmetic in xbc_snprint_cmdline()")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 lib/bootconfig.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -584,8 +584,8 @@ int __init xbc_snprint_cmdline(char *buf
 
 		vnode = xbc_node_get_child(knode);
 		if (!vnode) {
-			ret = snprintf(buf ? buf + len : NULL, rest(len, size),
-				       "%s ", xbc_namebuf);
+			ret = snprintf(buf && len < size ? buf + len : NULL,
+				       rest(len, size), "%s ", xbc_namebuf);
 			if (ret < 0)
 				return ret;
 			len += ret;
@@ -598,7 +598,8 @@ int __init xbc_snprint_cmdline(char *buf
 			 * whitespace.
 			 */
 			q = strpbrk(val, " \t\r\n") ? "\"" : "";
-			ret = snprintf(buf ? buf + len : NULL, rest(len, size),
+			ret = snprintf(buf && len < size ? buf + len : NULL,
+				       rest(len, size),
 				       "%s=%s%s%s ", xbc_namebuf, q, val, q);
 			if (ret < 0)
 				return ret;


