Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387236;
	b=BszDDMMlTAjjn5HCZDq0bMB6PCpocTvVGtn1jGJG7Xh8jUZe+gsPSNVAiMvkaCxNCIqb
	 QTv28HGAG86IBnYrQOdJ5hPEjY9Ra3kjBhNTl1uLRlNvbhWGVs3vV0jdWuzGNDQDX+q2Y
	 n9w+nAOB86g8YbsqjeAS4vrxZ8HOFmo0JtEgTDALqkZ0HKqY6/3+5t6ZU0AtwE3WAJKGe
	 fhiYDjJo/K7Af6HyE32j33Pz7hHWpVIMCSxBb6aNpiBcUCPa4GmXKYdlcZfxNwGPu38uP
	 /lT0TDPIFvmLpRS4FYbl7ARpfc8GcpDkTgQ3qvbQKQJ0bW/wiTUK0LQ/NSozrYQM0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X5LQ32es6N6suZXurd1b8XsYWeTcj6PNwbGNm1x9t+M=;
	b=Bg7unURnyDps2mt/v5gbzdvO6oGdfQXT8sTzzycbkK0az+Yu3l0klrshFAz2HDlsCN7I
	 El0TZDrq603U6m8vO9UONldeq5Ug98u7ylZhq8T7J7n1fFz7kCckvd8xyDwO2fc4XAJwf
	 6q1idHj0V+0K7v2X2BpeezoMx98UOwci7Twp6yVQCaB0P1odal3ts+7cJ+mHG82JvtNBh
	 hfMIJ/q8LZRltRQ8c9qZowrKKoe/gJAe4dURJD3xsW7Qn+D7lIMX83CTv21w7e91O8iRX
	 nGIB5LTbiGy+LAmEoYOVP6zrfT5sH8qO7sXalxavYxSwk209lBzLEvlGxvTGPbW6tcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bHjUWS8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F38606A322;
	Fri,  4 Dec 2026 12:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bHjUWS8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F941F000C2;
	Fri,  4 Dec 2026 12:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387236;
	bh=X5LQ32es6N6suZXurd1b8XsYWeTcj6PNwbGNm1x9t+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bHjUWS8JeUyEJx3r4KbvS6JuXcgmwJWu/NkLGcHJsbMZ2/0l5w4Wzwxq4VaajxOCI
	 o8MriWRCiLtDRbrkK+Al6CwXqkt7b/H6hPktnbKvZ8Qh1/r39lPuRrxtYr+ijsACg/
	 EqjbtKhG96rfQhn9WU2/oofYmRr6Wh17zyVqEeFY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Zhang <yfzhang23@stu.pku.edu.cn>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0161/1059] tracing/probes: bound symstr stores to reserved length
Date: Fri,  4 Dec 2026 18:54:52 +0900
Message-ID: <20261204100648.396069618@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 3e2f5a43b974c..5c6a3fd1bd163 100644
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
 
 /* From the 2nd stage, routine is same */
-- 
2.53.0



