Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914811;
	b=uZ0vIpW43vgYSEdwqEnEhk8IQDaxqsAlGq4EqzOfSkstBIBWrl+waYYNU0SPFKZqbXwm
	 Fi1Iuo2+czV1OCmMGM+6AWbfeFliJ3zOGISNCXZ4jt+xODXRXxnGz1yTNJtCm9dZePhpN
	 BEtfgCuLN9v8QqFZpSTjlVVsMnvbxPmy1c65xlpRw91RPUciOc/Pn6dWlF8wX7fJpO2dH
	 oDKuylJpH0w/H4Q77XzdZdzCeQWqaS8VHfq6PCUr9YF3Yyl+t64nF+DuHPmh8qcsDhwYb
	 j6NjJ30TPfV5X8bSzIbBgJBnNJviwQXMYtRqS+ePFPNHBAzZI6IdlAld18p9k8vwFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z4qd5SE88MAXckRxiN391cn4hXj8XJm5+UKMStpldRo=;
	b=KyeVm8z1Ay9qwFoZvbXO/Gq5YSkwQNigoilzya428zaUvXlejeSF5xDAC04SlGx4JGNj
	 gTNxgw/TcOW8k1s/2uFm7HP41AxpLJCBBQWf0Rwz4I3fnK3mumo7CsXLOhdsYjW9p4Xc7
	 qbwbjPdCU+E4SrEmvyHEOmvFIyLgNKAGZiwQYbOYoLh8nCLKOvzJTRNWEuDNQ9JXVFkJ1
	 XvEZruBlxZ+tMLM8r+wJnr5+dpKlaZ3XiEJuUm7XkEfMyCYpbW4eq1j3qEwX1iMol6OQq
	 w3aFEkSnkvo6Q94N+2nTHL8CJD5zRGHUj3HfqR9jaiorsoz3XdsyXdk/LvZ/+uGf9QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P0Udzhax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF43D60A2600;
	Thu, 10 Dec 2026 15:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P0Udzhax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DC1E1F00A13;
	Thu, 10 Dec 2026 15:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914811;
	bh=Z4qd5SE88MAXckRxiN391cn4hXj8XJm5+UKMStpldRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P0Udzhaxup34UHnt49884MDtbs8Zsvjmsra/Hog/rQkdiPkj5btPZ68QyjvUhz3rz
	 AWhomN7thu5pD71c8Z9Jx3gf9mHnpfBBFD4fBmRCZdU92ajRkWhrel22LWONI4YDYT
	 jtw8n2NHH6yQt4l5WIF9Swa97xhD05EaGmPsvMeo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 401/592] kprobes: Fix double free and NULL deref in unregister_kretprobes()
Date: Thu, 10 Dec 2026 14:37:52 +0100
Message-ID: <20261210134042.469243306@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index e946036a84b54..b1b007d2c5ca4 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -2327,8 +2327,10 @@ void unregister_kretprobes(struct kretprobe **rps, int num)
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
@@ -2340,7 +2342,9 @@ void unregister_kretprobes(struct kretprobe **rps, int num)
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



