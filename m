Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917811;
	b=jLKpHKNzDbe2lvbrWkSDltFpW7ReGnj0NPmbZEqP2qFYKnIPuYWZMMunxV9KPcDqD9WE
	 8ApsMr2rNxCHS3etFAemdgnH8su366Fzerc+b+pyj4/CLVrhjiGz387ZuImWSCb25QmVL
	 ZshlC4f/+JSc/jeRGb5zoIHQyOseJ7m6u91lQ8RawvygrisD6YJOf5fagWPDpQQc3UWqr
	 pHNfpFnenIhD+LTqn0RdPK+Gs/gLqkurtRKC5fLMNUNDFc4RyQkacg7T/kd8qg0OPfneN
	 +oSqa/2G+6bQORDSjXCgrJJdfnyYdlVBG5MOQVcz+bvQhl8zJTcNJqxYDdAj//6zavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TVjwQldPLZc/QxdxeE0/7n/OXuu88xA2xwDw3XYrQ/g=;
	b=mUvWDY4TQn2LVoou3THtEiEieHiN5PRoHfQp4Sf24zAP9VmVSQegPZHE9f2c4tZawijt
	 IorEyjT6KJTPONCxCkLAsufwb4WFjykgASs6/2ZkQe/Ot1cYJg77fZByEU9YYNDvKGmmQ
	 2ygJMby8+yoOMLL0SRfqxpJhsNG1wtoPufdEzxvKIFXAZAIiOdKItxQmFbVyYMpYSuuck
	 16HmToT8UDwp6IgHfi5V3r3RUUfAqAZANR9Fh/hjcVk4Z8AO2sEzaSsuOsIH7ZIkPntGn
	 N/aTonmESnEZEUBrY4NPFYqcBiZFy10x1BdtSRNVCouV+dkbNbyj6Ze0u8oEFXMXkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yXhRXMQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DD5606A31D;
	Thu, 10 Dec 2026 15:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yXhRXMQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF601F00936;
	Thu, 10 Dec 2026 15:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917811;
	bh=TVjwQldPLZc/QxdxeE0/7n/OXuu88xA2xwDw3XYrQ/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yXhRXMQNMZGwq7j5U9ygOrTi3aoHi524db1j5qGW0ZrLAH6NXkMyISfGsnmELT/5g
	 TDC08g8DrAIW8CewKiObtnApIn7bZJw6vXajxI8BfvBeP01AqBSyu/e6VXKdz9yFCn
	 zJtd7stcZKSiPObjc1H05oYgeOvmJCqg+CIb0Wp4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhiyuan Zhang <zhiyuanzhang912@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	syzbot+42984127d45ad96219de@syzkaller.appspotmail.com,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	yangwenfang <vicky.yangwenfang@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 363/443] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails
Date: Thu, 10 Dec 2026 14:39:26 +0100
Message-ID: <20261210134029.746345216@linuxfoundation.org>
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

From: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>

[ Upstream commit 5158f371faceb185235ba42882e67a840cfd7f48 ]

syzbot reported a kernel BUG in the ocfs2 write fault path:

  (syz.0.17,5578,0):ocfs2_write_end_nolock:1945 ERROR: status = -30
  kernel BUG at fs/ocfs2/mmap.c:106!
  Call Trace:
   do_page_mkwrite+0x147/0x310 mm/memory.c:3879
   do_shared_fault mm/memory.c:6145 [inline]
   handle_mm_fault+0x1a53/0x3750 mm/memory.c:6943

__ocfs2_page_mkwrite() calls ocfs2_write_begin_nolock() and then
ocfs2_write_end_nolock(), and uses BUG_ON() to assert that the latter
returns the full length.  But ocfs2_write_end_nolock() can fail: since
commit 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before
ocfs2_journal_dirty() in ocfs2_write_end_nolock()") it gets journal
access to the inode buffer again, because the handle may have been
restarted since ocfs2_write_begin_nolock().  That fails with -EROFS or
-EIO once the journal has been aborted or jbd2 has seen write errors
on the device.  The syzbot reproducer gets there by shrinking the
backing loop device to zero with LOOP_SET_STATUS while writing to a
shared file mapping.

Handle the failure instead of crashing.  ocfs2_write_end_nolock()
leaves the mmap folio locked, because ocfs2_unlock_folios() skips it
when w_target_locked is set so that it can be returned with
VM_FAULT_LOCKED, and do_page_mkwrite() does not unlock it either when
->page_mkwrite() returns an error.  So unlock it and fail the fault;
the faulting task gets SIGBUS, like for the other errors in this
function.

For an mmap write ocfs2_write_end_nolock() returns either len or a
negative errno: inline data has already been converted to extents by
ocfs2_write_begin_nolock(), and copied is equal to len.

The BUG matters for local mounts, where the filesystem is expected to
go read-only and keep running after a journal abort.  On clustered
mounts ocfs2_abort() panics the node anyway as soon as it notices the
aborted journal.

Link: https://lore.kernel.org/20261111023444.22688-1-zhiyuanzhang912@gmail.com
Fixes: 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before ocfs2_journal_dirty() in ocfs2_write_end_nolock()")
Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+42984127d45ad96219de@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=42984127d45ad96219de
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: yangwenfang <vicky.yangwenfang@huawei.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/mmap.c |   12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

[ sashal: Adapted the unlock call and its comment from folio to page terminology, using unlock_page(locked_page). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ocfs2/mmap.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/mmap.c b/fs/ocfs2/mmap.c
index b9c4d38135633..5978c34ea43cb 100644
--- a/fs/ocfs2/mmap.c
+++ b/fs/ocfs2/mmap.c
@@ -103,7 +103,17 @@ static vm_fault_t __ocfs2_page_mkwrite(struct file *file,
 		goto out;
 	}
 	err = ocfs2_write_end_nolock(mapping, pos, len, len, fsdata);
-	BUG_ON(err != len);
+	if (err != len) {
+		/*
+		 * ocfs2_write_end_nolock() keeps the mmap page locked so
+		 * that it can be returned to the VM with VM_FAULT_LOCKED.
+		 * On failure nobody else will unlock it, so do it here.
+		 */
+		unlock_page(locked_page);
+		mlog_errno(err);
+		ret = vmf_error(err);
+		goto out;
+	}
 	ret = VM_FAULT_LOCKED;
 out:
 	return ret;
-- 
2.53.0



