Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444117;
	b=4Ogy1s0KHbV9sE5EnAPKPvFf0stS+FVMSLnRDiXR/M7FppgHmcugeqv/yCkEMNWsN8oC
	 PBfgXKkpqfrSLRKaEqCphKWW6yTweER9rwLEyfwxAdscn8P550FgNQFlHdGq9hZ8kzNN5
	 /wcxBr9Ozn+OpL/SA5SuLFC9AIprY2GfZfjj0LXGmglZ7KmJ3B6DlfFS0UoFD3HaOZ7y6
	 uvP3gBNfNO58s1oFagAo0ghj+hM+Q+tcXzmsZ2Wie7cQEVS4M3muK3T04h1pLBPsPTgIY
	 GV92jG6n3TEKdh5+HSWLAfEtuzKS+8bBiimCp+x3TQeK/2rEH+aMZfUOqx8lEIpbM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CjEQxuszzIhi/e9hwC4GLot5px7fUlsLKOGxPql34uk=;
	b=SLg9ZL7fJjwk3acjGgIEfq+gxRJQIU2osUXkDKSFtk1ceTid52QayV2gchIRi9vA9Abi
	 9KvgHqV4pBFaQTOiK5QYGbFC0DvkG5aLGZLpSWz+Q/srtVtCRrbf9GQglsUgYJhkGOL4c
	 pvrjpYC+cyZRNyYNmU/xh+Fm11wvocpHwizxCqnoV1Xr6XWviu2W31eupWNSbAn3dnlEc
	 PTjwq9jugeGWBcoPo1/E0ffDRPNiLW8QC/8uv3h7fBIvti98VRYwLpIlfeJgqAzyYDYa4
	 TsLfnG5LL6baHIZc11tb+oq0t5nDFk6wFZqhYlsqksC30J4yG2P5295zTBlpL3Wpb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mxs9XQfV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED80606A31D;
	Wed, 16 Dec 2026 18:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mxs9XQfV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895331F00936;
	Wed, 16 Dec 2026 18:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444117;
	bh=CjEQxuszzIhi/e9hwC4GLot5px7fUlsLKOGxPql34uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mxs9XQfVwyFeqGTjvcudVTDCstJ6hert2dS9BA9ZzHCRop1PUVKhaYn2/lzFWago3
	 NFcQiXpYdmb70WS9CvzL6PZjgU8GSZEavwDpMYO1FXCTmkIaMWgn4Oq12YsHRSNnI5
	 tHk4k0sYypV2GSeBtybt7S5rQGgUsEVMFkauCRBU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Phat Dinh <phatdt1116@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.6 610/631] perf/core: Fix UAF from remove_on_exec with perf_event_open()
Date: Wed, 16 Dec 2026 15:53:06 +0100
Message-ID: <20261216145310.460558040@linuxfoundation.org>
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
@@ -12946,15 +12946,22 @@ SYSCALL_DEFINE5(perf_event_open,
 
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
 	 * Drop the reference on the group_event after placing the
 	 * new event on the sibling_list. This ensures destruction


