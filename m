Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911838;
	b=19ogf4B3WtczSyDbf1ZxIP5G/AtpuSMR8R5WP5P86d+NWUtDrFFgfMXHjE8Yxjt7Xv4v
	 z8d+BcD2bKYC/0aKRC7JdfbctHBrSvLl3Fd2j6iUFrHMS/8hyy5ImSyEPlfwg2SOtiIw/
	 sF29xTJbaV1FFiKuzgZkL/LiHHmx7mRARIUKjxaeMKkzv0OOaCic2Iqp3JOvOc+LLnUkZ
	 Wl8lk7c6ikRmtUZB6owggVbh0WKXMWls1zk6vMW3X4otZ/w9uVpvoIF9/zbTLkApIP6jY
	 r7jguRb38+n0u35NHirA2uwIqVL0wRUw0W5HxwzM6PSIUAdsqzipFfOT72eEH1SyAJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aiS0DyCbw84miv5GGrlQKvaT87C71FRdvgim12O56T0=;
	b=ufGwvqv4D9kP+xEyHIEloyQxvfklLWYH8Ho4U/Q+ZMSSCKxZB4OsnWY2hGwScjfmgf4E
	 IeiVrGxEfd2wfgFSAvohWgIXzeDOd9InWGBllwzBCUlv72uzhASAZyJBkhrwi7nneeTPj
	 cbEfjB5gnNcaYu36EgLeaOHb2yU33KTkJ+Jt+7CfUhMsameWCVSrDKkLVhbwjPtzgFZnB
	 BfsrDZUizDwdb2Prrl0h16/qUpgfvY32Srm3/qKrxjKLtFTLU1Ax1ulf9QWQAeclEQhLn
	 RTI742Bl+JFs8cfmB7jBitL1xv3HcdwA9XtqnnKOIUQFEfZq/rv/1Z9LrZJnJjvRMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HNlg9yYp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8D4606A31A;
	Thu, 10 Dec 2026 14:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HNlg9yYp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3231F00A04;
	Thu, 10 Dec 2026 14:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911838;
	bh=aiS0DyCbw84miv5GGrlQKvaT87C71FRdvgim12O56T0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HNlg9yYpmv9yutpKXMcW+WNPmHewmeqEWbP+/ySoY4eP8mNbOnV6Vt6aUjgYH/Woc
	 YKjZI2EdE6eUbMffI4LlHADrggkMSgMYEGAiEhXBW8dPF8q9tusHy+Tu/MEjwNPR6o
	 hCv8X6RMvJwGAEo/Y8apA3yOGkJF5By2qVeoavnM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.18 063/588] bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
Date: Thu, 10 Dec 2026 14:32:15 +0100
Message-ID: <20261210134033.661220387@linuxfoundation.org>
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
@@ -444,8 +444,8 @@ int __init xbc_snprint_cmdline(char *buf
 
 		vnode = xbc_node_get_child(knode);
 		if (!vnode) {
-			ret = snprintf(buf ? buf + len : NULL, rest(len, size),
-				       "%s ", xbc_namebuf);
+			ret = snprintf(buf && len < size ? buf + len : NULL,
+				       rest(len, size), "%s ", xbc_namebuf);
 			if (ret < 0)
 				return ret;
 			len += ret;
@@ -458,7 +458,8 @@ int __init xbc_snprint_cmdline(char *buf
 			 * whitespace.
 			 */
 			q = strpbrk(val, " \t\r\n") ? "\"" : "";
-			ret = snprintf(buf ? buf + len : NULL, rest(len, size),
+			ret = snprintf(buf && len < size ? buf + len : NULL,
+				       rest(len, size),
 				       "%s=%s%s%s ", xbc_namebuf, q, val, q);
 			if (ret < 0)
 				return ret;


