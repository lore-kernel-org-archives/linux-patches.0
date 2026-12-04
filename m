Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386785;
	b=UB+6AKn3zhCdQ0i/aLL82xK/MhUT9SvCoqCKSM9IefUoIsQwtp0fxgcB/j5UJYBnxb3s
	 uuYtmVCipnnEPphf4cg+Y7GjWDnfwC3tSSBvUIrDYq9XUgBgvjoNGvFKqtwxe5PP6/vVB
	 fDExAImzSn/8I7aUtVOm8q2O55kv0ybkx+a0B9lBaTsQOaB791G2qjrVk9Z2K9OpQyaE2
	 kuTmDoLcx3k9IuhYYLWeYed1ud9AcuhX2my23llPn47ZJvOVlcWi8d+6OP/FC0MAze87C
	 WYqVvXToHhXJuYzKvG3jq59LFvUMh/Zemfa0+QvYkBsZoEGcW1t9VrExO+dakB0gzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hm22CeBdwN8RPuztrWijpThIRHy1igEdT5TtrFqfTCI=;
	b=TVXjJv5BWVLE2fDm19xooJ2v+I/QaBK3iZR+twZc+Y+gUwRlzn+tzY4e9d9qTEPzdzbC
	 YAY6rfA3LUgHED4CzjGCf9Agi7gNAT0vtbcgPKnRV5HD8KANeLdUzTCWLXgSVlnLxdO/q
	 H/Tb88B8bKusnewa7P8Yj35uHZd8XvjW6ayse8j8E+ErhpDMCSdtzkzEl6WkddQju+C7z
	 nK1QEz23nruwIB+4VgsiRMw6qqwPhCalOKlMEsg9b/+bqarnlnaJbNvuHg/EkQrAXdxYY
	 nWpu8TKabG6LHfGAPJBvIZFXOIVw/e9esV0FZ8leE9ZA2Lv7+oNzhF2dSte+oFP84cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YWokXGEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D31606A32F;
	Fri,  4 Dec 2026 12:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YWokXGEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A35141F000C2;
	Fri,  4 Dec 2026 12:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386785;
	bh=hm22CeBdwN8RPuztrWijpThIRHy1igEdT5TtrFqfTCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YWokXGELN0K/RN9NIKOh6CMMM2hw7EMdS756Y8II3PtoPo2GLZ2qzplcn/h2AwDN/
	 5MT9RmlYSDZhbsesNGjILSmi+g6+LDrkbhIRLO6+M8oE66SNlD3jRPP2CHfksTgE6r
	 YnO4eyjVCJw/zsEQpBzVKmY/ZOV2yfBWhlmIGjSo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Deep Shah <deepshah146@gmail.com>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 6.6 1073/1167] RDMA/siw: Fix use-after-free in siw_mem_id2obj()
Date: Fri,  4 Dec 2026 19:08:20 +0900
Message-ID: <20261204100730.144631822@linuxfoundation.org>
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

From: Deep Shah <deepshah146@gmail.com>

commit a70672b9b3ac7d8945f67cd199c1bb680d5d5f64 upstream.

siw_mem_id2obj() finds a siw_mem with xa_load() under rcu_read_lock()
and then takes a reference with kref_get_unless_zero(). This is only
safe if the object stays allocated until RCU readers are done with it.
siw_free_mem() frees it with kfree() as soon as the last reference is
dropped, so a lookup that races with the final put reads freed memory.

This happens when an MR is deregistered while an incoming RDMA WRITE
looks up its STag:

  BUG: KASAN: slab-use-after-free in siw_mem_id2obj+0xe5/0x310
  Read of size 4 at addr ff110001042aed88 by task repro-rcu2/90
  Call Trace:
   <IRQ>
   siw_mem_id2obj+0xe5/0x310
   siw_proc_write+0x282/0x430
   siw_tcp_rx_data+0x12e/0xbf0
   __tcp_read_sock+0x12c/0x440
   siw_qp_llp_data_ready+0x147/0x260
  Allocated by task 89:
   siw_mr_add_mem+0xb2/0x2a0
   siw_reg_user_mr+0x19f/0x380
   ib_uverbs_reg_mr+0x2a7/0x4c0
  Freed by task 89:
   kfree+0x301/0x530
   siw_dereg_mr+0x31/0x50
   ib_dereg_mr_user+0xb9/0x200

Free siw_mem with kfree_rcu(). A lookup that loses the race then sees
a zero refcount and fails. The umem or PBL is still released at the
last put, since a failed lookup never touches it.

Fixes: 2251334dcac9 ("rdma/siw: application buffer management")
Cc: stable@vger.kernel.org
Signed-off-by: Deep Shah <deepshah146@gmail.com>
Link: https://patch.msgid.link/20261102064437.23976-1-deepshah146@gmail.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/infiniband/sw/siw/siw.h     |    1 +
 drivers/infiniband/sw/siw/siw_mem.c |    2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/infiniband/sw/siw/siw.h
+++ b/drivers/infiniband/sw/siw/siw.h
@@ -159,6 +159,7 @@ struct siw_mem {
 		void *mem_obj;
 	};
 	struct ib_pd *pd;
+	struct rcu_head rcu;
 };
 
 struct siw_mr {
--- a/drivers/infiniband/sw/siw/siw_mem.c
+++ b/drivers/infiniband/sw/siw/siw_mem.c
@@ -149,7 +149,7 @@ void siw_free_mem(struct kref *ref)
 		else
 			kfree(mem->pbl);
 	}
-	kfree(mem);
+	kfree_rcu(mem, rcu);
 }
 
 /*


