Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443033;
	b=kjFTxxuzw2ykYrdtu4BAdUo+LNLTVHVVvSJzgl8PHVLLnheq1SCGTZ8b4xxdoKqEOCnd
	 QT7TuH/SHD6gwiFQWd9fVp5Nv3dN2GIK0n5TMR2v0w82PNSlzUWQJ8J/rjPIJ0nVvklFO
	 tSSah9a97zx/Ik1tmD+0Gm4StmVJijVMfTkl5rRPmNEvnBwaDkmbXOMWhLQC8Pi/FmQut
	 Ho5o/2TUNBGYU23VtFfPIrtRgtVEYyZGUjIWtZbtG914fV9jTFeORjJsg7+5CxMvGl1+n
	 8efWn0h+pYKXr/jwFvwZZCFBPEz5bNDzVlojivAwM1C8EVM6XXibwG/NkOvNmdwEVpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cX1D024KrDH0htFX3/xTVa1G55/THYYBa7QNOkIX1Lk=;
	b=bDx98vuk388lPr5hXi3c5nQFoCpNwTIW4M+37G8tyLWgi2i0Bu/7uw+c14i6jGbwF7YB
	 IzPo6Jw/xFku8NRdkOPcxY0uOEQyE527XahMHT44zGXFBzocepkjuNUrqN0prt3TA9DQO
	 ocL1LdqhQTnhD5S3g8NBgVc2Q9M7zXY2uX9fo9z/fSK/3dZehNPsjmq2I8LiJEmGMMRqA
	 q6bOeLJK62s5Ry3RvB6QrRZ9wbxCBZxNwuaxMbXnM6yKHxo4QJEzzuYcKbE1lEhgoN+0w
	 FtPjAS9/mJikI8VhAO1gwezz1NXHzHLvaw1wSN/6tm60EOZPXZQWI8qg+Qn0f1Z3C7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yDJ4fYQM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8484606A320;
	Wed, 16 Dec 2026 17:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yDJ4fYQM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5141C1F00936;
	Wed, 16 Dec 2026 17:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443032;
	bh=cX1D024KrDH0htFX3/xTVa1G55/THYYBa7QNOkIX1Lk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yDJ4fYQM1XfGx7PdAuezY37JVJ/WqVj51XtRr9Ttg3S3IhsIxVfzE5wqXxnJJDkkj
	 C62cksqJQIut9Zc3PW9ZO6+o5W2nr6kh4nrjlP6Sw8s8viB6ODArd/Jj0A8mUGz3mp
	 69gCR3emF/ctUNWCp5/UqMBDMHhR6me0T9oWnwVI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Peter Zijlstra <peterz@infradead.org>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 249/631] ftrace: Use guard for match_records()
Date: Wed, 16 Dec 2026 15:47:05 +0100
Message-ID: <20261216145300.738097804@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 06294cf04500317c50b5b4c4c29440123cd15d48 ]

The ftrace_lock is held for most of match_records() until the end of the
function. Use guard to make error paths simpler.

Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Thomas Gleixner <tglx@linutronix.de>
Cc: Peter Zijlstra <peterz@infradead.org>
Link: https://lore.kernel.org/20241028071307.927146604@goodmis.org
Signed-off-by: Steven Rostedt (Google) <rostedt@goodmis.org>
Stable-dep-of: 4d0d96187340 ("tracing: Properly match strings that start with numbers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ftrace.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 8e19da45cf5a9..4fdfa321e1d0c 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -4359,15 +4359,13 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 		mod_g.len = strlen(mod_g.search);
 	}
 
-	mutex_lock(&ftrace_lock);
+	guard(mutex)(&ftrace_lock);
 
 	if (unlikely(ftrace_disabled))
-		goto out_unlock;
+		return 0;
 
-	if (func_g.type == MATCH_INDEX) {
-		found = add_rec_by_index(hash, &func_g, clear_filter);
-		goto out_unlock;
-	}
+	if (func_g.type == MATCH_INDEX)
+		return add_rec_by_index(hash, &func_g, clear_filter);
 
 	do_for_each_ftrace_rec(pg, rec) {
 
@@ -4376,16 +4374,12 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 
 		if (ftrace_match_record(rec, &func_g, mod_match, exclude_mod)) {
 			ret = enter_record(hash, rec, clear_filter);
-			if (ret < 0) {
-				found = ret;
-				goto out_unlock;
-			}
+			if (ret < 0)
+				return ret;
 			found = 1;
 		}
 		cond_resched();
 	} while_for_each_ftrace_rec();
- out_unlock:
-	mutex_unlock(&ftrace_lock);
 
 	return found;
 }
-- 
2.53.0



