Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387049;
	b=EgxJy+RNxbi9JjBOxxwvMJ0JBV/zdU9WcxRtibFNlaYA/U6B3HFFnmvkmOFBJh06zKU+
	 Zm9OuHzEs5ilq6gOv5mcSRd0YIm5kCod4lJWci69zfIQpC4LxJMbzPjoC+ei1hOfhD9xz
	 JpZc1CZYgv+X49OGt/fMKBR+RogLIWBnxzccx2Z4JvL53Fs7WGSgTK9KeU2ajmg2g0jW0
	 yVLwpW4BZooDXy3SbHy9jcIyVCNrs/+4Tk8V1KbkVdf1Ds7BUTMXDpH0UwmdJ0wy6Tdjm
	 iQqUrGbSc5FhJfMsOP9R2PW4vxEbGPoXbeuxhE1PO8Wds73IB7S8/NF4w3/lCX93BNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kxjyt1dPbmjXJdHUSqae1E2mhG34qimpcvEnXj6L22g=;
	b=WWi/6DF6qAleX28X2Vi8i5x3fKmipE9hD8DRLkOwk5E0nUR+H3RNap2jFThGHyB7pBXb
	 n9cUkLeCjo/9foVQ0UZOvrGB75c3xQdvHrwa8OKVHPzAv3zswOk1b0ZV6q62lV8JPIYsc
	 zhBM/fi1sTA52KIWuOHylxmns/SYH1fygFG3MKPeEeYrxIUeYg1ssQBLQf1jVHWw4Z2M0
	 MBvmdQdPtvO0AtZilO8DiTlLCQIuN6Vo96r5EovM4H+3TEL62GvyFlouX3wQyOYj0uvru
	 4r/Tu0W4qZIy6NDogsFm2k3csW/pBLpxe8FhrY5523hodVHHAEFAZP1hAdLE2nDsWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gGwr4U+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CB7606A322;
	Fri,  4 Dec 2026 12:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gGwr4U+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF731F000C2;
	Fri,  4 Dec 2026 12:24:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387049;
	bh=kxjyt1dPbmjXJdHUSqae1E2mhG34qimpcvEnXj6L22g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gGwr4U+lZHgbE8t1MRNORcEbduhQlkLTDDA9rn7GTxYMiCI/IFBnnjcpu6LAijtSU
	 BlxgTsdtilSMoygVKAj0lNs0OpRTsIPCvwTM39iOKLSrA3WTk2szAlLVcOAFe57FlI
	 ZrbaLWwl9cjHdktG1iGCchIZnW7Uh7yrQi3xzNJM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhou Minqiang <zhouminqiang2@huawei.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0113/1059] PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove
Date: Fri,  4 Dec 2026 18:54:04 +0900
Message-ID: <20261204100647.143810823@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhou Minqiang <zhouminqiang2@huawei.com>

[ Upstream commit 1f65b45f0f16e1c80a68a5757c9556f78bb39f19 ]

When a WQ_MEM_RECLAIM workqueue (e.g. iscsi_ctrl) triggers device removal
via device_del -> pm_runtime_remove, the unconditional flush_work inside
pm_runtime_remove can trigger a check_flush_dependency warning:

  CPU1: pm_wq worker                 CPU2: iscsi_ctrl wq
  --------                           --------

  pm_runtime_work(starget)           pm_runtime_remove(starget)
    spin_lock_irq(&starget->lock)      __pm_runtime_disable(starget, false)
    request_pending = false              spin_lock_irq(&starget->lock)
                                         (blocked, CPU1 holds the lock)

    rpm_suspend(starget, RPM_NOWAIT)
      status = RPM_SUSPENDING
      rpm_callback(cb, starget)
        spin_unlock_irq(&starget->lock)
                                         (acquires lock)
                                         disable_depth 0→1
                                         __pm_runtime_barrier():
                                           request_pending == false
                                             → skip cancel_work_sync
                                           status == RPM_SUSPENDING
                                             → enter wait_queue, sleep
                                           spin_unlock_irq(&starget->lock)
        cb(starget) → 0
        spin_lock_irq(&starget->lock)
      status = RPM_SUSPENDED
      wake_up_all(&wait_queue)
                                           (woken up, waiting for lock)
      spin_unlock(&starget->lock)          spin_lock_irq(&starget->lock)
                                             status == RPM_SUSPENDED
      spin_lock(&parent->lock)                → exit wait_queue
      rpm_idle(parent, RPM_ASYNC)        barrier returns
      spin_unlock(&parent->lock)       flush_work(&starget->work)
      spin_lock(&starget->lock)          __flush_work(from_cancel=false)
      spin_unlock_irq(&starget->lock)      check_flush_dependency()
                                            ← WARNING!

Replace flush_work with cancel_work_sync in pm_runtime_remove.
cancel_work_sync internally calls __flush_work with from_cancel=true,
which causes check_flush_dependency to return early before the warning.
This preserves the use-after-free fix from commit 29ab76827761
("PM: runtime: Fix a race condition related to device removal")
without the warning.

Fixes: 29ab76827761 ("PM: runtime: Fix a race condition related to device removal")
Signed-off-by: Zhou Minqiang <zhouminqiang2@huawei.com>
Link: https://patch.msgid.link/20261104115641.2682786-1-zhouminqiang2@huawei.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/base/power/runtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index ca86d7bf804ca..b4d7fcae5e5b7 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -1813,7 +1813,7 @@ void pm_runtime_reinit(struct device *dev)
 void pm_runtime_remove(struct device *dev)
 {
 	__pm_runtime_disable(dev, false);
-	flush_work(&dev->power.work);
+	cancel_work_sync(&dev->power.work);
 	pm_runtime_reinit(dev);
 }
 
-- 
2.53.0



