Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436967;
	b=4qm0XpFg8ae9vj08XJz3dtBupojwPGDWu41sFdjRLARf3vc3BGFCirTQrBGvk5TdXWMu
	 QiMkk9uwEuysGY/7HNwg/DcFUOzB7syu3lBv8Gf2zqohNyJl+LT4TJ8K/FAckF/xW29QC
	 JNsPRemkOVB+y07NiwOHF7lWosT0PlEmQYrCjvp1xu7Ew9sWPWvNSkB2BycxYs6r7SXAs
	 26SUp1i22hsE62QUHBk+eXqrVbXWPOnunKPtefKuHNF7roDlkaYNZQnQf+z7frmB3B+Ba
	 JXmawjJAKCnfrASX6gufsd9fu7GbdqkqSrbWR5o3poUWNvbr8+7ERwi5EVMcRY4/9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VKKj9AhJJxSYspRP2wWctovzB4O8+0g+qGuwGnCxAXY=;
	b=JJiBYc0YOuMSt5jz136RISCKkQ1uG7mn8qwelNr70RGATjFsPyHZc5OdUuyVtVJUjqaH
	 nNTeKcprT5+F7I4ec2jPV3SYQDZEs80DleX/nSq9bD4YVC7oklc18yP4l5Xqt6/iSoHi5
	 g4WxpG98v1WFkp/HBWCUG+bs8omkHBQLkXInnFKvb9p5fodYVIloR9XiU9WK8WH+J1Moy
	 7/9YKR9fAdsjJ64Ua7BA4jVSLVLtkbTpneEWwY1HvBDpuD37YQyWnefy7S0fXpqWCiNuX
	 4cbKWhm29CaBC3gn90xeAZpury1A9GGOLkQM7X037OnWxB9vlvJ99Qsx1e0SqQdPs9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4wqNlsA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C791606A33C;
	Wed, 16 Dec 2026 16:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4wqNlsA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3B41F01576;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436967;
	bh=VKKj9AhJJxSYspRP2wWctovzB4O8+0g+qGuwGnCxAXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y4wqNlsAjpCOLJ81esOldyvgPIZd8MywxiQXdvyozwP5Yx9dIUsbRTR/R43JZoewx
	 /5rGVDEdy0J+LtPbJXNMiUOInNk65U2Q2XecEG89OgwKEIwbfX3i8uDZNkV3OMYLXu
	 O3Kl+FRREARwkzXerOp0uXYRmZ/bgvTkjdBCy7Kg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 122/986] cgroup/freezer: test the freeze trap bit under siglock
Date: Wed, 16 Dec 2026 15:39:41 +0100
Message-ID: <20261216145332.526764136@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

[ Upstream commit 1af3dc8e128d80d1c537ffebe31f8ad3051e61fe ]

When a task leaves the frozen state while its cgroup is still freezing,
for example a vfork parent, cgroup_leave_frozen() sets JOBCTL_TRAP_FREEZE
and TIF_SIGPENDING so that the task traps again. It tests
JOBCTL_TRAP_FREEZE without siglock.

cgroup_freeze_task() sets that bit and then TIF_SIGPENDING, both under
siglock. If the task sees only the first store, it can return to user
space while it is counted as frozen, until the wakeup kick arrives. Take
siglock before the test. The window is a few instructions wide, and this
was not reproduced.

Fixes: cb2c4cd87874 ("cgroup: prevent spurious transition into non-frozen state")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/freezer.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 6c18854bff348..96f05dacb23ff 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -136,10 +136,17 @@ void cgroup_leave_frozen(bool always_leave)
 		cgroup_update_frozen(cgrp);
 		WARN_ON_ONCE(!current->frozen);
 		current->frozen = false;
-	} else if (!(current->jobctl & JOBCTL_TRAP_FREEZE)) {
+	} else {
+		/*
+		 * Test the trap bit under siglock: cgroup_freeze_task() sets it
+		 * before signal_wake_up() sets TIF_SIGPENDING, and a vfork
+		 * parent returns to user space right after this.
+		 */
 		spin_lock(&current->sighand->siglock);
-		current->jobctl |= JOBCTL_TRAP_FREEZE;
-		set_thread_flag(TIF_SIGPENDING);
+		if (!(current->jobctl & JOBCTL_TRAP_FREEZE)) {
+			current->jobctl |= JOBCTL_TRAP_FREEZE;
+			set_thread_flag(TIF_SIGPENDING);
+		}
 		spin_unlock(&current->sighand->siglock);
 	}
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.0



