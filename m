Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436257;
	b=w0j47IrUD3YZAnrw3hkdSyTxIV32Dfmwl49NjUAq3OLc4VrvYO376DF0DmPEaRl6YM5y
	 b8qnA+KGcfpdveO1r3WOlkSq4GAs89rS1+Ct5ghuoJi5y3YP5L2YRx4TJcWHIz+z3sO9g
	 KqXAiIQEV92Jzc6wEMPnBd9NrZit10DU77/ZKcYYKRu7aIdl62/LObaYxbOC6+lPyXAtW
	 rz2WTnNDv2nD9KrmM9Q1gfDTzATex9hSNfu2miktHpGFEH3KMHod4b9OYS+fD6FuGqnUM
	 5qaPsw0EsZJMAz2SG8VDhq3uwqtH22VUD8nuQc9gaSUEHFuisNLdHQRjpeWPooQ2G1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U6BRT6Ym7XspQYLgeO9c0j1YCV8whNUR1+pAJNMj8mc=;
	b=nk1549jzIkE9WAYo1ocHhlxx3f5VVcZQLUn5R08gzIM9V7Ma12VwGTd0xH479eTGfQy4
	 lDwwOC4xkb8JAtwyp9XzR6so1T8n5a//QPgm0VgKhoXqGCly4pQrGeBGzzBujL5mcWog6
	 DnpV4aPbuIm6dT9Mx2EjLUyaozH9BZ90w51rP8J2/nZL9KEyNTdw400h/Bchsvo9zEP9b
	 vVQngrQK7W49wb7qiotxLoQEMTD2XouMhLsgy0aXFRE/cBm4KKy42UlZWfEkjNeb444yX
	 NPzQq8P5/nv7Srtzo+fX3jiprQkd/QPiyTpIjpWCqu+Sx6GM7cPjJx5/9D9Z+tSGMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uWgtiI2E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6E9606A68D;
	Wed, 16 Dec 2026 15:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uWgtiI2E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9291F01566;
	Wed, 16 Dec 2026 15:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436257;
	bh=U6BRT6Ym7XspQYLgeO9c0j1YCV8whNUR1+pAJNMj8mc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uWgtiI2EZafxNp/vPtZKRJA9OTS9T75X25kQLVJtSLV9PLlagqGxwR0oexdkh8A2h
	 GXqtkz/Lp1FBx2/DRWXoJN7QVXrvQqmsksq3rfJcmFUUX7qN9hEH1Lcn3RzEOzUo48
	 tbyAaWEKHfqMuQ+Je5PfSOowefF9he62ZylslM8k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Phat Dinh <phatdt1116@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 7.3 0992/1124] perf/core: Fix UAF from remove_on_exec with perf_event_open()
Date: Wed, 16 Dec 2026 15:52:13 +0100
Message-ID: <20261216145407.637949302@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Phat Dinh <phatdt1116@gmail.com>

commit 4aa81df6bb45e9cf693c86849fe90d4e3dd85bbc upstream.

perf_event_open() installs the event into the target context and then
drops the target's exec_update_lock before linking event->owner_entry
into current->perf_event_list. This leaves a window in which the
target can exec() while the event is live in its context but not yet
on the owner's list.

If the event has attr.remove_on_exec set, perf_event_remove_on_exec()
detaches it in that window through perf_remove_from_owner(), which
does list_del_init(&event->owner_entry) on the not-yet-linked entry
and clears event->owner. perf_event_open() then continues and adds
the now ownerless event to current->perf_event_list:

  CPU 0: perf_event_open()          CPU 1: target task exec()
  ------------------------          -------------------------
  perf_install_in_context(event)
  event->owner = current
  up_read(exec_update_lock)
                                    down_write(exec_update_lock)
                                    perf_event_remove_on_exec()
                                      perf_remove_from_owner(event)
                                        list_del_init(&event->owner_entry)
                                        event->owner = NULL
                                    up_write(exec_update_lock)
  list_add_tail(&event->owner_entry,
                &current->perf_event_list)

When the event fd is closed, perf_release() sees event->owner == NULL,
skips unlinking owner_entry and frees the event, leaving a dangling
entry on the opener's perf_event_list. The next walk of that list,
e.g. perf_event_exit_task() or PR_TASK_PERF_EVENTS_{EN,DIS}ABLE,
is a use-after-free.

Fix this by linking the event into current->perf_event_list before
releasing exec_update_lock, so exec() cannot observe the event until
it is fully published. Lock order is exec_update_lock ->
perf_event_mutex, the same as perf_event_exit_task() called from
exec, so no new dependency is introduced.

Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
Signed-off-by: Phat Dinh <phatdt1116@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261103085641.3686424-1-phatdt1116@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |   15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14472,15 +14472,22 @@ SYSCALL_DEFINE5(perf_event_open,
 
 	mutex_unlock(&ctx->mutex);
 
+	/*
+	 * Publish the event on the owner's list before dropping
+	 * exec_update_lock. Otherwise a concurrent exec() can run
+	 * perf_event_remove_on_exec() and clear event->owner before
+	 * owner_entry is linked, leaving an ownerless event on
+	 * current->perf_event_list that perf_release() won't unlink.
+	 */
+	mutex_lock(&current->perf_event_mutex);
+	list_add_tail(&event->owner_entry, &current->perf_event_list);
+	mutex_unlock(&current->perf_event_mutex);
+
 	if (task) {
 		up_read(&task->signal->exec_update_lock);
 		put_task_struct(task);
 	}
 
-	mutex_lock(&current->perf_event_mutex);
-	list_add_tail(&event->owner_entry, &current->perf_event_list);
-	mutex_unlock(&current->perf_event_mutex);
-
 	/*
 	 * File reference in group guarantees that group_leader has been
 	 * kept alive until we place the new event on the sibling_list.


