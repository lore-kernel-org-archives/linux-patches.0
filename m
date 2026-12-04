Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386828;
	b=GFMe/bV0AHrt+gPfM/kFk2ajt9jGTB5PwaZ4XW89f6u/X69x2hGv2qetfqTvcA4ZkkeU
	 hvUhL78R8SLZemHMHbNf9PbTrmbIkQVtfb5CfypGj283IRHtxeQCHx5y/WQEESzpFn1C1
	 4hrRC2GVqAg/pOuQzubMEuAVFEoqUKXQiPN7EOnUxZlrk2/+311H5X4az/Cn3ElHyIIDC
	 oNt+pX5SJn0tXoTbQxVyLbC+fnP8qe0cFENP+AoitvODKFFWtbn7CvIOgVpjyLXBHC0s8
	 pvlX4Vm1icfSjiwaDoXxhk8Bodjtx4uyEWnD0VEF8c9Z72Bg1GAL6myLYAGZu+ojVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F7eXD7vrssNn0k43UqPq8my8EMSlN7NjN1hohasYIHg=;
	b=34GpFZHdjn366TrJGvHriCSeBUygVyJjZJ211Eesr/gj1I+ThQ2/q0JlPGi7nizC8jCK
	 UraiK8YFFTd4yt5lUwUOUm+Uz97wfhvROtJCHoZ185tBZjm3wXr4CEMgi/A7SznB0m8Ym
	 TalgghgR8syCnoTi4GBOQpm6DU+WsGxs4AXVnEUteLT8QVOny+Rf+chD8DlLAMq6flVZu
	 fEd7BUuhd3gEyb3bmm8/8iv8raUmIN7UcN/HzX3vpE2HhgbbAsBlRtvlUV7ajfc5FdyU6
	 ERVzl9az5wQtBxj4eOlcfb31CMoTbGrMSvx5WefnjlhMVOjmvRU9O/Lb6YVnI4wTcYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+2HFAdq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CD9606A322;
	Fri,  4 Dec 2026 12:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+2HFAdq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03E0E1F000C2;
	Fri,  4 Dec 2026 12:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386828;
	bh=F7eXD7vrssNn0k43UqPq8my8EMSlN7NjN1hohasYIHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1+2HFAdqQe/QKrWte5e+Y50nBBxB4nKodKOHzw4Ps08NzqVgLMK+y8l+9w3i7zGCS
	 hRR1LiB0XiIbn2bCfttROPkix9p4o6Uga5jrqaxZvPvToRpIgm76068Y8M3r6SCmee
	 1wyew7aEGi01i3/UYhVooFZdRknC4YoNFoq4B3JQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 1131/1167] tracing: Do not allow user events to add a system name
Date: Fri,  4 Dec 2026 19:09:18 +0900
Message-ID: <20261204100731.646364451@linuxfoundation.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

commit 761a77e09577bc7e5fdaff1d11bbff3486a87bf9 upstream.

User events currently do not support the addition of a system name, but
the parsing does not check to see if one is specified.

A kprobe can add its own system name with the following command:

 ~# echo 'p:mysystem/kprobe_event schedule a=%ax' >> dynamic_events
 ~# ls events/mysystem
 enable  filter  kprobe_event

But if one tries to do the same with user events:

 ~# echo 'u:user_events/test u32 a' >> dynamic_events
 ~# ls events/user_events
 ls: reading directory 'events/user_events/': Invalid argument
 enable  filter

It corrupts the file system as the event added had a '/' in the name.

Until user events support specifying system names, just return -EINVAL to
prevent the corrupted file system from happening:

 ~# echo 'u:user_events/test u32 a' >> dynamic_events
 -bash: echo: write error: Invalid argument

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261118122520.4a689710@gandalf.local.home
Acked-by: Beau Belgrave <beaub@linux.microsoft.com>
Fixes: 7f5a08c79df35 ("user_events: Add minimal support for trace_event into ftrace")
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_user.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -1022,6 +1022,9 @@ static int user_event_parse_cmd(struct u
 	if (flags)
 		*flags++ = '\0';
 
+	if (strstr(name, "/") != NULL)
+		return -EINVAL;
+
 	return user_event_parse(group, name, args, flags, newuser, reg_flags);
 }
 


