Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916281;
	b=HBa4I5IxVCpXOM6ACOMCtoG13C9fpgMz7MhbKf+8sDKLlOfn4LqgAkBKlxF4dUzDyRxY
	 IGqEhJw28mTGlydYpwlhs7sczqgN47F+ZwpOhe1edj8I8ZHJ7+sRR4G1Nav9wwFIGVQL2
	 CCPtfnqAB0/v0FlCqME6+FPHlrAugkUvQYiNOOekZ4vCbumVpED9XhWhwSN+WPy+I65as
	 Gx+1k5/H7g/Jo5NODlpEW3v0EJPwFP2o29gzAVuamiyCNaAPQrZ+PWNNFT9DN/wZ9pA6A
	 /AjUa6a9M1LuGx9AwlrSjYb3ugTM689nfVrKGKYOLMb3f9QPo4rhFlpgzD3CGyEUkXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rn5S2cDIAPWryXijQAu/hMew/EiFiV1Auy2xfxZ1tGo=;
	b=VhM2FbOSKk9ki9VSUnRhEM85Tl2TxKa5bQW3EWmLoW2QVbBjbhUHP7WYEbBstAbBMywp
	 s3xoqU+lVmaMW5zAlraV9sVazyDCwpy0YAby7jjpwuHy8fAM/jXn5RnyA1nqnvdlDHJsc
	 YqjIEeI45WGX5YSROJGj8SDf86Msb4qIqO9A9sJT9jeRXjBA/QKU1RLu4Mih5R4W8PGdO
	 7vBztWYDwgZTOxXFoGjsdLVazCh/+J0HsVF0QG81NCuJgmVEkn+1KonYSwb3jX1cTTmXf
	 aEYHcSfOAYNZlYGbN/p43/Qn1HYAU71sKp+N6E1U0KBS/qlZ8p26Sn06ohLUYlhRTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lDDD4P/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4E1606A31A;
	Thu, 10 Dec 2026 15:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDDD4P/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926521F00A04;
	Thu, 10 Dec 2026 15:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916281;
	bh=Rn5S2cDIAPWryXijQAu/hMew/EiFiV1Auy2xfxZ1tGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lDDD4P/UsEDEDrHyUT9DK/7s65ZMQTYbDaJMYL5ZyvcvqpW4JEpEg0pkUhDuEIiYJ
	 RjrLBJiTRjEnR59aFLG1Ig6ZUPoTTpcErTbUsy5lcJHBzyGHfCuqSt5G23YMFPcjmk
	 ktdoehaamT8tpTA/iZwq1ypZ4nlJN95h5TsO/c/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 323/502] kprobes: Fix double free and NULL deref in unregister_kretprobes()
Date: Thu, 10 Dec 2026 14:37:51 +0100
Message-ID: <20261210134031.747456376@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index d7a6aa3bc9a1a..29fd4c15d71fa 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -2369,8 +2369,10 @@ void unregister_kretprobes(struct kretprobe **rps, int num)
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
@@ -2382,7 +2384,9 @@ void unregister_kretprobes(struct kretprobe **rps, int num)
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



