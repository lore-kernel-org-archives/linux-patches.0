Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386021;
	b=zwufmty0KE8uAxtQJ7BKgK4R4BezaoNTZx8EhLF+aqHLa6TDqM5zQ94AB11ZTMBp15qv
	 gipK/8nakg4VAK0pyO8YE+XVIVLyvsH6U6PmfAh07JaDrm1V1sODEziLdt2PhPa/dxtNm
	 vJ4+HT8z+DA/aHyxcRrB7aAY/DfZx3tP7s7ZNIgoJqDAx7tThQHfI3LVut3Lg2e995BlQ
	 3KmXj7mEAAuByDX7xNbKj+SvII5FtcBbHTeHXGMe2RZ9nK42EC8dAZrPq8QxD52stjpLz
	 PrZQMMtOqMKxaJgRyeGysN4kLxZoB8QMT6+5lM909VFJR//cj7RoIU6HdzKMGlSGNRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EBK5BxoHORIdpntq5Mhl7suDGmGNpaV6WTYRZLmqXFQ=;
	b=5fyZcHJYzn6W4pkWSkYvzimB5F+5MTcbz6PQ3XgLrB54ttCrk4v7uMUcXDPtqcMT1V4M
	 mpqnKDk3CGP8wMACpukzcRn/usGZ22Hp1ApyYj9ntkAuw8ewhjJxn/OP/1ol5H1z+lC2f
	 XSpOZsZO7u7KlUB6gZToACkc5ijvnk/Nl6znbqiSEnL3+BkYFqoFmDyK12EEU6FnPnXSW
	 UPdHpyv30snVvlT7tdhuXWT+6+odNk2eVHb1qQtKKQd3mwj/X2XV6xBYMyioPFnFcnYGj
	 FbIVbpqFzKAH9vrY4L3OaCZJm0SFG9hHqdjsrLlk96I3EctO3GIEHPfAyMXjBDdKfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CrlRgFZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B09D606A322;
	Fri,  4 Dec 2026 12:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CrlRgFZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 989AD1F000C2;
	Fri,  4 Dec 2026 12:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386020;
	bh=EBK5BxoHORIdpntq5Mhl7suDGmGNpaV6WTYRZLmqXFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CrlRgFZ/OSavRFcAbjUg0kwyIKvVzLSO3JQj5cRt11ZD6922yNiBpROtcj/F0sQrN
	 piuBd8UIhfl3s0KlOZlPP378M4q7DVI/U4KGCB2aWz9JCr1KyLpAGDe6IGD6GMxX3L
	 F2yxLmApD3MA/LebgxZOuclSc6Nj4ZT7i2CNYSHI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0791/1167] kprobes: Fix error return and slot leak in __register_kprobe()
Date: Fri,  4 Dec 2026 19:03:38 +0900
Message-ID: <20261204100722.724927456@linuxfoundation.org>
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
index 8eb092fa66a82..ca3a756c7afe7 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1654,6 +1654,8 @@ static int __register_kprobe(struct kprobe *p)
 		if (ret) {
 			hlist_del_rcu(&p->hlist);
 			synchronize_rcu();
+			arch_remove_kprobe(p);
+			return ret;
 		}
 	}
 
-- 
2.53.0



