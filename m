Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381365;
	b=udYNIlz0xU6KidjNiL9Bhg/WTIpegfu9v60mVTWVMRVoRTUgndmXZOD5SWFeFy5BY4KE
	 7Ysm+2cE9ylTuA6B18UGYbzTtmtOyBcpPWdV+3LxDIVbA/jQ9vJUUzrJm3f2+AddatbrX
	 FLgdoywtQnD3bT5N9hHg621VHff83s3A+r4pXfK11XvzjTu9YTVDxhgMpWtDwk05toDgI
	 mXjrgeIdNExJjJGt75qGCUti/ZrHRRQRYcHBQOAc7U0eZwv/dD3iEOa7RcdmiIANs518o
	 Cl4W5i8XSoDbFqSbLHsL73riV1s8Z96MCmPmNkaTv5DEYkDAuIS0+mSWyoXzE8LMIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=unU3uRo3+zHl2u2xSXlrFdXizwnJCL44EhqaMqK1R7g=;
	b=0A5AcrQRbUdjB6Bt4Hp/lQcGldjzQLUDFw8ORsLT83EWnOBWh9SqCEV242d5iYflfWMc
	 BBK8ggW/LwzhJyh4jiz4PZHYMcsuAjmia5FbCE6X2DJV6trPW3KeGl0qzboG1XU3/2wEl
	 /nmkWO0HtNIAvI9yZjdtoGvNhopFKWkPzUlfQnlH3T06Is5wLdkAIIfdnsjRq2LSIYPVV
	 /glKa7MJBtgi01v3rP8W8B1k/ZihfEv/zx+sVNKqjlX+Cu3drp/y3uLwQJqVceidd0oPg
	 H2HVoVWs3Qm09v5HKl5WeUQizyqpAW+bORfV1rS6Ej7j1et3LBju5JuXNj8EzgU13wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Td/C1QZT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE51606A336;
	Fri,  4 Dec 2026 10:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Td/C1QZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9D71F0092C;
	Fri,  4 Dec 2026 10:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381365;
	bh=unU3uRo3+zHl2u2xSXlrFdXizwnJCL44EhqaMqK1R7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Td/C1QZTFrkYLjuJtEqCWmSEf/1z4LF/j5eQm+bEM3rTSVFjAkNZQ0SDLZ0nnQa9o
	 9rb1hsZl2TNiZtoZGqul6wJ5hSUstQBGgKR5pwA3/B4zbNecIXljvx33ehBrntC1zD
	 anLrpbWZOeuJ9SpDPMiQ1bxG+vaI5w6BVedzrN8g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 673/742] tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison
Date: Fri,  4 Dec 2026 19:08:57 +0900
Message-ID: <20261204100652.945158125@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 87e0a196153e983a4d95903e7422b7d766cd37cf upstream.

In filter_pred_##size##_cpumask(), if the event's scalar CPU value is
out of range (cpu >= nr_cpu_ids), it unconditionally returns 0.

However, if the predicate operation is OP_NE (e.g., field != CPUS{0,1}),
an out-of-range CPU cannot match any valid CPU in the user-provided
cpumask and the condition is satisfied. Returning 0 produces a false
negative.

Return "pred->op == OP_NE" instead of 0 when cpu >= nr_cpu_ids.

Cc: stable@vger.kernel.org
Fixes: 3cbec9d7b93d ("tracing/filters: Enable filtering a scalar field by a cpumask")
Link: https://patch.msgid.link/179323787340.740114.14434420599496956193.stgit@devnote2
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -756,7 +756,7 @@ static int filter_pred_##size##_cpumask(
 	unsigned int cpu = *addr;						\
 										\
 	if (cpu >= nr_cpu_ids)							\
-		return 0;							\
+		return pred->op == OP_NE;					\
 										\
 	return do_filter_scalar_cpumask(pred->op, cpu, pred->mask);		\
 }


