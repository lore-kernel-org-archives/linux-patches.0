Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385804;
	b=n0I+ymk5Z5501nYHvWE9BALQSHIsjjyrU6HsboChLhWd33yqn/JxYbdq9Z906MXaM8HF
	 KFhKg7A/HW+oYQkiLaqJC5TiSkfBJGbT/Bo/sRtCH6PdkRxi8S+lhhleFDQYnjpw4T3Tn
	 W8wJjUK7JSyTE9vBB5/5RrrVyGJ5xcVGDNOjaNKBLhNi6cEZQqgIslH/fW6ez2FwCzQPh
	 66libpVKgAUIbXgAXgvpNZ/aFy/sVp+WtrKS3PX5QAr6uDGAowlDMkCgaDHxo4ix0zfKQ
	 hpCkJers2HDxNU1s2R0zVVYE5tO6udSS+q97ReFnVLXKThUftt4zrZHK7XgfKC+Mlxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lr3vjnmZc1dn5uHCAI9maKzY8l3aSnY3ZRVNNYLlxiU=;
	b=Lnbgr4AcATyJGJXS1OVLtrTB67jXcLIuW6+ci8gyV4J0uCHkUzNA8VtOqaCwdVQaxeK4
	 VTiZXfe7+Zmnrj1Eftcbun5iC2CCin+nnwbqzdMPDUsJ6otWZCqeYGScL2ea21h/qbYt5
	 dCpuO7YTCCXAI3epEmhDYtbhfUvBo1UIw3bEiHXKeGYuDocT/hZCeFLa5RrKU6Ff5aL9N
	 1WCh4vLRXamBhPEmBr78ebtvLKx99QUh9Mlzg0yuVio/pnFt3KYvd4dUS+CKL+qSYR7+e
	 4oiw6Robgf3ASC4aGydhUD520+It+4dDjyiN+jkUMaTA8S1FwVomebiOmjEHXukyFvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wbVIeaG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7880606A32D;
	Fri,  4 Dec 2026 12:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wbVIeaG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086211F00931;
	Fri,  4 Dec 2026 12:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385804;
	bh=Lr3vjnmZc1dn5uHCAI9maKzY8l3aSnY3ZRVNNYLlxiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wbVIeaG0zw4lR4s+VICTro8Q8oUqfhpHqcQ4ZMILtspvbVZQ8F3heHcmSfklboUMX
	 afJxbGuWyZxm12zC+tO75jxUuvRbP3BRDZ1Xi2vgPKA+26vgRxRSgP1CsH0+GcNoet
	 HYABqVFXq9H8dbXdaUZbiZTtAa8FAmdQEi1twnHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mani Tofigh <mt4022@columbia.edu>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 0700/1167] nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()
Date: Fri,  4 Dec 2026 19:02:07 +0900
Message-ID: <20261204100720.304632555@linuxfoundation.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

commit ba1213be15c613a1c03db69ea6480ca140a6ca00 upstream.

Connecting a controller to a new subsystem deadlocks when
sysfs_create_link() fails in nvme_init_subsystem(), e.g., on an
allocation failure.  The error path drops the last subsystem reference
with nvme_subsystems_lock held and nvme_destroy_subsystem() takes the
same lock again:

  nvme nvme0: failed to create sysfs link from subsystem.
  ============================================
  WARNING: possible recursive locking detected
  ...
  nvmesubsys/95 is trying to acquire lock:
  (nvme_subsystems_lock){+.+.}-{4:4}, at: nvme_destroy_subsystem+0x1b/0x1e0

  but task is already holding lock:
  (nvme_subsystems_lock){+.+.}-{4:4}, at: nvme_init_identify+0x81e/0x34b0
  ...
  Call Trace:
   __mutex_lock+0x1a2/0x26e0
   nvme_destroy_subsystem+0x1b/0x1e0
   nvme_init_identify.cold+0x3bc/0x56f
   nvme_init_ctrl_finish+0x1bc/0x7a0
   nvme_loop_configure_admin_queue+0x205/0x2b0
   nvme_loop_create_ctrl+0x480/0xd10
   nvmf_dev_write+0x365/0x650
   vfs_write+0x1e3/0x1250
   ksys_write+0xfa/0x200
   do_syscall_64+0xfb/0x590
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  ...
  INFO: task nvmesubsys:95 blocked for more than 20 seconds.
  INFO: task nvmesubsys:95 is blocked on a mutex likely owned by task nvmesubsys:95.

Every later controller setup or removal then waits for the lock too.
The nvme_validate_cntlid() error path for an existing subsystem does the
same put, and deadlocks the same way if the other references go away in
between.

Drop the lock before the put.  For a new subsystem, take it off the list
first so another controller can't find it in between.  With the fix,
the connect fails and the next connect works.

This bug was identified and confirmed with the help of a deterministic
hypervisor currently under development.  The C reproducer below however
hits it within about 30s.

Fixes: 32fd90c40768 ("nvme: change locking for the per-subsystem controller list")
Cc: stable@vger.kernel.org
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/core.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2836,7 +2836,11 @@ static int nvme_init_subsystem(struct nv
 	return 0;
 
 out_put_subsystem:
+	if (!found)
+		list_del_init(&subsys->entry);
+	mutex_unlock(&nvme_subsystems_lock);
 	nvme_put_subsystem(subsys);
+	return ret;
 out_unlock:
 	mutex_unlock(&nvme_subsystems_lock);
 	return ret;


