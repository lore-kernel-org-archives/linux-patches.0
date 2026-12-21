Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869208;
	b=w46jRk4cJxympo0shGMeHhSiOr2lxdCHMeHvHS/PKSxiOvStHybml6BRdCpI8svjxRUZ
	 NZAEg5SiNkBnJAfb+tfb8J5Unse6w1Tfxx5MaXulvtYP9aGZb5do2uwNCkPAlSFx+gdCX
	 58WU/GnCww/CwbWLrsVFOfRrs6tLTudS2CTKffwLmqC4PaSqbL5JJcizHpSNwpiFHvcOU
	 GMnaymJCRWGUQNUQW3jiz77YwKAGbMLFhNBUked99GPgQ2+QkucmxGfJqwososWc4Al7a
	 wRknv7+KSs0ZvUDseDQ335JMyROtEX2PxpW9xMfjXO63x9jRq+dilqtW/5I/WuBmZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nmwEF1eZ0l4enocQtrThSPWLjFEIs+sI7/Gq8InDrOE=;
	b=hhvYA2FJRwR3vQ7JT0fYGYaKUv6x8UiTEsRQWOxWl5ZGR7At3jgVmV2pSw0y6lFa/IBr
	 AcGjWiE+Ub9yOExDvRbZ0y9m5BNMGvGMYbkyTnz+PCSPUiVSLWGScrdNc+cFlFnn8Mz96
	 SRP5dAjAtJ3RSlwShJN7e1aWU6+aSyeurn94vZ5nh2HswtqxeYgMjdjC9rEFWoF/pQJlV
	 eISLzsF5A9UPGZ43XeAhyWgcWKhP0cqoi5csdivW171bDwRtScZWlAf8I1O3ajJ54yfrS
	 BWlo58DMsuPPPOl0uLtUQcxtrO1gOQ13r27COE8N4bZPyhnhLn4AePlhSQd9gvQsNhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XDxLBZM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA7E606A31A;
	Mon, 21 Dec 2026 16:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XDxLBZM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0261F000D9;
	Mon, 21 Dec 2026 16:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869208;
	bh=nmwEF1eZ0l4enocQtrThSPWLjFEIs+sI7/Gq8InDrOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XDxLBZM02fNOXw7s8gE3YlWFUNj7/L5SE5qN3n31EmMJ5ECPRHdzSKGHItoU2B2sH
	 w+CsQ9WZFLQG9IwMerY4ITQth7uPG4/MUV1ul6ed+WLn4aY1ZsF+B7wkAo+/+V1Wpj
	 EM2lnyeYWsOvWuQ/bsMMMoWeFP+eAbVyPip7ciP0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@bacik.io>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 304/359] pidfs: dont report ppid 0 for a task being reaped
Date: Mon, 21 Dec 2026 16:53:24 +0100
Message-ID: <20261221155113.101152024@linuxfoundation.org>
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

From: Josef Bacik <josef@bacik.io>

[ Upstream commit 842781bc7f0a3e1a66ff1c1474b080d3aae9263c ]

On arm64 PIDFD_GET_INFO can succeed with a ppid of 0 for a task that is
being reaped.

__change_pid() takes the task off the list of its pid and then clears
->thread_pid.  The ppid reads as 0 once that is NULL.  But nothing orders
the two stores or the two loads, so pidfs_task_owns_pid() can still find
the task on the list, and then we don't start over.

Fix by starting over if ->thread_pid is NULL as well.  That doesn't need a
barrier, the lookup of the ppid has loaded the same pointer before.

Fixes: 172658cf6009 ("pidfs: don't let PIDFD_GET_INFO miss a reaped task")
Signed-off-by: Josef Bacik <josef@bacik.io>
Link: https://patch.msgid.link/20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/pidfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/pidfs.c b/fs/pidfs.c
index c3e12616cb6b0..7e9589783ef8f 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -497,8 +497,12 @@ static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
 	 * while we were looking at it. Start over: there is exit information
 	 * now, or a new task. Don't go by ->thread_pid, exchange_tids()
 	 * updates it only after it has moved @pid.
+	 *
+	 * A NULL ->thread_pid is the exception: the task was reaped. It makes
+	 * the ppid read as 0, and can be visible before the task has left @pid.
 	 */
-	if (!pidfs_task_owns_pid(task, pid) || kinfo.tgid == 0) {
+	if (!pidfs_task_owns_pid(task, pid) || !pid_alive(task) ||
+	    kinfo.tgid == 0) {
 		put_task_struct(task);
 		task = NULL;
 		memset(&kinfo, 0, sizeof(kinfo));
-- 
2.53.0



