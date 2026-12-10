Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912122;
	b=IRse7N8qACHnpmbqo/R/4x7awMwd9yXiO9k3Z6mJFWm5ZPyVUu6J+PEiTqQrRDry+i3K
	 5YIyDtoqhrGfElybP84IL0wcenyhAvyLMCQ1DOk8D5awuotM3rkQIBfMit0FZ655DXZvZ
	 dZrKWtskdjAZdfACq/t8Sk0NlS8tp9yiREvO+qtR7PfOyj9eMqlPOiUABq5oRJhCXHxxg
	 j/WVMs/eIzgHb4w5JLg/OOF6trOgMSwT7wykqM/C6BAbrJtYrBogzyL7vLSVwHgjSDWHT
	 388lsBSL1BnUtxIAwTT4JjQtclEn3fxJ2EVox48BgwdosYfKfY8L48LJZkLWQxhpzFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3lRFBkkX6Rs0aKPKSiz0cJ0GMlhwOz84RnbrPx2FVF8=;
	b=fW200GTjPCogo067AhldRg8JaWm+Gq04W8oLnxHHYtuTSootlGpR6ghUx/Js6mgFkTCm
	 owMaSq4DMR69hHa+/4/cdPakFpvzbsh9krakIv7EWqXaPG+Iw8oHMyAUjohXCMs+m8xd7
	 TSlVClDn6PvHEs2AA3nBSLII1Mczu1d4HAO6ePMagT4mLNJUB7WwcdEtADP2NSj3Cp3IG
	 ovACviTFhakra0ozrnuTWb+eOVEUbnndBCIjswawAv6cBADGnJ1JdW1hSk5tA5vYUUQ9M
	 Z3VD1ZC4xGhwuP5lcQU4LPTnllescYJGaU2aht/UiKzKKLIaYGh36hT9rwh1SXC4frA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m0wBHUqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937B2606A329;
	Thu, 10 Dec 2026 14:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m0wBHUqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F321F0092B;
	Thu, 10 Dec 2026 14:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912122;
	bh=3lRFBkkX6Rs0aKPKSiz0cJ0GMlhwOz84RnbrPx2FVF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m0wBHUqx7XWr4csS60NGgjJoK/dHTvYhwSRuCo8dRFIGWzAlQFfNwbqU/eTe5+Jae
	 G1Rfn2wYXdXgbFSgyM4GlDlFPQqvcCl3hf2h65HWxZEQ0mtffmjb41Kr4zLhSV8epI
	 mkKwIpu2gn3toR8ic5cZLkbuao3qxfp3lnvlEdSA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Oleg Nesterov <oleg@redhat.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 202/588] signal: fix lockup in complete_signal() racing with mt exec
Date: Thu, 10 Dec 2026 14:34:34 +0100
Message-ID: <20261210134037.326816502@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Oleg Nesterov <oleg@redhat.com>

[ Upstream commit bcf94025ade670a86ed9876d61fb0864a1aaa9fc ]

Nickolai Zeldovich says:

    kill(2) of a process while a non-leader thread of it is in execve()
    can lock up the machine: complete_signal() loops forever with siglock
    held and interrupts off, and de_thread() then spins on siglock in
    release_task() with tasklist_lock held.

    The curr_target walk uses next_thread(), which wraps from the last
    thread to ->group_leader on the assumption that the leader is first
    on signal->thread_head. de_thread() makes the exec'ing thread, the
    last one, the leader before release_task() unlinks the old leader,
    so a walk that starts at the old leader stays on the new one if
    that thread blocks the signal, and never gets back to curr_target.

Change complete_signal() to use list_next_entry_circular() instead
of next_thread().

Other users of next_thread/while_each_thread/for_other_threads look safe,
so this patch only changes complete_signal() to make a simple fix for
-stable. However, in the longer term we should update next_thread()
or add another helper, but this needs more work; next_thread() should
work even when signal->thread_head is empty.

Fixes: d639cf4abb4d ("change next_thread() to use __next_thread() ?: group_leader")
Reported-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Link: https://lore.kernel.org/all/CADGQE7EusFrrSoBnhXhdE20tZJrp1EDe=2623mS8vEMY9hn53A@mail.gmail.com/
Originally-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Link: https://patch.msgid.link/auXxUSMHCh4vA3yV@redhat.com
Tested-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Reviewed-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/signal.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index 8fb8e03f39557..b0293062c422e 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -1009,7 +1009,8 @@ static void complete_signal(int sig, struct task_struct *p, enum pid_type type)
 		 */
 		t = signal->curr_target;
 		while (!wants_signal(sig, t)) {
-			t = next_thread(t);
+			t = list_next_entry_circular(t, &signal->thread_head,
+							thread_node);
 			if (t == signal->curr_target)
 				/*
 				 * No thread needs to be woken.
-- 
2.53.0



