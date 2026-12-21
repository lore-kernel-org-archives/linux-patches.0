Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869203;
	b=MkcqccOuWUJzwStS40aOGZUP62IDritMGl9l4TQSxTYzceZf5+1jM8/m5D+B7RleGsXV
	 AtWUQFdGy3UYoVMbzC8ecJjhVcDpSTfvb7wt9ny9gqAw8nWkXVCHlxhn0mkT+tYMCmYlA
	 hrNv4uF2tXxg+ogYTgZDgu3EwjyYQeR7CO5zxew2in2UzURUzWU3Zlb5WBRysRRccNIle
	 QLaKf4rHNuewam9tJm8q5zEXyA1G4rRxEaBEU2Bot9E+4qvLLmnMjjgD6HsqbdPHOkGOh
	 /93qoUZOztQ+ts7gatWCGMJkKIqYcrQezDaE0rK7ib8Uuz5GNTC0DoG0FQc9roO8kpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l+TF1wgC93pSvJad0Pd38VRyudtjAOO4JY2iImzsG1A=;
	b=4Y2ZoMKNKft8SbP3tgAcRuxSmxxuJKaDpRVY0NOI4Ab8FaIW7D5zSF236yhZMZv4X8qg
	 clI2VBkFUzAQM2QQQYseFjDDusrqY1dBla8E9rWD2yg4G6hhYCpy1pW3FURYFmvpT1HJZ
	 EoCTFnh0oVtrlmM782HA7yO0OGWj3RvMQSEgklk+2YFAp8UPfC1Vz+37N/lTmjB0ADMJU
	 ZVEw6994Z2JQ92tqiVeGkJIwuvqjwvJq1JwoDHLuw0EcfRExjEsDTnBh0tAhO50r5vk5L
	 0743jGQhl+g5yzZrMtkduBXhl3uDarqLJZGAvNZe3PgJhr4ExYk/RNkNGHDDt/1d2Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hmfywssP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A571606A31A;
	Mon, 21 Dec 2026 16:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hmfywssP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077AF1F000D9;
	Mon, 21 Dec 2026 16:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869203;
	bh=l+TF1wgC93pSvJad0Pd38VRyudtjAOO4JY2iImzsG1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hmfywssP4fp/LJGeouQxcIV7bOVFy5knsFPEYNVxifWqbSRiM7DYeGDlcoqecWvIO
	 YOSCItr0xlqKd4Nr5TgP9bNGHEB8iAHpbDs2SgYG/lslt0dS5w8FXxr/jb91hduEGr
	 Yeube0gXaZbjHSjvAt9zjpAav7BLfoLwB8YCefEs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 302/359] tsacct: dont read the leader of a reaped thread
Date: Mon, 21 Dec 2026 16:53:22 +0100
Message-ID: <20261221155113.056820673@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit e433a92d8656b827793a5c8ae06d9115e118abda ]

taskstats causes a use-after-free if a process exits while the stats of
one of its threads are being read.

bacct_add_tsk() reads the start time of the thread's group leader. But
taskstats only holds a reference on the thread itself, so the leader can
be reaped and freed in the meantime.

The fix used here is to read the leader under RCU, and only if the
thread hasn't been reaped. A race with exec can still give the wrong
time, as before, but it can't read freed memory.

Fixes: 0e0af57e0e91 ("taskstats: version 12 with thread group and exe info")
Signed-off-by: Chris Mason <mason@kernel.org>
Link: https://patch.msgid.link/20261208195337.14861-4-mason@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/tsacct.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c7c01..d8e941674fb13 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 
 	/* calculate task elapsed time in nsec */
 	now_ns = ktime_get_ns();
-	/* store whole group time first */
-	delta = now_ns - tsk->group_leader->start_time;
+	/* store whole group time first, or tsk's own if it's been released */
+	rcu_read_lock();
+	delta = now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_time;
+	rcu_read_unlock();
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_tgetime = delta;
-- 
2.53.0



