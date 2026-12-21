Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868948;
	b=AmUhyDRZIyUOVGlxs0zbR6N0kU+3qGJKqhAz5KmRQuSVNXJcyBEdQQpyJ2TpMVbvy3df
	 cGmKmAR6chHn+i7ZPpZtxywg8w04iyiJpZYD8VzPSuWYeHHIsBM4WrW/qJVutgOWIMTLj
	 bPvkWJ9EhZ9xfCAPNO6FvZILaaac/qb55wP7E17m0v9SuRTe+agv0ZL9/gb6GIJqBrEa/
	 tk5h2SnyJDAOPtCZDw8f/87y+g87C6pNsL1O5+Jl4IIPfPPnBHRlm1+HziI6G1ku+jUGR
	 VHC+MzESYwgIQkSwZVlzpiEbCfZZO5pv9LUM/+BDKwH/NVP6OiRl+K4EqXib8qFghYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XkHUuMVPaRFh6B/uK4h5a/yVsdZNT2Q9Jzx9wwZ742M=;
	b=So0zPxGsiYPq70smywV4oW3UZz11Qkak8PW16ZDjzAyQ3srtiwuG9yM0YsdWpcqwgzJN
	 yoq/Id0ZHPn2lIXcHFnTc9WZsAAuWEi31x4t9pV4veELyxraUf1cL/o06ZSGNH7GxLNIv
	 dfYqZiyEVQxDdTwuv1h8JwbF7vuNyTcwPxpxosibD/fI0I6Fx4f9VuKFuBXwJB7QIWSpG
	 1pwbGMtRfY4WM+0JfWXrCtaMG9krvu+VupKt7T9Pong4pEQXCjGGUktyqR3gZRVaK6Xdg
	 bk+3Z9cQME6KK6YR/1B/cqnZlhVcrJ3o/KrQYbbLdj+xz2WVxlKki8c7OTRmt/ez2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E4SnHgfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54A9606A31A;
	Mon, 21 Dec 2026 16:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E4SnHgfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33BF51F000D9;
	Mon, 21 Dec 2026 16:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868948;
	bh=XkHUuMVPaRFh6B/uK4h5a/yVsdZNT2Q9Jzx9wwZ742M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E4SnHgfgdnuklDMI/xpDVD2PZpOYR32Ip8jlA/pcqPYTLsS+ZTWJ8CAedtbnUuNRB
	 usYy7/k6fJDHMOEmT2uqHT5lEErF/gNDok8Z+shjVETlR1xSm96pdYXjPVwjwhFfpT
	 s6QQPedKrlaPzg7w3fj5t1vP1zjfxvzFSV4m56+0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yongqiang Sun <Yongqiang.Sun@amd.com>,
	Philip Yang <philip.yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 200/359] drm/amdkfd: reject KFD fd inherited across execve
Date: Mon, 21 Dec 2026 16:51:40 +0100
Message-ID: <20261221155110.713154126@linuxfoundation.org>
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

From: Yongqiang Sun <Yongqiang.Sun@amd.com>

commit e8a4c8ce53b52a870b92f100adc1bdb20a4e8982 upstream.

A /dev/kfd fd opened without O_CLOEXEC survives execve() of the group
leader. The old mm is then released through the MMU notifier, which
destroys the process queue manager and sets p->mm to NULL. kfd_ioctl()
and kfd_mmap() still accepted the fd, because they only checked the
group leader.

A later AMDKFD_IOC_CREATE_QUEUE then reached find_available_queue_slot()
with a NULL queue_slot_bitmap and oopsed in find_first_zero_bit() with
p->mutex held. The mutex stays locked after the oops, which can block
the release worker.

Require process->mm to match current->mm in kfd_ioctl() and
kfd_mmap(), so only the task that owns the address space can use the
fd. This also covers a clone(CLONE_VM) sibling that keeps the old mm
alive after exec.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 81f329a9bab1fe0c24e6daa3e758c20f9a71124b)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c |   15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3676,8 +3676,15 @@ static long kfd_ioctl(struct file *filep
 		ptrace_attached = true;
 	rcu_read_unlock();
 
-	if (process->lead_thread != current->group_leader
-	    && !ptrace_attached) {
+	/*
+	 * The fd must be used by the task that opened it, with the address
+	 * space it was opened in. A fd that survives execve() (no O_CLOEXEC)
+	 * keeps the group leader, but current->mm is then a new mm and the old
+	 * one is torn down by the MMU notifier, which also destroys the
+	 * queue manager.
+	 */
+	if ((process->lead_thread != current->group_leader ||
+	     process->mm != current->mm) && !ptrace_attached) {
 		dev_dbg(kfd_device, "Using KFD FD in wrong process\n");
 		retcode = -EBADF;
 		goto err_i1;
@@ -3800,7 +3807,9 @@ static int kfd_mmap(struct file *filep,
 	if (!process)
 		return -ESRCH;
 
-	if (process->lead_thread != current->group_leader)
+	/* Same check as kfd_ioctl(): refuse a fd inherited across execve() */
+	if (process->lead_thread != current->group_leader ||
+	    process->mm != current->mm)
 		return -EBADF;
 
 	mmap_offset = vma->vm_pgoff << PAGE_SHIFT;


