Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910737;
	b=3dkQwOPUBfNtNj8gMSkO3jNg4Ih7G6/34xE4bx6214/PPkTC3aaeIGN/G/M9LY5NYpll
	 BA7OWjSwvGGiV3rHiaMHvcofp5ppEfOdngtH171Vgg79CJG4m816JHCajm7WXW8/gI/Cu
	 TEVitFU5cMiXiqSPsBGKPinE+ftbz8l65ToWHe8DrBTzsm6rM2LV3TX+fxhek6ynNM1Q3
	 n0YncIwJsRlKP/lBejZm8QFdc2B37QVxHnKnevL+VeDJySvDMJbFTuCD7cquPOmUA0Xc/
	 NV4w2GUPsy3Zm0zngYoQWjAO4tHMY2XaF0QenOYNTlY9FXXUUfwMoa/aYrR78zpsTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KlJZmgx5osPulpFTkR149psp14XTfAbpywo/RQnokmE=;
	b=wEmmDQF6DEZ8ocdKcMdwl3Ae0BYr6A/sagckR9AEEKMPfxxzjt7LA8hjzoVVqsuwtF3+
	 NGJZob7e+r5nKFZhCvd+C7KBEvcfQVEw5bv0tHU92/pBJRYQb2I/nAqXlRCnplgXuZGgo
	 kXPEYNw46mFHXxFYVmHj9P84npqFLAfy64JojlA+9Zsm8mN3KL6rlhnsFENXpLnCqdY+S
	 5p3+FEJNTpYsXbbzheQtD3ZCxslDyi+mST6xCvEEtA6rkGdcJ8cIIBHMKq2MgKPBuZDlY
	 jaj8FXzcs1f5t1pnhrJlf/q6W/CaDZvviZs0+J0OaS/Bsv03s4isxFue/Rmjf9+a5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f0Wn2bbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E759D606A31A;
	Thu, 10 Dec 2026 13:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f0Wn2bbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46A371F0092B;
	Thu, 10 Dec 2026 13:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910736;
	bh=KlJZmgx5osPulpFTkR149psp14XTfAbpywo/RQnokmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f0Wn2bbxRDIsxz6IC5N5aYoYC8h8ezo7BwIt69Ycm/Tdhw/sqG8RjpwQYUqHMhsEc
	 mnSvrK9Z2uPZpv8UcF3ELXJdlUlYuNRtxxmnnOyWrioPkmNSaUVQujPkK9SaQbuzXn
	 3Y1Gafc2gkE6wW86oI74dcnG1tZeE+P96sUar74k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 219/509] fork: Dont let copy_exec_state() fail before rt_mutex_init_task()
Date: Thu, 10 Dec 2026 14:36:06 +0100
Message-ID: <20261210134029.177944141@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>

[ Upstream commit 1c3668a2081d1f10832b7e2f488d2c44f50eace3 ]

Since commit 6b1c66c9cca9 ("exec_state: relocate dumpable information"),
copy_exec_state() can fail before rt_mutex_init_task() has reset the PI
state that dup_task_struct() copied from the parent. If the allocation
fails while the parent owns an rt_mutex with waiters, such as a
contended PI futex, free_task() finds the parent's waiters in the child
and warns with CONFIG_DEBUG_RT_MUTEXES=y:

  DEBUG_LOCKS_WARN_ON(!RB_EMPTY_ROOT(&task->pi_waiters.rb_root))
  WARNING: kernel/locking/rtmutex_api.c:538 at rt_mutex_debug_task_free+0x7c/0xa0, CPU#0: repro/75
  Call Trace:
   free_task+0x34/0x80
   copy_process+0x5e6/0x2550
   kernel_clone+0xd7/0x420

This also turns lock debugging off until reboot, or panics with
panic_on_warn.

Commit 08cacffeef8f ("ftrace: fork: Initialize function graph state
before copy_exec_state()") fixed the same problem for the function graph
stack. Move copy_exec_state() down to just before copy_creds(). That
restores the order from before 6b1c66c9cca9, where copy_creds() was the
first step that could fail.

Fixes: 6b1c66c9cca9 ("exec_state: relocate dumpable information")
Signed-off-by: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
Link: https://patch.msgid.link/20261103002157.219277-1-christian.aurichzm@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/fork.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 8067bee599574..d13fc5a185fad 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2141,9 +2141,6 @@ __latent_entropy struct task_struct *copy_process(
 	 * free the parent's ret_stack.
 	 */
 	ftrace_graph_init_task(p);
-	retval = copy_exec_state(clone_flags, p);
-	if (retval)
-		goto bad_fork_free;
 	p->flags &= ~PF_KTHREAD;
 	if (args->kthread)
 		p->flags |= PF_KTHREAD;
@@ -2174,6 +2171,13 @@ __latent_entropy struct task_struct *copy_process(
 #ifdef CONFIG_PROVE_LOCKING
 	DEBUG_LOCKS_WARN_ON(!p->softirqs_enabled);
 #endif
+	/*
+	 * First fallible op. Must run after rt_mutex_init_task(), so error
+	 * paths never see the parent's PI waiters.
+	 */
+	retval = copy_exec_state(clone_flags, p);
+	if (retval)
+		goto bad_fork_free;
 	retval = copy_creds(p, clone_flags);
 	if (retval < 0)
 		goto bad_fork_free;
-- 
2.53.0



