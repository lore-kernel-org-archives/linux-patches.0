Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914037;
	b=y2l3E252n096QUyQrn8MAR/RzdV82nlCcnGHot6tMfXUpdUb/Z3+npEYVE63lpVrw1Xa
	 B+FsB2kHnM9Kez83FIlKlcWngXt7Ps5OnypD13i6dvo2DWocFVmxE3JKYiEu2QXJAub9z
	 reM8lWHwYrG8CmiRNk1DkpO1pHO4v3GlPvmZC7UL4tWpGIXniiO4qiR+oLkW+AVTxS7J6
	 Y9hSOvJah9fnYv0uR4dlS/wseH0T35qX7HjV0u7f6+n7XywEfiMQvFFRSUBhhV1v5JHO7
	 Sc4UtjO4bUuUapfae1rkJVg1K+ZtgQ+Yxg5uOicuUxnwAJpx2hGI/vB5ded5LBHDgqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q8EFMvhLZvr5zLTUe7tGVGN10yXVsJG6k2NJ0/z/YeA=;
	b=av7H+6p5DFtVXbusGLE+wgMHwMCtA/+dA7cN32zBH7h9GKF+y7jkbL5XcN6f43kk7jZz
	 WE9eFHJq21GNKm/9aouu8METpEuCUi3vjXPUiAJlYw8nwDNIBQh/QgPWY7/cnaDhMsYrN
	 g7BDg232d5HLoPiwUH/ygOLc3SVgnvQXGEfIiaND2F94Ysl5vRANh2nttDDtxTtgkZ2Av
	 cVPLFQoIfwnub8Eyb/0qmc9jnAzo+7yhIyobu32BFYsSmqAY8kvCzizVBWZAFsm7ldEfA
	 8wfz6oIJ3lbl7hJxuN723JOom3DgmiqQZXFtHDdDaEb5qxAl6ownW+wORmyLwYEE++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vgXmTW8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC65606A31A;
	Thu, 10 Dec 2026 14:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vgXmTW8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6751F00936;
	Thu, 10 Dec 2026 14:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914037;
	bh=Q8EFMvhLZvr5zLTUe7tGVGN10yXVsJG6k2NJ0/z/YeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vgXmTW8y8utbd21xXsINjB0UF3JZpVp5SEFiKqYTNaAJv+tqYjXzMZi+gZZ9HBhmi
	 wCSgiWtlVDpWcJz0BMi9poGTRgUUuhYpCfJpWl+tZX2ZYRGV/0oV/uQJ4qjeLUEVKH
	 ohqWPW0yjCOi/Uxx8m6y0dSRk1A5rZQ+bYzvk7Ko=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.12 125/592] bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
Date: Thu, 10 Dec 2026 14:33:16 +0100
Message-ID: <20261210134035.607952407@linuxfoundation.org>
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


