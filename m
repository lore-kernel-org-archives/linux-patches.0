Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911404;
	b=Jqls5CYpbrV49gvxi4DAuGFz3+9MlHgisCOODo2m9tZ9mS2Z1DtfxQqWK+Pg0jO0RZH+
	 pRIGYDj/6vCisusAWS59b6mudqei6DTyiTWMRWhGwadOAJLXGXXOYCuB0CKWT2o1m9loK
	 +5zlS8t7UeB0QLHpdn/ZhfSs/At/2dKsF1pfn/TjtqenVykahtLSBnvsY9u3qGd76ydmY
	 CKn8Y+sJxF4X+uH1EShEG3LReLFH8fkYJJSFzCyKN89zD2gIoHGFAbjEd5o69yx5o1zLy
	 gDG8NKQH+uby3NJwHjmtp8P186qkpGLJ3l6MLXYqwNwUPREWKJTKKWcRWBq5RjRJr1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e0vKuzy57749gd/ZM6Wxbg/pMxlnbM9MhYy0Yn4xi5U=;
	b=cNZ8Uia3FWaHhys4LVCke8BsRs2VD6XAnv7TOrLYgb4ugFjnUSEEm+dZIEqmPX1+Zyk0
	 oCPuDOVMSu8uIzgN4t8BGahKTXREqG12pd7EWwXehsLfUHl9PP7XaKzqf8s+HyvIfbg7C
	 vfvliYo9MrU8ov5F7tSCjDmGWD5lyVH0fH9648NXFyCh770H8nRf1rl1YLjOxZYSROnnj
	 j5O+JXFvNOb4dEDZmea7AljqFXT5Wx4lBFlX8pqpewAxVy5GtlbwcrcgRnuLO+VayHvda
	 yy3mWIzpnI3WqjRgbPVxOkiNQOOwsItWxQKkJsmUulSDz8/Vw4BhCruVq1AND6lQ0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oq3Yj3Gj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EB4606A330;
	Thu, 10 Dec 2026 14:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oq3Yj3Gj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5DE1F00A13;
	Thu, 10 Dec 2026 14:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911404;
	bh=e0vKuzy57749gd/ZM6Wxbg/pMxlnbM9MhYy0Yn4xi5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oq3Yj3GjW8+bARQZ8HU+yojRVZ1WCCYsnjRB7/j+CVRdifELYstShLsbu9KDkYWET
	 2xWNxWUqPRlPz+R+SLtL37A+rTboEqt+C0JZbtItmrgsUQNVf6fnjNsiKtnNEcNNJw
	 v0qvnUomXC4smUEicJ8t1G+WHIEnaK26FxC3YnrI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 406/509] nvme: reject a controller type change on reinitialization
Date: Thu, 10 Dec 2026 14:39:13 +0100
Message-ID: <20261210134034.153594412@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

commit b7fa6736fdffd4a04ba18f4c96d926b4e96b66a5 upstream.

nvme_init_identify() caches id->cntrltype on every initialization, and the
Identify Controller data is read again on every reconnect.  A fabrics
controller that reported itself as an I/O controller on the first connect
can therefore report itself as an administrative controller on a reconnect,
after its namespaces are in use.

nvme_init_ctrl_finish() then overrides queue_count to 1, so the transport
skips I/O queue setup and the queues that error recovery freed are never
reallocated, leaving queue->sock NULL.  The controller is switched to LIVE
anyway with the namespaces still present, and nvme_check_ready() lets any
request through once the state is LIVE, so blk-mq dispatches to the freed
queue:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000003: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
  CPU: 0 UID: 0 PID: 81 Comm: kworker/0:1H Not tainted 7.4.0-rc4 #1 PREEMPT(lazy)
  Workqueue: kblockd blk_mq_run_work_fn
  RIP: 0010:selinux_socket_sendmsg+0x76/0x2f0
  RSP: 0018:ffffc900008ef528 EFLAGS: 00010206
  RAX: dffffc0000000000 RBX: ffffc900008ef730 RCX: ffffffff822ab089
  RDX: 0000000000000003 RSI: 0000000000000000 RDI: ffffc900008ef738
  RBP: 0000000000000000 R08: 0000000000000005 R09: 0000000000000000
  R10: 0000000000000001 R11: ffffffff84c14740 R12: 0000000000000000
  R13: 0000000000000018 R14: 0000000000000000 R15: 0000000000000000
  FS:  0000000000000000(0000) GS:ffff8880e6931000(0000) knlGS:0000000000000000
  CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  CR2: 00007f52b4001b78 CR3: 0000000009275003 CR4: 0000000000770ef0
  PKRU: 55555554
  Call Trace:
   <TASK>
   security_socket_sendmsg+0x6f/0x90
   sock_sendmsg+0x117/0x390
   nvme_tcp_try_send_cmd_pdu+0x4b7/0x9d0
   nvme_tcp_try_send+0x20e/0xbf0
   nvme_tcp_queue_rq+0x1148/0x1510
   blk_mq_dispatch_rq_list+0x3e3/0x1e30
   __blk_mq_sched_dispatch_requests+0x218/0x15c0
   blk_mq_sched_dispatch_requests+0xd7/0x1b0
   blk_mq_run_work_fn+0xe4/0x190
   process_one_work+0x747/0x11c0
   worker_thread+0x57c/0xcb0
   kthread+0x327/0x430
   ret_from_fork+0x394/0x770
   ret_from_fork_asm+0x1a/0x30

Reject any controller type change on a controller that has already been
initialized.

Fixes: e715b8733df60a ("nvme: add capability to connect to an administrative controller")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/core.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -3722,6 +3722,18 @@ static int nvme_init_identify(struct nvm
 	ctrl->max_namespaces = le32_to_cpu(id->mnan);
 	ctrl->ctratt = le32_to_cpu(id->ctratt);
 
+	/*
+	 * The controller type fixes whether the controller has I/O queues,
+	 * so it must not change while the controller is in use.
+	 */
+	if (ctrl->identified && ctrl->cntrltype != id->cntrltype) {
+		dev_err(ctrl->device,
+			"controller type changed from %u to %u on reinitialization\n",
+			ctrl->cntrltype, id->cntrltype);
+		ret = -EINVAL;
+		goto out_free;
+	}
+
 	ctrl->cntrltype = id->cntrltype;
 	ctrl->dctype = id->dctype;
 


