Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869680;
	b=aJoblWFtkIqHdhzMwhD7qjL+I1iUgCvrcamHCu9GKkK5qn1TxoQ4MV08g/MVHGjQPrLP
	 uIyAgxh0+PNwtfl3f8SDujaLwMnHwP11MaPR1HWZQaAabCOap3rzjD81J85Gn3gusXcUv
	 +wQV0h1iEW2Y6wnvPxlu/86yfvmkm+iNZqdCM6DIqnQl7uQ5MQOUmjbqvoDWu22mVy/L9
	 UWM08ncoIWwBsmhwHwKhmdc9w+DcVepi7u8DcV03Ou7jf5EcEssDlkoEV5xDrvbbZcof+
	 qrzbjYAedV46ru7ptQK7LCIijZqRE3OwLm1ffE+zJ3Jj22Ych2awgiZSpWXrqpcgc+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bRUxcOQwky10bKKzlir1T6biKC1k1QUF33XjmoR1XGQ=;
	b=cdq/aGsIXYb6A9a+2Yc70p63aPRb/YyUuKuuCDG3sxHJifnrC1iQTWJdlnnrHibsYz+h
	 BvRZKVAqGcVCylf9HIFttiQI7SWzlxaQmqJdGT+0g1NsMgIKKi8DWv3P8ROpNVtUy+cOz
	 Lmhwi05cyPi9afa4E0CGnbDIcgCvvtMHNhd94F5cN1IQYuYXl9c9MK08I2aDpiRjewTG2
	 ic5q4H48qFYSY3c15VXdFo6Lu0DI0Zdn17vzk6dA/Y6h924ysaf5QYlt3QpMykXtZCoUJ
	 CVEBn1c45i7AjmAme/pTPYFtJLOJkkxZpBvlz8q9nW576UNpjp0mv1zpe8AuobRLcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pOQhAPqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2FC606A31A;
	Mon, 21 Dec 2026 16:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pOQhAPqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFED61F000D9;
	Mon, 21 Dec 2026 16:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869680;
	bh=bRUxcOQwky10bKKzlir1T6biKC1k1QUF33XjmoR1XGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pOQhAPqTJaN0zXb2JFRXulCqgOHy8FrAKE/ThxJUewN8jR6zsWtkBqCzJR217esZg
	 ztk50nnBl5P44zkKPAd4Qpc0TlcMB6SBfKxF5CUo9o++XcOE+IvWXOpFC6Q300gVm8
	 nXPN+zvf/4jCAQRr4yLp/azeEnTLTcTRvd/Ivi0w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 134/336] vdpa/mlx5: Dont flush the workqueue under reslock
Date: Mon, 21 Dec 2026 16:51:15 +0100
Message-ID: <20261221155106.453673533@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dragos Tatulea <dtatulea@nvidia.com>

commit 13fabb4426578993ab4b1947c30f62549a249894 upstream.

The control VQ work (mlx5_cvq_kick_handler()) runs on mvdev->wq and
takes reslock. Device reset and the error path of .set_status take
reslock and then call unregister_link_notifier() which flushes the same
workqueue. A deadlock occurs if a CVQ kick arrives just before the reset
for the CVQ work.

Lockdep caught this when QEMU quits (pkill qemu) and closes the
vhost-vdpa device:

 ======================================================
 WARNING: possible circular locking dependency detected
 ------------------------------------------------------
 qemu-system-x86/5785 is trying to acquire lock:
 ff110001cd292940 ((wq_completion)mlx5_vdpa_wq){+.+.}-{0:0}, at: touch_wq_lockdep_map+0x7a/0x180

 but task is already holding lock:
 ff11000136eb4928 (&ndev->reslock){+.+.}-{4:4}, at: mlx5_vdpa_compat_reset+0xed/0x760 [mlx5_vdpa]

 which lock already depends on the new lock.

 the existing dependency chain (in reverse order) is:

 -> #2 (&ndev->reslock){+.+.}-{4:4}:
        lock_acquire+0x126/0x330
        down_write+0x87/0x1d0
        mlx5_cvq_kick_handler+0xb1/0x1180 [mlx5_vdpa]
        process_one_work+0x8df/0x1660
        worker_thread+0x62c/0x1030
        kthread+0x377/0x490
        ret_from_fork+0x4d7/0x720
        ret_from_fork_asm+0x11/0x20

 -> #1 ((work_completion)(&ndev->cvq_ent.work)){+.+.}-{0:0}:
        lock_acquire+0x126/0x330
        process_one_work+0x874/0x1660
        worker_thread+0x62c/0x1030
        kthread+0x377/0x490
        ret_from_fork+0x4d7/0x720
        ret_from_fork_asm+0x11/0x20

 -> #0 ((wq_completion)mlx5_vdpa_wq){+.+.}-{0:0}:
        check_prev_add+0xe8/0xdb0
        __lock_acquire+0x1801/0x23e0
        lock_acquire+0x126/0x330
        touch_wq_lockdep_map+0x93/0x180
        __flush_workqueue+0xed/0x1090
        unregister_link_notifier+0x10c/0x170 [mlx5_vdpa]
        mlx5_vdpa_compat_reset+0xfe/0x760 [mlx5_vdpa]
        mlx5_vdpa_reset+0x15/0x30 [mlx5_vdpa]
        _compat_vdpa_reset+0x29b/0x3b0 [vhost_vdpa]
        vhost_vdpa_release+0x16f/0x380 [vhost_vdpa]
        __fput+0x36a/0xaa0
        task_work_run+0x111/0x1f0
        do_exit+0x7ba/0x2590
        do_group_exit+0xb8/0x250
        get_signal+0x1f46/0x2020
        arch_do_signal_or_restart+0x79/0x4a0
        exit_to_user_mode_loop+0xbe/0x450
        do_syscall_64+0x257/0x4f0
        entry_SYSCALL_64_after_hwframe+0x4b/0x53

 other info that might help us debug this:

 Chain exists of:
   (wq_completion)mlx5_vdpa_wq --> (work_completion)(&ndev->cvq_ent.work) --> &ndev->reslock

  Possible unsafe locking scenario:

        CPU0                    CPU1
        ----                    ----
   lock(&ndev->reslock);
                                lock((work_completion)(&ndev->cvq_ent.work));
                                lock(&ndev->reslock);
   lock((wq_completion)mlx5_vdpa_wq);

  *** DEADLOCK ***

 locks held by qemu-system-x86/5785: 3, last CPU#9:
  #0: ff1100021d7c2068 (&dev->mutex#3){+.+.}-{4:4}, at: vhost_vdpa_release+0x4b/0x380 [vhost_vdpa]
  #1: ff11000136eb44c8 (&vdev->cf_lock){++++}-{4:4}, at: _compat_vdpa_reset+0x16b/0x3b0 [vhost_vdpa]
  #2: ff11000136eb4928 (&ndev->reslock){+.+.}-{4:4}, at: mlx5_vdpa_compat_reset+0xed/0x760 [mlx5_vdpa]

vhost_vdpa_release() resets the device before stopping the kick
handlers, so CVQ kicks can still be queued while the reset runs.

The fix is to move unregister_link_notifier() calls outside of
reslock. The function doesn't need the reslock.

Fixes: c384c2401eed ("vdpa/mlx5: Avoid losing link state updates")
Cc: stable@vger.kernel.org
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261123135646.3962652-5-dtatulea@nvidia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vdpa/mlx5/net/mlx5_vnet.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -2891,6 +2891,8 @@ static void unregister_link_notifier(str
 
 	ndev->nb_registered = false;
 	mlx5_notifier_unregister(ndev->mvdev.mdev, &ndev->nb);
+	/* mlx5_cvq_kick_handler() work needs the reslock. */
+	lockdep_assert_not_held(&ndev->reslock);
 	if (ndev->mvdev.wq)
 		flush_workqueue(ndev->mvdev.wq);
 }
@@ -3198,6 +3200,7 @@ static void mlx5_vdpa_set_status(struct
 {
 	struct mlx5_vdpa_dev *mvdev = to_mvdev(vdev);
 	struct mlx5_vdpa_net *ndev = to_mlx5_vdpa_ndev(mvdev);
+	bool unregister_nb = false;
 	int err;
 
 	print_status(mvdev, status, true);
@@ -3240,12 +3243,14 @@ static void mlx5_vdpa_set_status(struct
 	return;
 
 err_driver:
-	unregister_link_notifier(ndev);
+	unregister_nb = true;
 err_setup:
 	mlx5_vdpa_clean_mrs(&ndev->mvdev);
 	ndev->mvdev.status |= VIRTIO_CONFIG_S_FAILED;
 err_clear:
 	up_write(&ndev->reslock);
+	if (unregister_nb)
+		unregister_link_notifier(ndev);
 }
 
 static void init_group_to_asid_map(struct mlx5_vdpa_dev *mvdev)
@@ -3284,9 +3289,9 @@ static int mlx5_vdpa_compat_reset(struct
 
 	print_status(mvdev, 0, true);
 	mlx5_vdpa_info(mvdev, "performing device reset\n");
+	unregister_link_notifier(ndev);
 
 	down_write(&ndev->reslock);
-	unregister_link_notifier(ndev);
 	vq_reset = needs_vqs_reset(mvdev);
 	if (vq_reset) {
 		teardown_vq_resources(ndev);


