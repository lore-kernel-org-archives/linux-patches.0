Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915760;
	b=M8RYiF0pZoA3yM9H7pG60okozrypur9Dd9rgicjS1kJknmS83qeP/HNqEybRrO+py8K7
	 Axpi2kN6A4Ewb5gWu80Jsjek+X7Y7d0Lra9mgPS5ND7qBGQk0N2fkFJxJP4dXvHfLuhN5
	 raPDmaWriIGYvA3EM/Jhc1oyveUTfPMhG4fZg8SG73Zy8K79hvkw0abNQo/Ebc11Da6Xu
	 weopnP2wH/uLOOfDUqxiHhY2LIT9MHReH0ZVm9b76RAnShnHGJlrhi5J09nZlE3ytx/H1
	 JLPxIvU6mdIM0J5IQvQorWN2B8af/6KsKe/39NDYCmh5AlKtbZF+s1gXitkeNIO9zhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ny+Tj8/OfTe0/9HBemI4loerZUXWdE/eD2CaN/SRH9o=;
	b=sG4GsBJmmgdbr0mOsxSOffHytnZ0m3nU7q8t/M84drz6tt+8ad2bmp//cdPMOHZU/jfo
	 hSrN4VmlGwRecuXI6JGnSTsHbfd0ls39rwyNjh7LlC+OA/uvb+s+Zt9e64d/8bUBAg2me
	 +wRqPAsZY+QNH6l601e/pIJ7I30zLEuRsIjM71zsJ3Jl/ZVZfe1IZ/ddiO/g4AvNShZaY
	 5qDZ1wsKWaR6FhUSK56kT0jtdavZCpwK60Yz+hDk744Bgj2csqX4yLya+oPkhe/h6cV/9
	 5NZBXPOyGu/7v9aRx3m2mxeyg+ftjgGgBXSn9g28X4l//7a8BBz8NqcSKdiEjHcmPYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xj3Fqu+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86EA606A31A;
	Thu, 10 Dec 2026 15:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xj3Fqu+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 267EF1F0092B;
	Thu, 10 Dec 2026 15:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915760;
	bh=Ny+Tj8/OfTe0/9HBemI4loerZUXWdE/eD2CaN/SRH9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xj3Fqu+Xc2imXKJfgzHkhgL5GGQBoYuNm/H6x0B4I3u2OIc49t7ahY+6LLCpLB4rs
	 9IrEJ5Hvtz0nQAU/6uCPJrrbEyIjJryyfP+K3buzQ5WFnox5X21EbzbT7ykcLAxpAe
	 S6o1u0FiUgyAWIafa4l4EZcq2x1fddrQG504U6FE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.6 106/502] bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
Date: Thu, 10 Dec 2026 14:34:14 +0100
Message-ID: <20261210134026.021695277@linuxfoundation.org>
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
@@ -446,8 +446,8 @@ int __init xbc_snprint_cmdline(char *buf
 
 		vnode = xbc_node_get_child(knode);
 		if (!vnode) {
-			ret = snprintf(buf ? buf + len : NULL, rest(len, size),
-				       "%s ", xbc_namebuf);
+			ret = snprintf(buf && len < size ? buf + len : NULL,
+				       rest(len, size), "%s ", xbc_namebuf);
 			if (ret < 0)
 				return ret;
 			len += ret;
@@ -460,7 +460,8 @@ int __init xbc_snprint_cmdline(char *buf
 			 * whitespace.
 			 */
 			q = strpbrk(val, " \t\r\n") ? "\"" : "";
-			ret = snprintf(buf ? buf + len : NULL, rest(len, size),
+			ret = snprintf(buf && len < size ? buf + len : NULL,
+				       rest(len, size),
 				       "%s=%s%s%s ", xbc_namebuf, q, val, q);
 			if (ret < 0)
 				return ret;


