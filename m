Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384110;
	b=TBYB4v5nMAA8QaniErFzaVKPHqK+rFGFBEj9xnd3naz0nE5AVCTlMLsp4r7OEhUsh3Ee
	 YpWuGR4OCAN1nAmcrseoRqH275T2Pe0RWwtG4DJQTsig9GUtY0UncV6dnGNxgnDGUnfh7
	 V3jrN+8OqJbAskUswgI7zCDnzLsum7G9eNqMLO1rHcncihCKJ9tOGhYn3Mq/8y4U63C0L
	 2Dv7LtAUfxfRj7U4dEmvUDIzhM75sesOw8sX0YGGcLx2NZpB3PQlAopp+xb/lHvRBY2MH
	 5ZOstYVQak1NJv8tmCl+hAtODxopSL6Rfx5lI/BTWugpVdD1zVE8O2VbszJbk+FmZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e2dGQN0KrDeEJDJNOEC8HJXDgaCyCgoD4HBWH7OaoPQ=;
	b=RyC83Axi+cNf3z9S3tfPaYJfIxugWLdEZuEvyig8b05kNo9zgPDz6W1CA3m8FC5tp4eS
	 BTqqs1zzkFlBI7Zs/aRqRpL36XZ7lwyWgE6ZKMUxPxyrGu1t9TLPZxS49qBP7G+7vuhe6
	 xrwXFbJPJYcdFUHN1j7zAoI2SNP5C3btO0r3dPQGA17+wEVq/PE7X6dW6Grh0OqmZZshv
	 hr6PZFKh9LFGVrwfQ6eTPrvO3CefxtNJfPI7N/WqsHRVr/XcRIcWjX5dVBnKEDtrllz10
	 KSwDuPrpPVicTE/1W672Ylq/1vrcvNpehoiqm/vqKP0fQrZbuwXvzF8dy42p5jraMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EzA7N1J4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C511606A322;
	Fri,  4 Dec 2026 11:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EzA7N1J4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A5941F00897;
	Fri,  4 Dec 2026 11:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384110;
	bh=e2dGQN0KrDeEJDJNOEC8HJXDgaCyCgoD4HBWH7OaoPQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EzA7N1J4I7o/yPhgv4AbXvj4VO1cO3/lTmo/oxR0hdtDTHM/cgZ8Q7JpYL0PhF9Xc
	 q8QCjXGmfI6VnlrOCN+hGaWV51LdTmm337JruHS/vC1ofKwD/O/Gfcm7WHC/Eo5WnR
	 yI+GZFZ89yQ8VQ+aRoDFjaC8lMkJu2hf3iRsSqdA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 498/555] tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison
Date: Fri,  4 Dec 2026 19:09:01 +0900
Message-ID: <20261204100627.950240837@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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


