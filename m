Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386812;
	b=BverOOfbxs1iviocQwgmKSe6x6GOnXXSXYpgh7xPU+heNx8f0q9W1y/QWbjJlWtrgl2l
	 CDnYuW0ml/ioxsVTzwayh+IjEdRkKhAqUkPrB7SU4XKqk6Zg+s6vcpexf730NKX0V8bB1
	 xuODf6CRKs8n7O03eqxOhHDAEOQKUp3bKzVYDQzMrm8VPGh5RzfAJDQ92R9d/Ha9YcMXI
	 XJtwARno2ZKr3F79okETQvoD6u9nGXoXLwQMWt5k6tjbCLmdDv71wUYHRSWeKrm3awAkh
	 mH1gJALcDVOJHgOPO5SYdAkgnDEHbqYmDe6ZOhomhj80UtdfOw4hNyuEDdMIW1TSxiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xqoftHzOdQiBmIP3FD9MvfIbkpFAdgXLWv77E/JmjJI=;
	b=2duBG4KL4xxEzKVJUofL+5vwlkC75VfVW6sBd2HAQCI7Tvl8g+GLTziAuI30oYrKeAQj
	 GcdCACRgy1pgX87sFSS2eZRKxalURU0tAraMdpPW4DwkLAGPQirB7ZHQbJ59X1CtWNeyB
	 6lHPrFHbW83xWYqkJrYZTLReTQlG/RWipdBY93eXrk1rnn0z29rJKbWaH+FYhuZrhep8c
	 qh8JNsiDOIkpDLsAOwB83pp09tkitYKHK+T4p7Sf/qq0TRn3rgyhtv28RlVxsHGDeMPR0
	 WTebUv/7XJMmHlP/wILYOM1WD3qRESc/jBCG9h5T0MACAife6E8fv8G/7dk6Hu2Gzgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RbWNnQUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00CD606A322;
	Fri,  4 Dec 2026 12:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RbWNnQUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9FE1F000CE;
	Fri,  4 Dec 2026 12:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386812;
	bh=xqoftHzOdQiBmIP3FD9MvfIbkpFAdgXLWv77E/JmjJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RbWNnQUPOalIHs9Km+bwKFfSLapGr1kybsSTyle4hkwz6eJi8ADHbYQJqytnjbJjp
	 W3JoBiZXBexDYv+twMu51sdNhNVTdnDFBYTc7+tifFxiKuspzeXSiPQoyHEoKDYn4f
	 /ud7IpDA4il4aXknb4aVLuXsHgk/X0BJjhp+l0ws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 1125/1167] tracing/user_events: Dont free an event that a dynamic event still references
Date: Fri,  4 Dec 2026 19:09:12 +0900
Message-ID: <20261204100731.493934053@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
@@ -249,6 +249,11 @@ static void delayed_destroy_user_event(s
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
@@ -1498,6 +1503,10 @@ static int destroy_user_event(struct use
 
 	lockdep_assert_held(&event_mutex);
 
+	/* If there is a reference to a dynamic event */
+	if (trace_event_dyn_busy(&user->call))
+		return -EBUSY;
+
 	/*
 	 * Detach the fields before removing the call. Removing the event
 	 * frees the field list memory (trace_destroy_fields() is run on


