Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916933;
	b=k64k5M7DzvhkmZLSaX2InDSViMSeNXI+W02mttiTJkcfh6jLvWPPsN8MXpehnlgd9kMf
	 A+oBBP+pImtnE/eBKn42dqDWWPawrDYgdP1h0aPIXg2aizrS2opM5sXX4LXhrV0GLCkwQ
	 ZwFtJEN1QTy6z+kXGJQCf8+ngBZJTn//vKCfAxyPApQmfF4nE9eEarm45PXDG9CUscb64
	 kV4w2Rya0W/GjS/g2gGmY8J2jzGeCG54qYkZ4+MavqJ1Wbf4VB7yGEas0gBhCXXN1X24X
	 jjk5TQAOzqHGuWs/rCOkA7g+CCR7PVPGVxTXe9xp1jIqfBz3TLSAxRH2lxOsNy4X0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kWEw+4/NJkbQjMT87E7cCaMrqtxz+21Gmm9eoDk22kE=;
	b=Yo3D7VcTmqid+cPoLHgM9XPgAHFAOxox8mxQIyjT26nhigr9OIWp6K3jk9g9yRtTv6Cp
	 SMutHzB39p+Osfv0921/VwxAuXuwr0FzRGOAOlQLP1GH1URrfeoxB3pbraAUgEHrhfawL
	 nsDGISL6oSxKfMurDH6JqpmXwITRfl5j1XtbiZc2HUOQEDCF7+ieaAAFydhnttR4gKOpT
	 +wIX/KRdUHNJC8NflBbEcimQ5RQOgJP7O+TczlUc/htUkOjH1ozG7KlwXB5lBY6/svfMm
	 jA7o0hCtYZryQb/Lc0uqhvDDAGwPM+bdUbSbc3EO9nb4wzltqOyOqrmBGpGx6Md9qXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zauPhAfR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C32606A327;
	Thu, 10 Dec 2026 15:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zauPhAfR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E22F1F0092B;
	Thu, 10 Dec 2026 15:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916933;
	bh=kWEw+4/NJkbQjMT87E7cCaMrqtxz+21Gmm9eoDk22kE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zauPhAfRa4FdodEGzdxN4POPRVMnwrMgypXz4T77WRYCzeaYodYis5bUD1Mn6WkQV
	 GeC8ZF3JnLXBGE3YEJrE+llBGtRVEIyUlwseGnLb0scnx5NZu17QMicRO07bICTZKh
	 KojnIySqIVMN24G6jKLkdCD62vseWNgR4wNAImqo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 050/443] tracing: Do not allow user events to add a system name
Date: Thu, 10 Dec 2026 14:34:13 +0100
Message-ID: <20261210134021.224347372@linuxfoundation.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 761a77e09577bc7e5fdaff1d11bbff3486a87bf9 ]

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
[ sashal: Adjusted the final user_event_parse() call context to the local five-argument form, since reg_flags isn't present in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_user.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index f4ab091d2e6a1..aa534b7aa1cc7 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -343,6 +343,9 @@ static int user_event_parse_cmd(struct user_event_group *group,
 	if (flags)
 		*flags++ = '\0';
 
+	if (strstr(name, "/") != NULL)
+		return -EINVAL;
+
 	return user_event_parse(group, name, args, flags, newuser);
 }
 
-- 
2.53.0



