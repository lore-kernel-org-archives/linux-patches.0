Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441424;
	b=b9EgmsEoznhwTlsl7fZkrrUt3UM7mtofGph/umJHedgLaO5tss0c3k/ovt8QoZS1ZF8h
	 pnD5MNcVkU1mm+pF+rTKER+4AwMXK8t14cQUWTcKGgj8Qt1Refi5G9YMw9DawC1mWM/Ly
	 NFOd5NgPSTGczGe1A/uILlW4gJsEjhXCM/k0PuYT0+rAw7cbVF3crXLv2cG2xhGTQg88J
	 9b0zjWd/GQ/Q3KaDCm21kC9sMTL+/jWVpzIJ10JJmCEPl3XEbp5ziRJu/xmWFOHSdIE/j
	 YRhCM9E8tCC2gtROFa4RHVHWHyfAElWN2Z8uCkJfcMW6Xh7NZJr50bO9BasVcFRXDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G14hAtSmMfw/Vwn9DZHhiztLhbfT/AA4qaOCxguPQ1A=;
	b=j0JYOU10z6RvxMbC7rN0Be/AFLuRkBz8ihunL9jXl7t7RqK4OYBxLsE101viqi5rzfaF
	 mCRKg7jfIItlp7ROH6NnIppxy/9tPIkT3uoggrxbFtRIF50jVZk60Tmtbm1hHkg61B98C
	 Efn4cG48R82vxByi/TKjMXuefh0m6y1bcLRZFeQ5E5LERA8my/5HwoZV6VqhQ0lTkitkO
	 D7od9yts7Uj/jOxz7BdF2UgWTF2/N7GQems2Zpcn+Ez2ZRe9lePMhqtgnbVkILIe0jciU
	 zbNoSM/SADWBmUqhqFAQ9QNXO864LRU5GnzSjPQEJqeOFfrq69vwAWQlWJoyboVgoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J0qFpcz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CA8606A321;
	Wed, 16 Dec 2026 17:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J0qFpcz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC0F1F00936;
	Wed, 16 Dec 2026 17:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441424;
	bh=G14hAtSmMfw/Vwn9DZHhiztLhbfT/AA4qaOCxguPQ1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J0qFpcz3rYvKMYy2uypmazDZYjEPE1/6QJFHuoSspAogUU0bu/vjqiSnPLLyJCtyw
	 gKMMPXeOXmpsJstGpZbXT8GksCRjxRsohRyGZz6vpRMLvegkg3C+3DuGybIS66lyiS
	 nHkKWMiOUBpf/KpkP1bbb0pJfF3xIeMK0eVNGm9A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis Sautier <sautier.louis@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 418/747] scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug
Date: Wed, 16 Dec 2026 15:48:08 +0100
Message-ID: <20261216145317.322390167@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Louis Sautier <sautier.louis@gmail.com>

commit 14bc5d239dddb3ce1264de74b8460c0a61745563 upstream.

mpt3sas_base_attach() allocates cpu_msix_table based on the highest CPU
online at probe time, but _base_get_msix_index() indexes it with
raw_smp_processor_id() without a bounds check. Once a CPU with a higher id
comes online, I/O submitted from it causes an out-of-bounds read of the
table. The value read is sent to the firmware as the reply queue
index. When it is not a valid queue, the IOC faults and I/O fails.

On a SAS3224 (FW 16.00.01.00) running v7.4-rc3 with KASAN, booted with
maxcpus=1 and CPUs 1-95 onlined later, read-only fio pinned to each CPU in
turn triggers, on CPU 1:

  BUG: KASAN: slab-out-of-bounds in _base_get_msix_index+0x1de/0x230 [mpt3sas]
  Read of size 1 at addr ffff88812fdf51c1 by task kworker/1:1H/1528

and, on CPU 16:

  mpt3sas_cm0: fault_state(0x1500)!
  mpt3sas_cm0: sending diag reset !!
  I/O error, dev sda, sector 3873068048 op 0x0:(READ) flags 0x800000 phys_seg 1 prio class 2
  mpt3sas_cm0: removing unresponding devices: start
  sd 0:0:0:0: [sda] Synchronizing SCSI cache

Allocate the table based on nr_cpu_ids instead, and map every CPU in each
reply queue's affinity mask, including offline ones. Managed IRQ affinity
already spreads the vectors over all possible CPUs, so a CPU onlined later
uses the queue whose affinity mask contains it.

The online-mask restriction and the bounds check added by commit
4a8842de8db4 ("scsi: mpt3sas: fix an out of bound write") are no longer
needed, since the table now has an entry for every possible CPU.

When smp_affinity_enable=0 or a reply queue has no affinity mask, the
fallback path still sets only the entries of the CPUs online at probe
time. A CPU onlined later then reads 0 from the zeroed table, and queue 0
is always a valid queue.

With the change, the same fio test runs without errors, also while CPUs
1-95 are taken offline and back online in a loop. With maxcpus=12 (12 reply
queues), I/O from each of the 96 CPUs completes on the vector whose
affinity mask contains that CPU.

Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB SAS")
Cc: stable@vger.kernel.org
Signed-off-by: Louis Sautier <sautier.louis@gmail.com>
Link: https://patch.msgid.link/20261118201316.326943-1-sautier.louis@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/mpt3sas/mpt3sas_base.c |   16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -3253,11 +3253,8 @@ _base_assign_reply_queues(struct MPT3SAS
 				goto fall_back;
 			}
 
-			for_each_cpu_and(cpu, mask, cpu_online_mask) {
-				if (cpu >= ioc->cpu_msix_table_sz)
-					break;
+			for_each_cpu(cpu, mask)
 				ioc->cpu_msix_table[cpu] = reply_q->msix_index;
-			}
 		}
 		return;
 	}
@@ -8397,15 +8394,18 @@ int
 mpt3sas_base_attach(struct MPT3SAS_ADAPTER *ioc)
 {
 	int r, i, rc;
-	int cpu_id, last_cpu_id = 0;
 
 	dinitprintk(ioc, ioc_info(ioc, "%s\n", __func__));
 
 	/* setup cpu_msix_table */
 	ioc->cpu_count = num_online_cpus();
-	for_each_online_cpu(cpu_id)
-		last_cpu_id = cpu_id;
-	ioc->cpu_msix_table_sz = last_cpu_id + 1;
+	/*
+	 * Allocate an entry for every possible CPU, because
+	 * _base_get_msix_index() indexes the table with
+	 * raw_smp_processor_id(), which can be a CPU brought online after
+	 * the adapter was attached.
+	 */
+	ioc->cpu_msix_table_sz = nr_cpu_ids;
 	ioc->cpu_msix_table = kzalloc(ioc->cpu_msix_table_sz, GFP_KERNEL);
 	ioc->reply_queue_count = 1;
 	if (!ioc->cpu_msix_table) {


