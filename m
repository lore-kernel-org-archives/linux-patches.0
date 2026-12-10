Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917016;
	b=pDBwXl43H3b5Lj0JBd0sqXNYKYdVMaqAgoYJ6nbIdnZOB5jL/FRfUJLtasgctQ5A/OHu
	 vQQDko0IB62UPOWT7qZ3GQwIKfbsd5+ViyGefOPryk33SRm89bB6fVDMO4dj261Sq86Ug
	 rY5c36yRcCYaTfbN1ngBVRkSXbWT9oXeaNfPCndUeXEE2OW2fdKZfskiL9Jyk5bK8PQpm
	 MmLiuRffj6mTMBtD2mJhj2kVcdalhVBygWd8qYLGLRJ0bJyS57hEF1DxsIhCsmE7bEW8U
	 2mOK+9VQidpbfQqpA9/nmT88BpBBy3tX910mgna5mCC4Vg3EbHGC8GV3tspl6+wq/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n26Daj0r6rhFQ+WPE5VtSYuNIu7pwTF974/qrB9sgXE=;
	b=orQDXXx40ZOkj0QrtmCYcbtrbHv3u7RU4Ttbm3NBF5wBTnQIhLZ71z+o1HlIwwkw51mT
	 Yb0g0OBf+bqQLBTKWWHH3vFO6cfKay1MxA0YVSvFnA0vhcRKnQDtsC6pLoH1co3vS4LA0
	 KvGzccyjVrDkWFbhlV0SxrOpCvgaC4PSqJcSLN7V1DAU8sxSB6Ts0TxPbTruZBQ4ryA4v
	 tG3Ocy/oK0A9dwu20z8b8G0XEwGfbZ0P6sS2tEadWXgicgxTBL72+7nUtMJpDkIxPgEox
	 0p2hPvKYeOkcCRjWlJvrNmwYhUXCO53vOskSqqZaeAsoCIH1T58H2LM1k1Qb8vUzzEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2odLHZ0G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0E2606A329;
	Thu, 10 Dec 2026 15:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2odLHZ0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ED451F0092B;
	Thu, 10 Dec 2026 15:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917016;
	bh=n26Daj0r6rhFQ+WPE5VtSYuNIu7pwTF974/qrB9sgXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2odLHZ0GVLzJ9EA6INXV35ePPszcywhWFAHki1cchhLACfZCj6BnLE/JUDutVpDss
	 udNzKadOqOIP8c+Bzpq4UHul9CK9mr9Kd9DtgGssn94E9fITBcL3F8PIDvFOCfBMNh
	 crQTD3ZFXQnzWRjDfAjXhtuRow9vGPgvqEsj9kuc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.1 080/443] bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
Date: Thu, 10 Dec 2026 14:34:43 +0100
Message-ID: <20261210134022.101567147@linuxfoundation.org>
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


