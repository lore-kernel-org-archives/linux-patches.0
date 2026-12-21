Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869919;
	b=yLUZP7ksvZonsfzi9UaMAUdgeqbuKIWGadivPDr51VDqMo2QezjGxzPTaJRzw4nGvvnO
	 sAsNyqpHXq8SrYd/koGoutKQk1v9CneweUlnNE0fDROLD1PjHjqalIbG1HCjZ1R3ICasI
	 btrWvX/Y+Gp7RphF6o7ptb3ezCd8CKGvUMquit8QUNkRwt3jNi/v9ttdzVa01l43nDCZT
	 6YWxHrhljEGEo0SrvUbg8ge1u9nM35RIR5bZtXKNzCeNP0u19zSXqTcmG1zUSmEixuEur
	 HyeTvFRPzBdUM/ByVHvXfY9J6fJJX9CwjMyuMvK0UPJrQCVn6u2WcxLkaPKJdo1XYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pug+VxXtA1BRAKQwIu/UchfYobdnS+0ciAbMMnOD4i8=;
	b=48WiaiKv5++mlSsyRHVXrSJ54JnHvy6HsRyYF7OpfJ/i3V+L3+7QFuNP2CSppWSEvTYk
	 +YA4IY+XhJ6I6BkDP0iomsnRZWvQqf10Z8gXQ8VA06b3MlqI4iWbwVAu277DZ+i/26LOf
	 imOJcUntQr5rRaljUk3ZfZI5YomB2UK2uMgg+b8rUyDTAyKxfbmmp5o3g8LCoX0gJZnon
	 h8dtwAaqsxP0TEX37vJ94EKuWblb58QJOweWwmD2zDJFRxojbsgtlgqh+fJuCiF4vYAgs
	 6gEda8KjvRqJjM8lZc4453pD5A4E+wmdd7rPTj2KoY0ETxdmFXaSF8JvDsXqcnJm0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G3RUzdaE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5A3606A31A;
	Mon, 21 Dec 2026 16:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G3RUzdaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C27F1F000D9;
	Mon, 21 Dec 2026 16:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869919;
	bh=pug+VxXtA1BRAKQwIu/UchfYobdnS+0ciAbMMnOD4i8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G3RUzdaEQYQmzYMzZl0c6moHK5RAGoD1mcfghe+gHpdDybPJoSeMqsyCtzjSAf0cE
	 5zGytEKAYZziS/WfjpguTZSEvJ7rpgbaS1ye5QUoNrp+4TtHcESa46etkc6Wwy3rU2
	 4TxSRhJI4dqF8jfVsTJvo+f++tHHxoj/kOByZSy4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Madhu Chittim <madhu.chittim@intel.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Konstantin Ilichev <konstantin.ilichev@intel.com>,
	Naman Gulati <namangulati@google.com>,
	Samuel Salin <Samuel.salin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 222/336] idpf: release PTP before freeing vports on the init task error path
Date: Mon, 21 Dec 2026 16:52:43 +0100
Message-ID: <20261221155108.536033047@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Emil Tantilov <emil.s.tantilov@intel.com>

[ Upstream commit 2d63b57b3d829555ae8f91c97364069d4a5d067a ]

Release PTP, which cancels the aux worker, before the unwind frees the
vports, matching the idpf_vc_core_deinit() order. Previously it was
possible for idpf_ptp_update_cached_phctime() which runs via the PTP
auxiliary worker to read a non-NULL but already freed slot, pass its NULL
check, and dereference the freed vport. This can happen on driver load,
where any vport past the first fails to initialize:

  BUG: KASAN: slab-use-after-free in idpf_ptp_update_cached_phctime+0x4ad/0x4d0 [idpf]
  Read of size 8 at addr ff11002129215050 by task ptp3/10120
  ...
  idpf_ptp_update_cached_phctime+0x4ad/0x4d0 [idpf]
  idpf_ptp_do_aux_work+0x37/0x50 [idpf]
  ptp_aux_kworker+0x64/0xd0
  kthread_worker_fn+0x289/0xa20
  ...
  Allocated by task 8820 on cpu 32 at 2113.761375s:
  idpf_init_task+0x321/0x21c0 [idpf]a
  process_one_work+0x917/0x1940
  worker_thread+0x5a5/0xfe0
  ...
  Freed by task 8820 on cpu 32 at 2113.809014s:
  idpf_vport_dealloc+0x8cf/0x16b0 [idpf]
  idpf_init_task+0x245/0x21c0 [idpf]
  process_one_work+0x917/0x1940
  worker_thread+0x5a5/0xfe0

The aux worker is armed in idpf_vc_core_init() before idpf_init_task() is
queued, so it is live throughout a failing init, leading to the scenario
above.

Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
Reviewed-by: Madhu Chittim <madhu.chittim@intel.com>
Signed-off-by: Emil Tantilov <emil.s.tantilov@intel.com>
Reported-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
Reviewed-by: Naman Gulati <namangulati@google.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index fd41d4bba8e7a..9adaaaef6a66d 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1744,6 +1744,8 @@ void idpf_init_task(struct work_struct *work)
 	return;
 
 unwind_vports:
+	idpf_ptp_release(adapter);
+
 	if (default_vport) {
 		for (index = 0; index < adapter->max_vports; index++) {
 			if (adapter->vports[index])
@@ -1757,7 +1759,6 @@ void idpf_init_task(struct work_struct *work)
 		cancel_delayed_work_sync(&adapter->serv_task);
 		cancel_delayed_work_sync(&adapter->mbx_task);
 	}
-	idpf_ptp_release(adapter);
 
 	clear_bit(IDPF_HR_RESET_IN_PROG, adapter->flags);
 }
-- 
2.53.0



