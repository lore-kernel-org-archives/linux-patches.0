Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382022;
	b=TlY/5fVhSeVHhMqbDWnXFIaPLMC5EEd4GvW21Q/glru1M+oNtbGr1xYKCtXqnsDBY4hI
	 cQ1kc+b3E7ZIH75du3HLUmtbyg9VQD0qR4I/LkjTpZegpmZoaEyXwmMV+V67iwQc2ThYT
	 8FsDtPJi13Y8eleWZzSybXbyD+nGPIzOC+3lNRBr9cGqs8+RzLbzhK5/xrIwJnCrlYEl7
	 ZJNjomCae0O8e449dqECgaQHR9KL/x9wQyZMOY0voqd3MeEcDRfWJ0vArfUaIrlKJUrqT
	 XRd534p+D0LYir4tFeAkvr9q5aT5b3urtWCdVTQHX0c0LAXvEbROlubCKjl2HV/089A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N218K/OSi0iKCGss5wwftjsSIr4YaSPnwnYRA+kd/hI=;
	b=BwRAzZ29PrZ7RHZ253SF0BO8oqbHY/T3iiPgXCqpH2sJw579bsRYSEBKADe2SqfyerWw
	 GfTT/LLWhts7oExs43i+iKnpLmGH3QXVq+m0eUmoAT4BQWw+aZKAcgmSj9fLkUjE6xOIp
	 AdUcdgYHTNFj2aaK0rPWpF1kTwQ2/MKF0ghNF46sgTFDsd85fvgqJh+pXp6z9DuQwbPfZ
	 JIqtYSWcI++a72SrJUCpSnKz3amEgOL1gQ5cnHHjYh3EhMYeprN7d/x4i8q/sLcUH65p8
	 qwhHPcugtaBK8t2LukhjHw6l7KWx7+klDkLM69j5fk3tgYQlNdkbBs8vEHIXnwFSE9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qWgeBE6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF95606A32D;
	Fri,  4 Dec 2026 11:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qWgeBE6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 950E01F000CE;
	Fri,  4 Dec 2026 11:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382022;
	bh=N218K/OSi0iKCGss5wwftjsSIr4YaSPnwnYRA+kd/hI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qWgeBE6gX9XwNxrRB/VW5RFtr9ISK4DtSmDpMlUSXzt1Is+7S2YZvZ2PYtnuVEBbZ
	 tUKX+hIjL3PRVD7lQojD3Q6dQab9augrbd1YkbP3S9nxDeKH9IRlz87FuANtza1Md2
	 HJAnCPZLbf5PBcDvT9ZxGZCt0uZFrE8DKnntXt9Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 233/703] tracing/fprobe: Do not let KASAN check the $stackN read
Date: Fri,  4 Dec 2026 19:02:12 +0900
Message-ID: <20261204100634.017033415@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 62e85b2c65168..8ab04ea1dd75f 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -269,7 +269,7 @@ ftrace_regs_get_kernel_stack_nth(struct ftrace_regs *fregs, unsigned int nth)
 	stackp = (unsigned long *)ftrace_regs_get_stack_pointer(fregs);
 	if (((unsigned long)(stackp + nth) & ~(THREAD_SIZE - 1)) ==
 	    ((unsigned long)stackp & ~(THREAD_SIZE - 1)))
-		return *(stackp + nth);
+		return READ_ONCE_NOCHECK(*(stackp + nth));
 
 	return 0;
 }
-- 
2.53.0



