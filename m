Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384588;
	b=CcbTZm/1hiYa024YUKejMlyf+0CXWb71qQ+l09POICCDSgRsam93C31wsUvziqncwmZ4
	 rTJiTPWjLyYKIjE7U7rnkdUtLAZiGzfaela+z4oqC76+cp1PVvYrvXxkmbZ7BhEaMroPP
	 GioCytoM1y3jl8pCaubQCp8IvW4H3Tg2Hhq9CwzmRryx/f8wopWVMrUwHy3if2julbXBM
	 /ltW84qobHFDdhZobhJ2ZFVCMmJJ2L5PFjhNfMZMdb+BsVmAANMzHU9SFEgkcRaRxttVq
	 rGFOILT83xWGMA9oXEeXYU4osBq7tOrQLXcnEzCn32bU1TprCywlOtNhxEuCR2OBWSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubGie+fI4eEFofiAZml2dvI8E68rtmHuaFWBScUeTME=;
	b=sY4AVMtsfe+s14A7hMAailXbgEKJBRYz9w0ciPS4eVUFs6PqjHDr2Uw/WdxkHAQ2K+m9
	 iZ1HsDsExaYEI0kvSc7a+1yfz/jTjBXDHKeIXh3PFMmltZHJ50xyVjS+LC4x2a7oPyxlL
	 aAs5qu3WcR6YydvR3MIj6dXsiRRTtNVaOS/aZQJfcchF8QI370XyAkZGdiSjFrgFD7QrZ
	 yBx1c4UHn8Tx/Yr/26/V6DYHYMWBafnxCkq5dfmdNDK5th5Z3F1uDcLN1J5sWLPKjcPlQ
	 VO+wn5BmTqSSHU3RoiXa7Bg6xfVO2W9348vp3cqK+2KGZMC0RASLlqFu8ZBgVXd3hHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ybtAHPgT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBF3606A322;
	Fri,  4 Dec 2026 11:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ybtAHPgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172B81F00897;
	Fri,  4 Dec 2026 11:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384587;
	bh=ubGie+fI4eEFofiAZml2dvI8E68rtmHuaFWBScUeTME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ybtAHPgT1vTT3aiNNqDbIGCICUI020Q14RoI3T+PFxQl/dEw1eRTdiKgr5mn1lrAf
	 E5Tj241yCNESNXVrdlkvph2CJpB1lxV0Lkg+Jix6vumlzNeUyDI7A/7kwc/WaAr70f
	 WFJIb2qvWsIDb2EHwA5RkgaWhhaZUVpCDHqksmC4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Zhang <yfzhang23@stu.pku.edu.cn>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0213/1167] tracing/probes: bound symstr stores to reserved length
Date: Fri,  4 Dec 2026 18:54:00 +0900
Message-ID: <20261204100707.615224680@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Yifan Zhang <yfzhang23@stu.pku.edu.cn>

[ Upstream commit 2fc0b3070d6d5dcecfed43cd0e62aa0fd4b4315c ]

Traceprobe calculates dynamic string sizes before storing the values.  A
probed pointer can change between those passes, so
fetch_store_symstrlen() can reserve space for a short symbol while
fetch_store_symstring() observes a longer one.  The store path then
overwrites the trace record.

Format the symbol into a temporary KSYM_SYMBOL_LEN buffer and copy only
the bytes that fit in the reserved field, including a trailing NUL.
Update __data_loc with the length actually stored so consumers do not
read beyond the truncated value.

Link: https://lore.kernel.org/all/179378621331.55520.2052332247156241151@stu.pku.edu.cn/

Fixes: b26a124cbfa8 ("tracing/probes: Add symstr type for dynamic events")
Signed-off-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe_tmpl.h | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_probe_tmpl.h b/kernel/trace/trace_probe_tmpl.h
index 2caf0d2afb322..6991ab3b9e0b9 100644
--- a/kernel/trace/trace_probe_tmpl.h
+++ b/kernel/trace/trace_probe_tmpl.h
@@ -87,15 +87,27 @@ fetch_store_symstrlen(unsigned long addr)
 static nokprobe_inline int
 fetch_store_symstring(unsigned long addr, void *dest, void *base)
 {
+	char namebuf[KSYM_SYMBOL_LEN];
 	int maxlen = get_loc_len(*(u32 *)dest);
 	void *__dest;
+	int len;
 
 	if (unlikely(!maxlen))
 		return -ENOMEM;
 
 	__dest = get_loc_data(dest, base);
+	len = sprint_symbol(namebuf, addr);
+	if (len < 0) {
+		*(u32 *)dest = make_data_loc(0, __dest - base);
+		return 0;
+	}
+
+	len = min(len, maxlen - 1);
+	memcpy(__dest, namebuf, len);
+	((char *)__dest)[len] = '\0';
+	*(u32 *)dest = make_data_loc(len + 1, __dest - base);
 
-	return sprint_symbol(__dest, addr);
+	return len + 1;
 }
 
 /* common part of process_fetch_insn*/
-- 
2.53.0



