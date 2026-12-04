Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380246;
	b=ZNnd1Yke+vW2hZNHxK8lu9rkzLkteXXas9cPS/YF5P9xEQam7DBfzpxNHAcbLUjAiZ8y
	 NroQfKAbX/HuT/cgEFx1TU9D9A9xuKWOhK5C85it381IPt2HjxJ8Qw1/8eGLtpFVW7BDA
	 jjskBWTda8UPX45xNH6ttM/ioBg1dv0/B6Pn9oUt8LKcZFYZC0Qa39KXa2L1Su8b6ndf3
	 W4W8LtmGqm2YVv8BXSDHBBxOY6JLEsbySzzshsumgfkuEZr3J0/r6pyBuuuRKRtdxsD7Y
	 CU5wVxzVZf3nlSYpV6R2Dzdo/qhhslLhtOkJh1hXKGELUQiuxL0ZDiy6WxHslo1zOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hQJ6dNzzbL0BLyY1Mnw454RltV6aJTVxv4KEzKveSTY=;
	b=mwawUX/xshzGxujrDTYP88WJJozfHaYN4++G7blFdHwPnVXcCklWv1Ze1uTZaXN/++gg
	 6jk+EJOokgqtrMx+1yincGaFXVGhJjYVePoeEC+VwJcChyFhAzmvN7BhxcdDqwJSWk5y+
	 EeDZ47aoaTZ3BDAZV6iqUCCZicPvCO1L1RrrHOWjgZ8s8dmmM42ZlwX323a+PpPyAk1gZ
	 2dLM2wgqAhP08v8O1yNFykXvu69gNSA9jC+LZ6R0yikXS6YJ/B2o4dEuPVm6KpxE8H1FA
	 9UIwkxOIRvjOdA9w2QEmWIKhnq3+nQC2WnkOKa4ucqbzFyixe1ogJt6zkYSrOFiI91A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WbiOVVHK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B3A606A32C;
	Fri,  4 Dec 2026 10:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WbiOVVHK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670861F000C2;
	Fri,  4 Dec 2026 10:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380245;
	bh=hQJ6dNzzbL0BLyY1Mnw454RltV6aJTVxv4KEzKveSTY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WbiOVVHKe1Ze+w51H/gWF2L1U6dcFoqBLBaflo/3VQZY02H2kZAIT6wA8F7eMgxCV
	 v+CTCz9LKvPvDEgbpbAr9HbJa19a/JgwvGWbe2JkEAw+9YdEduyuf1qs2878FKScAu
	 y2LnyTCyWvVOmjUCqwNcEbqi4Pp61jF9A2JA43XM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 191/742] tracing/fprobe: Do not let KASAN check the $stackN read
Date: Fri,  4 Dec 2026 19:00:55 +0900
Message-ID: <20261204100640.153666553@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Yifan Feng <evanfengff@gmail.com>

[ Upstream commit 49276f7c85ba1c140b2605b816a2596d02b36ba4 ]

ftrace_regs_get_kernel_stack_nth() reads the Nth entry of the kernel
stack for the $stackN argument of fprobe and tracepoint probe events.
That entry can be in the redzone of another stack frame, so with
CONFIG_KASAN_STACK every hit of such an event is reported:

  # echo 'f:fp_read vfs_read $stack10' >> dynamic_events
  # echo 1 > events/fprobes/fp_read/enable
  BUG: KASAN: stack-out-of-bounds in process_fetch_insn+0xac9/0xcb0

Use READ_ONCE_NOCHECK(), as arm64 does in regs_get_kernel_stack_nth()
for kprobe events.

Link: https://lore.kernel.org/all/20261118003205.59804-1-evanfengff@gmail.com/

Fixes: 0566cefe73b9 ("tracing/fprobe: Enable fprobe events with CONFIG_DYNAMIC_FTRACE_WITH_ARGS")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/ftrace.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index 1c2056a1a68b3..bdb6ee6bc3b9e 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -270,7 +270,7 @@ ftrace_regs_get_kernel_stack_nth(struct ftrace_regs *fregs, unsigned int nth)
 	stackp = (unsigned long *)ftrace_regs_get_stack_pointer(fregs);
 	if (((unsigned long)(stackp + nth) & ~(THREAD_SIZE - 1)) ==
 	    ((unsigned long)stackp & ~(THREAD_SIZE - 1)))
-		return *(stackp + nth);
+		return READ_ONCE_NOCHECK(*(stackp + nth));
 
 	return 0;
 }
-- 
2.53.0



