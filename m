Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917600;
	b=H4CdymAwJIxNhDLcXHydrTtInQk+ZGYsHNYMcSTleCnGuxwtDfC017MVOQ3TckKJCNQ2
	 WMS/Jh6YqsfDxsNe1z9uC7+1YTBtlFm7tlbCcIJRClrXj6ajPWP4dhIJqBoeo2GtsUM+3
	 dKWdlueeXHzLtgZgzKGzV1nkOhYl1J9PBsz+aAJrVc3j3Kg5C3WVKdbm1vT4stYn4c2RP
	 dqh0KNTL+jBkWVxOA8nYC89ZTdN/mNENXN0d7Wb2C+qZiJxIi1KwpQxDfQmMS5hFiZgJ0
	 +G5OD2bv/dLzYFrC9AECyD7AKMaufeE1V2U2/q4VzSmRb23GUc+0ZQUe+xpQWg6xAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F4VM2BCHowq4lgFaSP5jag0hkS1xtQubS9ewuttBaUU=;
	b=ECHhmhdLn02HL4jUam1vqyK7P3N33dMH6wgqAmYa0wklVAGmgfsR2kBst7DQzo69K4La
	 vQl5lEUUOrZ9wtKHd9P3H1k7DdWbTf/c9XbfIaj+NdsKJC+9gN8QpIWshPb+2M+wL0e3/
	 nrjewxyvBJ6MC1ecjhQOQKYHvp6lRgb3U2GwswtC4XgGk4cw7R9xe/9gRkJeTV3O2BNGt
	 PeYA+ItR9pPxUMtSH43lOtPsa/JEsFMq+UBLYvMAV8rPFg2O4+Q6I5hNkQ0EHCYhjvyXn
	 p6ig0LCXk5lN4JvHqjMV4GHt3B0sns4fMA8p7pWHDtI5AtvqpycdZDOVZn5jiwRJ0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xg5k14Ir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F968606A31A;
	Thu, 10 Dec 2026 15:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xg5k14Ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768B81F0092B;
	Thu, 10 Dec 2026 15:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917600;
	bh=F4VM2BCHowq4lgFaSP5jag0hkS1xtQubS9ewuttBaUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xg5k14Ir3ao5QNyfW2lO3VlDSi7rzJp6rpo4hOCkBNRisPmXgXim1/wIKO58O+k/T
	 nNjo/I/sdTUAabE++BJVtvLQYq0e/ZwV6cdAtFCUwva7yOHZzpmlU9XEmAib2jx9F0
	 liJkF4GKsa+TXT5geHkOBWKe4BVijPYtGwZfDSGY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 270/443] kprobes: Fix double free and NULL deref in unregister_kretprobes()
Date: Thu, 10 Dec 2026 14:37:53 +0100
Message-ID: <20261210134027.292480254@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit 2053bac1d6e47b33fa2e570c87518395e64f7da0 ]

In unregister_kretprobes(), if __unregister_kprobe_top() returns an error
(e.g., if the kretprobe was not registered or was already unregistered),
rethook_free(rps[i]->rh) or rcu_assign_pointer(rps[i]->rph->rp, NULL) is
still executed. For rethook-based kretprobes, calling rethook_free() on an
already-freed rethook causes a double-free / list corruption in RCU. For
legacy kretprobes, rps[i]->rph is NULL after previous cleanup, resulting
in a NULL pointer dereference.

Skip rethook_free() and rph cleanup if __unregister_kprobe_top() fails,
and clear rps[i]->rh after synchronize_rcu() has waited for in-flight
pre_handler_kretprobe() invocations to complete.

Link: https://lore.kernel.org/all/179375031660.247640.6349602689169856649.stgit@devnote2/

Fixes: 73f9b911faa7 ("kprobes: Use rethook for kretprobe if possible")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index b74fb67fb0156..5a86f15baf492 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -2360,8 +2360,10 @@ void unregister_kretprobes(struct kretprobe **rps, int num)
 	for (i = 0; i < num; i++) {
 		guard(mutex)(&kprobe_mutex);
 
-		if (__unregister_kprobe_top(&rps[i]->kp) < 0)
+		if (__unregister_kprobe_top(&rps[i]->kp) < 0) {
 			rps[i]->kp.addr = NULL;
+			continue;
+		}
 #ifdef CONFIG_KRETPROBE_ON_RETHOOK
 		rethook_free(rps[i]->rh);
 #else
@@ -2373,7 +2375,9 @@ void unregister_kretprobes(struct kretprobe **rps, int num)
 	for (i = 0; i < num; i++) {
 		if (rps[i]->kp.addr) {
 			__unregister_kprobe_bottom(&rps[i]->kp);
-#ifndef CONFIG_KRETPROBE_ON_RETHOOK
+#ifdef CONFIG_KRETPROBE_ON_RETHOOK
+			rps[i]->rh = NULL;
+#else
 			free_rp_inst(rps[i]);
 #endif
 		}
-- 
2.53.0



