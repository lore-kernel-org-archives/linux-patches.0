Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433206;
	b=4RTYNMA0saHzkOmUpPU3ezfWtENqTYkegBGzg4gEd13vK12bhSMPBT3xVer8D6m6XgfW
	 nXV8TriGhl07zSqQd+OOFo8FYWZqYPftJB21zeoV/M++6FnVQGhjn2U0gSyvaicQ2grvU
	 3cC2ykO8nkBcX1XkEwafMYuGqUpSMqHRmAc6jE0N7tJHNCy42nngnKWc/5zUpqcdT20Mh
	 BdVLXHCsDYbtC5+L0/PDkks8fImAMbXUwAiISx5e3yurkq00Yj50VDAuZLNNYCxOUVJ9J
	 iSAl0DWTWQbfal1En4QmRcYYzp4pgOOVjP8r/QBoJK2sk2U1bs5Z+/XR9YrFgJ+MbVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y3biU5v2H+KE5BfBdUq9ww13cceuHNW1gxWdBCVQONk=;
	b=VbgCCjTeATHjADF/0myW4o6K5l/swC4eiPEPwwRZklbEz/G4zbYIwTYU7ckaTvxKPVfM
	 2+EpEIS2cxydSD09wUkP1DPjUR1KDUO336TViM5+alk3nlOqERMJyhsno7vZME8MQ9z6a
	 dXvh2X9CMZKPbbU+6Pf6L8fc9S+7UGuzTZZ7kYOnyevMlSq5DxxkkjmQre6kpeozypsmS
	 oxvCA+Dq0HrQI+EkZqHJXkcaN7q0YKTY1XwPOthJ6eyyDN9gcinYDqXjHsgPu1jCL37W+
	 FDQ1S7vgoUkayDSBSTVg7m42Jz5e+njSiscGGBL5uDzvBv4mtVKc4/CSyGRF08W0Ebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jtl0MQ5j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99032606A322;
	Wed, 16 Dec 2026 15:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jtl0MQ5j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7841F00936;
	Wed, 16 Dec 2026 15:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433206;
	bh=y3biU5v2H+KE5BfBdUq9ww13cceuHNW1gxWdBCVQONk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jtl0MQ5jhWkQWIyk+whCrsBft0tac1BqY226gt1MUm0vd99XeVqwvRjc+62kSLX/j
	 Zq2iQbtyZ70IukZGxtLVqPgc5Xi/oKDuty3yABQU1mNU5jo4afRCJqHaeZ2aTMJHbb
	 6DeixajLiUEj+5WZNMlo/LUlflqB/Tb80opwSYEA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0115/1124] cgroup/freezer: test the freeze trap bit under siglock
Date: Wed, 16 Dec 2026 15:37:36 +0100
Message-ID: <20261216145345.495886473@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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



