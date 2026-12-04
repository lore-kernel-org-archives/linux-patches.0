Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388640;
	b=PR0mBB06mhmwY1UYKTn+Cz/tY2otbP8w+CqSwAmubbHzFJnJr+o9a/vWN5LOAPwsQbn1
	 rYTHwZqbvHj/3KbGIDq8PX4b/NmZXNoIf+bgSbW7pCFBndr912LmJwXtoa97e5jXva2wF
	 ls3WO5b8TSgxQl4G/WMDL+D3WsV1esWwo4ho87Dc20DnveEmBHpwxxpfRR50JMF8yExtf
	 n+yw2jajSB47tOvkG9dvGlLuHtAw+3q7pjvA9uqKIc4OyK4MZYPr4gHja9MWo3RBUXhbH
	 Qu7VTpavRgSEE+UIw8cpnlBTl/uVd496VqSz8JONvPwHyOMzliz13HdBGr5P1TTEAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1KMJPKLi20sMnItXkC69FH396O9C8Jta80krF6yAyPU=;
	b=wlPjSdcnYVTHu+Dkho5yX5l6gVfnuLj9zB2r9kzSZqulom3xkm+vZUSTw8wLOYf1zTAR
	 +JcoSGu4SXqFboNN22ETb939MZbT0w1vt/Q/o6zUM6xvLS7Len95k7ie2A2e9lrj1nDtK
	 wWpZ0tlcluiAdlUDrGNcXyMQJIp/R5yXw5HTRaOyJO5AfuC591n+6Xwrmq8qjmL1xSkBm
	 uBigzEByoevwqFPylXwAXhcgbXypixeg+wZf433SNdg3PDNb1hwTzJRiDBRUp3sZKAWQj
	 BxrxmjXRX0Tdl/SthC13yua9+xLaf32+FaQXMz1jQZGbJvT8tafzZJQLQLo+aOezrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R2IjAj0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48531606A322;
	Fri,  4 Dec 2026 12:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R2IjAj0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44F0F1F00931;
	Fri,  4 Dec 2026 12:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388639;
	bh=1KMJPKLi20sMnItXkC69FH396O9C8Jta80krF6yAyPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R2IjAj0SRMs+zo1I+8/6mMZQ9fwIjuX8UG6dkEh9mhdNTMMcUvzxTEyM272b9rMS/
	 YK0VPnJOi2WpI77vEImUuHefNyOycq7VkEZ9pofagFKXacJjKOmJDoNXJGeukab6Oq
	 clP7QApiaP6/VkWZwE6ythEEOTc0fv+yt+uXbuMU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0697/1059] kprobes: Fix error return and slot leak in __register_kprobe()
Date: Fri,  4 Dec 2026 19:03:48 +0900
Message-ID: <20261204100702.031633770@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit 6a658cc2d605e5acf35e638c62f480460d5939cd ]

When arm_kprobe() fails in __register_kprobe(), the probe is removed
from kprobe_table and synchronize_rcu() is executed, but the error code
ret was ignored and try_to_optimize_kprobe(p) was executed, returning 0.
Additionally, the instruction slot allocated by prepare_kprobe() was
leaked.

Fix this by releasing the instruction slot via arch_remove_kprobe(p)
and returning ret when arm_kprobe() fails.

Link: https://lore.kernel.org/all/179375030756.247640.10859474201266455798.stgit@devnote2/

Fixes: 587e8e6d640b ("kprobes: Adopt guard() and scoped_guard()")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 7b3fe9307fb1a..1954834b79556 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1644,6 +1644,8 @@ static int __register_kprobe(struct kprobe *p)
 		if (ret) {
 			hlist_del_rcu(&p->hlist);
 			synchronize_rcu();
+			arch_remove_kprobe(p);
+			return ret;
 		}
 	}
 
-- 
2.53.0



