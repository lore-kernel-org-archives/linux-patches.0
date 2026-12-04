Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382871;
	b=QYGDXAzOKVsJQTuxi/xZuy2KCZWK+E5MiNuw3+4UL5+UGylQtE6RBF58Ppuhb0EpMk1P
	 gBPO1r4MBXpg6VlLzAEwhFsELRVrNWqA4vNWACwGtqBZAYxOQuIzhPZhGXtcM2YdbM5TG
	 coUcwWXdEsA2p88gRB09JuOfG/l16PT+Ch7Jhgbm61VcWdhD3btTA+siDqQtZpngv3yki
	 r6oYhTtCf4ng/oHcCaZ6MLA4iJAajl1BATeZ1XdYDE87Hr3CeYZ6fqATA/AlInlYqR0Ga
	 x7CEIwmBb2F5dPdWtGclrwfrE9V27uZZsbXm42yzvaoS0lPs9rYtABq7neRdQzzMtQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SsKw+jHPjj94rz4MIwr3tH7WVjyFlR+rcKphZiUQfBc=;
	b=HUtvwkJohi9xQ03pAmIrPrrVNwp1gLtDr4YppWq5O8fUTnwceic1GPXIGyZxAwrlqLpC
	 DFyy7tYnZMAKOJjgjypLBVN23MVZlLkeiDQSWxyDxEkjFDmC6SJUGUJMvhAcCSLkUttQS
	 f1raEuVLggS202Mk+S75+xU//ALMPdSirGwO/68S6OcwXNKm4ryvBMmV5vKZyfoRRMP25
	 L+Wmg4WhbclUJcbEvru5gvTrgkDLFDmf+SSOj/TVauODP+VEmH6EpecXodKPmhliH44DQ
	 w+CDC1z1N5kGrk5QGN5qfD9kvCa+sv6M5d7ct4zSf0Tl1u/binLxbw3Balx0wypEYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pNrtbrOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A50C606A322;
	Fri,  4 Dec 2026 11:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pNrtbrOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A02A1F000CE;
	Fri,  4 Dec 2026 11:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382871;
	bh=SsKw+jHPjj94rz4MIwr3tH7WVjyFlR+rcKphZiUQfBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pNrtbrOvLhq7raixmhKd7YQFMmK6pmx27Vt9GgM49mUdkKXjq7qEX4oJoTmS01FyY
	 +LKvW4AjWhS8z3Y6QVUMs+1U73y4myToa9ta/yFAzWe43a8UmHfoQOu4CbWp9XOOOd
	 2dyvpYczmPmLn/HVX1SeIOY7AtUoJ67+vi6sSO7g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 589/703] tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison
Date: Fri,  4 Dec 2026 19:08:08 +0900
Message-ID: <20261204100643.424329235@linuxfoundation.org>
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


