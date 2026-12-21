Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869101;
	b=dKXeTfsCo1l1jg3slPHNf34s2Ux+Em8ExrV7M9x6Bss14xsVrLihUOgff4fdw2v6O5Os
	 daFq0kgExLgCSZegvHwPUS6zMA74tof6/RCXhLdKwDCerHwMwqPOo8EcLAyc0k9o944fx
	 SXzKyJKWRdFsEzHZ/x5mUoyQB8Yp9imBm8r76t5vCu93pEZfjeR0Lc1zJXo/RpBzmDHkb
	 Qa4eXet2TcSvNEhoPH28pTM0PnymZ+y6w/TDO3JHIm+fiC4Gdus0eEJVISWE+jKXOGb5+
	 HRmOxaW73uuLRUOeb4uynid17ycE/PoiCTxoyuLCQWl3MeDkk1xf6IjOMDQgnSR/vLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c7zgsoGNSTv+BH1VLKag+kSqqI86ukECrFKjpTu/8vI=;
	b=lyEdA49997dDINrrflTI/5iIRdDfHejPjSS5AMc5QMGkDYHPWdrEPEZXcWaj6BgwPGc5
	 35kG+wHVZoSat2kmHYPplZ/6cLAjVaI9hVgpl+5AqjNuL7iw7L5axFvtbU+JhzC2433O/
	 OgBlejm53mXhoj0ggH6sGQFq495h333cAtZGt0T+1oFPw2X9oBk3PqugRA2P2SkCIa7DS
	 a6ZPtIHJBK1wGBIHgvWRg9RsOTZJ875kyfdnx3qxg9QdSpLJNTGUYhpYJ/CS08KglUhx9
	 Id/DKifNXtKXoOao7AJX1RvmhuTx+grYwGRCoLL+4qAm9jfa2yavj0Qy783fzE58uVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WS443rYw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B69D606A31A;
	Mon, 21 Dec 2026 16:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WS443rYw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECC7F1F000D9;
	Mon, 21 Dec 2026 16:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869101;
	bh=c7zgsoGNSTv+BH1VLKag+kSqqI86ukECrFKjpTu/8vI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WS443rYwLn5Z16yoLBdCuKrtVpLmubqlP56B39f6g3A8NrHkC1g7gdD56jjgca9OO
	 do3ubyTXGEolN91/sHICdv4fvtSCYTw4rzlUzC36krXTGpYrbBtg4YvCuDk8GN6/mt
	 KesuCRslfVgoOn2raMdtvgY+p9gwpi/vHtJ3hZw0=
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
Subject: [PATCH 7.3 260/359] idpf: release PTP before freeing vports on the init task error path
Date: Mon, 21 Dec 2026 16:52:40 +0100
Message-ID: <20261221155112.090542539@linuxfoundation.org>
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
index 93a4e40185ebb..8bde489045020 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1750,6 +1750,8 @@ void idpf_init_task(struct work_struct *work)
 	return;
 
 unwind_vports:
+	idpf_ptp_release(adapter);
+
 	if (default_vport) {
 		for (index = 0; index < adapter->max_vports; index++) {
 			if (adapter->vports[index])
@@ -1763,7 +1765,6 @@ void idpf_init_task(struct work_struct *work)
 		cancel_delayed_work_sync(&adapter->serv_task);
 		cancel_delayed_work_sync(&adapter->mbx_task);
 	}
-	idpf_ptp_release(adapter);
 
 	clear_bit(IDPF_HR_RESET_IN_PROG, adapter->flags);
 }
-- 
2.53.0



