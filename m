Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384101;
	b=CcR4nEsoTFnzevtiaAdKscv/h3MdjtNtAnBq+cnNq8fQceUYEa8IAAt330VhgsmJ9BNJ
	 QptVZXplMk0uRvtKxNZlL2I7AhwN3E47MJkd3wECPKiz13VNawWekKbESh4NDjCJAGIFs
	 tSkHszGumBTkpxucdjq7zmLdzMz1dm4rtWLIQTwG7OIvXN5M4cr7hon68Fl41nre00pD2
	 74XClHt+ZDQce47h5U0TAOe7giJCWWvgz4qOYJSvvXJNLEqbugZvh9775SkUs9vOuLf32
	 D14FecsoaueKl+JMCop+xNbqTSU4XLBlsX8nNgQZmziyfnO3EdccthKJ6meh05Sk45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uf8Be3gMBjG4tA2tQ5YJ09X3nk2HdWLadh5Yj/O4Nyg=;
	b=ugk1r/Dg8liyILlHu3GtYAMNGHGKzo3kj5GgT+q7357zB6Xc7kef8mcgRZqlLLLoLCBK
	 b9HNoY+p3qp1Prevocmn0S99I22Xd03NtUsBOrrAqyE+/FCyF3zawiidJXinBI9fzYrBB
	 jGWeta/kQ0f0txKia9II331/xhGBwD0QJTVHMnEv6n7BgvpKY0Uk8tlKyn4HMLtIgjEeD
	 wtHV443uAJBOOrvEYtcvo+E6r6CHZLfLFIChVZDLqut5g2ZQj46rb9ZwWv56nd441+/3t
	 Ko5nRtEDtlUJryRRn5fQvr5ecjRGQx0O+4iZnLNKDBAHigUTkm4UVmsfUqKyZU/aUnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L57DlwI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0078D606A322;
	Fri,  4 Dec 2026 11:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L57DlwI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE661F000C2;
	Fri,  4 Dec 2026 11:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384100;
	bh=Uf8Be3gMBjG4tA2tQ5YJ09X3nk2HdWLadh5Yj/O4Nyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L57DlwI+2SIOBG3tdXnn6Es8sWE1O/gCoP9gFd4Q0anhhr8eT4xiwgXCUOC8K3ro9
	 l06zcxTn8t+xTq/DgngxRZOMqjMhNYrhveSBfSFbN029NL3125c3I2z1tYSJMgQpML
	 UVUZq8G4qNUADeYTTkbD+zJyj9Zi+EAKzQ4Yzjm8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 495/555] tracing/user_events: Dont free an event that a dynamic event still references
Date: Fri,  4 Dec 2026 19:08:58 +0900
Message-ID: <20261204100627.868857730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: David Carlier <devnexen@gmail.com>

commit 0fbdc293697a5d72dc985e533eef5155a1b264cc upstream.

An eprobe takes a reference on the call of the event it attaches to,
and kprobe, uprobe, fprobe and synth events all refuse to go away while
trace_event_dyn_busy() says such a reference exists. user_events never
checks it, so a user event can be freed under an eprobe:

  echo 'u:test u32 a' >> dynamic_events
  echo 'e:ep user_events/test a=$a' >> dynamic_events
  echo '-:user_events/test u32 a' >> dynamic_events
  echo '-:eprobes/ep' >> dynamic_events

The last write drops the reference on the freed call.

If the last fd of a non-persistent event closes while such a reference
is held, the delayed destroy now fails. Mark the event persistent then,
so it can still be deleted once the reference is gone instead of being
leaked.

Return -EBUSY from destroy_user_event() in that case.

Fixes: 7f5a08c79df3 ("user_events: Add minimal support for trace_event into ftrace")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261031212453.16116-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_user.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -256,6 +256,11 @@ static void delayed_destroy_user_event(s
 		 * attempt to delete it later.
 		 */
 		pr_warn("user_events: Unable to delete event\n");
+		/*
+		 * Keep it as persistent so it can be still deleted
+		 * since nobody own this event
+		 */
+		user->reg_flags |= USER_EVENT_REG_PERSIST;
 		refcount_set(&user->refcnt, 1);
 	}
 out:
@@ -1516,6 +1521,10 @@ static int destroy_user_event(struct use
 
 	lockdep_assert_held(&event_mutex);
 
+	/* If there is a reference to a dynamic event */
+	if (trace_event_dyn_busy(&user->call))
+		return -EBUSY;
+
 	/*
 	 * Detach the fields before removing the call. Removing the event
 	 * frees the field list memory (trace_destroy_fields() is run on


