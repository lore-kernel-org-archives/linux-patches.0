Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382849;
	b=vg+o6eqArc2+XMMquMQdAWEY5JiqPJRpJAIJl3KZmFZTjqun6ZtUfwQ9ztvXFHrYSmfn
	 h/E9T7BG9iz0GHrhD4dNc28JhVkfZPOuSyPmJ6lCqEHpLAkj3r87iQQZP93Z2s7ZOSC6q
	 7EAy3t9uUqw8E5YFa7JiXYHbQHUWYfzeLyo+6kfCLuEOTazzvxjobH3KS/amYdlAkFGK4
	 oVDsxE4Gez9bdybeD5SVi0YsFI5/d1YnyaBdtLKvLJp8yq7viuT1OwC+UWf0agdg9XJs0
	 vcTGrxtcDgzD43YVDEaYdWHhxbQHHERnrtnNj9uyyT7/Df95jIsfv1jV+mO/DvkxiSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GwJPNBupDaaG+57u/Mm2XaBjDXc8iQOgivHIjwq3NPM=;
	b=i7R7V8Cwa20rqTMDkzOqUNWkxaxBhsK8VKAA9AL3Khrk4hfWG+fIn9lGax6n9l7BD85C
	 6bsNzBlmcV0BjbZ6QClR6hx1rvIUlidDC3CZ5wGJQCMTDBF0brO+GBqj8pgnZzGRlswTs
	 2KJLoS1P8oqvjpbJ9gJDHcd9Gjv6fCE4w5HYr42gFIRqv5A1VrPwITS5aJCRSIiG6b3Rt
	 //+W1tB89/ChDyruK0DtcIjdYyVUxM1VYyXujKfxfnJpHADbneA+HeS1cDGjcb0ZPP71z
	 2DvJD1NewmEx4iqOeiZg4OsQf11oiQPvNM551HNSwEFKu9r6N18FpXvWwIxYMTaEvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KVQwhhDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CE3606A322;
	Fri,  4 Dec 2026 11:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KVQwhhDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5C21F00934;
	Fri,  4 Dec 2026 11:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382849;
	bh=GwJPNBupDaaG+57u/Mm2XaBjDXc8iQOgivHIjwq3NPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KVQwhhDG3aAK5HQUVjswVpmdvY/ho/98a2dD+hLAcDOHp3id7gWQzWrLU0NM69sve
	 KQcmj+z7r8+KzxIrdcHDAnJnuuJvceNyO+GB6QL9IONrOckzbuCaSiQW7ySWTLWcv5
	 rNQ+ZXn+HuN9bJG3l2cigjvZdshAria9gqoJ5VAU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 585/703] tracing/user_events: Dont free an event that a dynamic event still references
Date: Fri,  4 Dec 2026 19:08:04 +0900
Message-ID: <20261204100643.319308235@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


