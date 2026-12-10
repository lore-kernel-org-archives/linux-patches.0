Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916930;
	b=QryfJim4Q89n07tLvzA+tyjT82xCr6FgdXxyjRxOWiIoSxy0/2kJHs5UeL3zidd968Jn
	 /hxsZvQ5LtU36jd+CFipgtdz1Yq0XnuPGaw7ly4nNc8uSWPB36C/heD0Ds9W7L9Bpvtqi
	 zQ/ZRLN26lXwQbO548i3GvB2HSoZ5XpkmSDoTDjIF4NokbF9wj/3bnQgRadabmUU9p9XA
	 oyzE354tehlLPaOSDf6P1NF4JJsaZIHaPyuD8QtuO7k3H8OTaW/DtnNrjJc5wBF3RZ9WH
	 dr+qgAozrzTZOcE4et8CRlfyIMK1ogdcHSiYAOaZWMDnY0CZ5jH5fJSh+ZsnIWJ5aAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3yu9bKxERZkbXkbmGshg6FrXwsLvattZm6AHO/IIP1E=;
	b=tDX0L8cUpHNRKwuoU9KZUBk4NDPzPVcxv5nIcSjSE7AFlM5WDCIq0BzoFqnhssKi/pS4
	 RRbIzVUKnAk4vxQIp9xvgvS3+Oy1D8rz0hZNG9/sN165BD+gPxMBkguyUaDul5SPSVHe7
	 1BxQHqEqpcGNSdOddigxvLsqi/RkN6vYE0MNGGTWG0T/F73YRtu6CbeqeO325NzVsyXqY
	 7Jr457TNoXcStlMOZvR/Vl4KOKb3Ny55wNWEeqr7PGQoe/bu8f3r6dH4WpyD5EwMTttHQ
	 b9ASV140qDu4lbQ6yX8MQ9L7q25mx+5lR47y8Blue3ywLzyeA2+tPg0sJdnhKP02Uxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KqtAPNsh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B7E606A325;
	Thu, 10 Dec 2026 15:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KqtAPNsh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF73A1F00A13;
	Thu, 10 Dec 2026 15:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916930;
	bh=3yu9bKxERZkbXkbmGshg6FrXwsLvattZm6AHO/IIP1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KqtAPNsht8XI/VRqLTY5qyyseMB9BUVMLVj19qx41IvwavBgbUroupWrPokA2WRo6
	 AIC/9gnvYQYlygKfoiX0UfHIdDE5PuUocaFOXv8o4h+inpIZWrCzacnek0daf8W6zJ
	 y63sHeqweUg187LWO573hT2k6CYWzUCyDhvyOh9A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 049/443] tracing/user_events: Dont free an event that a dynamic event still references
Date: Thu, 10 Dec 2026 14:34:12 +0100
Message-ID: <20261210134021.166415603@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Carlier <devnexen@gmail.com>

[ Upstream commit 0fbdc293697a5d72dc985e533eef5155a1b264cc ]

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
[ sashal: Dropped the delayed-destroy/persist hunk since that code doesn't exist here, and adjusted context in destroy_user_event() (no lockdep assert, LIST_HEAD(fields); int ret = 0;). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_user.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index 6186474c027fa..f4ab091d2e6a1 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -823,6 +823,10 @@ static int destroy_user_event(struct user_event *user)
 	LIST_HEAD(fields);
 	int ret = 0;
 
+	/* If there is a reference to a dynamic event */
+	if (trace_event_dyn_busy(&user->call))
+		return -EBUSY;
+
 	/*
 	 * Detach the fields before removing the call. Removing the event
 	 * frees the field list memory (trace_destroy_fields() is run on
-- 
2.53.0



