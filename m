Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387357;
	b=rRaMK2yEFPDKCgwKPeelLl3Dxs1OpN9uyZA1g0DWuvqPxzaOajYsPDzGqYR1Yh6aMUzc
	 K4m/cJuPGilCmoJwAtVBVc7u9dSMjFwsEna50MtUbxY7HYp6Gm4nejp0Zr/f6aP8odcLT
	 JQRQlLrgbs9hAM9bEFalPNALwahFansC2zWb++BXrm2lsekWKFHLo/E0voYTeGwcmwqlh
	 oSaeZUT3uYHEVYraGyu758xPuoRjo5e5CWNMTfg8hepPpsc4tZSONNMfhJXDAX5dPp3qn
	 qRX9tCBlAqq4yFo+bhJ06cpwKKI1vwAAL9CsU/hYe6VJ83Yzv1EuBo3qfNbolhXMUoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FJoDmUOv/vAhR175bI/QSgile808gHxPW+syx8IPtco=;
	b=4RdHqJ4gNmU3pnH62wDf9e4a12NTn0UC9+0PJHYUPQubmd0qX2UYEW1JClsUjwu7OynP
	 01mi/EZ0WDmTeVrB1Zt+0rGGcXIzk+S4PFrBhUAQ8ms3y7+fyBHEKhHRzKeAkubdee0jT
	 OElcaO3rsw2tVVA1r5qCZsINz/c6xeyAPWDGIxHcBescph58Z5sZX9RKXriPlscBOnN4H
	 nzXdILqV6MXEZusBSRsfnmYwCthFWJEY+uH1qi5/EchSpUPM3J7CFd8OUsI/wZFz/38Y3
	 z1Lv8UEBBqc/jEMhKMqEqS9xKzHJcfwkUmKoj9Gd9Q6KQ/NzV98TM8Cbvr25yCiubIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wYSypDh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5DE606A33D;
	Fri,  4 Dec 2026 12:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wYSypDh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DC2D1F000C2;
	Fri,  4 Dec 2026 12:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387357;
	bh=FJoDmUOv/vAhR175bI/QSgile808gHxPW+syx8IPtco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wYSypDh2+aidAf2hHONrD9sYak+TitrCG0PseWB8FkQzVNHTxlSOHix/lUHgD1uz6
	 cBuJdmmstb616g+NJ+R5VIgTqKEElFJOSkVmWQ55Hy0A2Ta5HOpLzshi47gTKWbpn4
	 Oi9/j01YbQrG/bZlI1OXOW3il2rUa28ykKwUG3vU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleg Nesterov <oleg@redhat.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0211/1059] coredump: prevent TIF_NOTIFY_SIGNAL from interrupting coredumps
Date: Fri,  4 Dec 2026 18:55:42 +0900
Message-ID: <20261204100649.740193597@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit a58d647acfdc62561f3570d114025b3bf38ae41b ]

TIF_NOTIFY_SIGNAL is used to kick a task in uninterruptible sleep to
return to userspace and run task work and then go back to sleep. This
mechanism works well but breaks coredumps. dump_interrupted() only
allows fatal signals to interrupt a coredump and the whole regular write
path going to actual filesystems is impervious to TIF_NOTIFY_SIGNAL as
well.

However, both the usermodehelper pipe and the coredump socket will bail
early on TIF_NOTIFY_SIGNAL. This affects the following codepaths:

- coredump_sock_recv() -> unix_stream_read_generic()
  The request/ack handshake is abandoned before any coredump data is
  sent.

- anon_pipe_write() returning -ERESTARTSYS
  Once the pipe is full this truncates the coredump.

- unix_stream_sendmsg() returning -ERESTARTSYS
  Once the send buffer is full this truncates the coredump.

- coredump_sock_wait() -> __kernel_read()
  This reports a failure that didn't happen.

- wait_for_dump_helpers() -> wait_event_interruptible()
  This stops waiting for the coredump helpers.

Such truncation is entirely invisible to userspace and all uapi bits
still indicate that a successful coredump happened. A crashing process
with a bunch of file backed mappings and io_uring thrown in loses most
of the coredump data. If the NT_FILE note goes past PAGE_SIZE mappings
it's gonzo.

TIF_NOTIFY_SIGNAL is sent by io_uring for the common case. And it uses
poll without sleeping so a completion callback runs task_work_add() from
interrupt context against the task that submitted the request. This is
the task that is running the coredump. Since that task hasn't set
work_exited (it hasn't exited yet after all) TIF_NOTIFY_SIGNAL keeps
reappearing.

A coredumping task doesn't return to userspace. The task work is run at
exit. So interrupting it doesn't buy anything and just loses the
coredump which is quite valuable.

Note that this isn't specific to io_uring. There's also
klp_send_signals(), bpf_task_work_schedule_signal(), landlock's tsync
and then  technically, kthread_stop() and the printk kunit test set the
bit raw.

Link: https://patch.msgid.link/20260824-work-tif_notify_signal-v2-2-6609e42b3157@kernel.org
Fixes: 12db8b690010 ("entry: Add support for TIF_NOTIFY_SIGNAL")
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: adapted the hook into the older monolithic do_coredump(), using explicit no_notify_signal_save()/restore() instead of guard() to avoid goto jumps over the cleanup variable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/coredump.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/coredump.c b/fs/coredump.c
index f92376a45cd4f..e64fe79f0e7ec 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -584,6 +584,7 @@ void do_coredump(const kernel_siginfo_t *siginfo)
 	struct linux_binfmt * binfmt;
 	const struct cred *old_cred;
 	struct cred *cred;
+	unsigned int notify_flags;
 	int retval = 0;
 	int ispipe;
 	size_t *argv = NULL;
@@ -632,6 +633,8 @@ void do_coredump(const kernel_siginfo_t *siginfo)
 	if (retval < 0)
 		goto fail_creds;
 
+	/* Task work must not cut the dump short, see signal_pending(). */
+	notify_flags = no_notify_signal_save();
 	old_cred = override_creds(cred);
 
 	ispipe = format_corename(&cn, &cprm, &argv, &argc);
@@ -848,6 +851,7 @@ void do_coredump(const kernel_siginfo_t *siginfo)
 	kfree(cn.corename);
 	coredump_finish(core_dumped);
 	revert_creds(old_cred);
+	no_notify_signal_restore(notify_flags);
 fail_creds:
 	put_cred(cred);
 fail:
-- 
2.53.0



