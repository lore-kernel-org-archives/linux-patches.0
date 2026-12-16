Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444794;
	b=PMDLUy8CJeWfoE4gO3hYHfGZkReyntI+XXtnQF2k8+0pOsR2jM120RWIeCUcIzeQkinW
	 Up2ueeEWWT3PxQG9FpL2lTgjiuN7N7IraKEWAiXZNcO1X+REPRTnLTruMJx89Cd5TS3Lb
	 cRZyseYeD/DvvLmm1178kaHZJglVVX7hMQdFRHZYTh9uYHjkLZiPys1Bs7NWVhY1QZ3Ps
	 ztmK70C56VTvK9zNY4Qbv5Y7+60ZW/+oG5PEDIf05XIfRJ9qWvmOkkbPJlrXnUv3HidbU
	 bz0zVL3Am9wIAgJx6FMuqNIJtsdKNkjqaGBf0j1LAR/hUSWVeB3os0OSzQdd8CKausQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FHaOIw3GxqIf3ICsAkAUOUsxFxnB5y9xd4xFcTNBlNE=;
	b=Q23U+WufcBIX3xAyDhCq4roRAa2lsdi6GQQz67Hk/nG5Q0O5K+QXFYkBGl20B9o2tfPj
	 VxIcPUV5oKbsv7WtdQp+T0R7RhbrLJnncDUqol3NVvYETiREwlqK3uEI2Tc8AbH6C5BCV
	 CR169zJ7qYSfcGlplakDgzVh/tbxvVxlXfvigqcTvKvug5HeVYBCGLWeKSuZ2UU2OPlOU
	 DJvylOH47G7rLYgMuXJnVuqLj2pCKOBr0qwZXzfkZDbzd6KYDEr2SfRkfV+aJJlOkF1PE
	 RcRYSxTlI+1ER5HdZLeFgtYIVue+n9TrF60elC7ivoYaAJmfJ/a3CF1kZfXz5d3V2og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tfve9egp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C838606A333;
	Wed, 16 Dec 2026 18:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tfve9egp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8766D1F00936;
	Wed, 16 Dec 2026 18:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444794;
	bh=FHaOIw3GxqIf3ICsAkAUOUsxFxnB5y9xd4xFcTNBlNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tfve9egpFVD8RMd8JxpSI6z9H4fcx7pZCj1TjADi0hfmtvzvcsZF6KJgz5Zp06M7H
	 exGpEHdolRGyGN9U6sdXU53I5IMpfoBy3RkTT3a2uflgEGqTtxdv0MxsXWiAHvWqto
	 lKwjVc1qB+Y9nJ31kzKM+7ppxIopUwZugygZZLwQ=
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
Subject: [PATCH 6.1 232/540] ftrace: Use guard for match_records()
Date: Wed, 16 Dec 2026 15:48:09 +0100
Message-ID: <20261216145252.684651705@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 2b276e948216b..5aea3cfbc735f 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -4231,15 +4231,13 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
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
 
@@ -4248,15 +4246,11 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 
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
 	} while_for_each_ftrace_rec();
- out_unlock:
-	mutex_unlock(&ftrace_lock);
 
 	return found;
 }
-- 
2.53.0



