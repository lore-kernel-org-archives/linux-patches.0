Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915823;
	b=z+ecrbiEyptuwsS0KMLg0f3zyvHXHsXxtV78oNz/QfgTonmJ719rAJPVGFxQPjigYgZ6
	 M0jF72tkZwTWu9S6W97HJWoLhInHReCXiIzJnH69D9kq7SPBYrlc2csaCI5v4Y+PtOkdg
	 rFR7V3uUZZ5MUTcG0PiYuIS+kKnipe6rDpiSsrRWTot7bD4TaRvYStldt65nW7NhJXtPs
	 oGfAWQSRvNq4Tv6qvee+jZ8r/hzFIEODellLITX1mL/LMiayTg0t83XuGBCCXXfDvcerI
	 oIOCdNmUPrNT5YoZ1aO/sOKIYn1n9znpvjwZ9q4Et8ffxwnx4bhrs5oHflCQMI/N2dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nRCZ0QN9E11dp0V1NhyqIWrqopJn9xbsk33MSGzuRaA=;
	b=qu8wL9BsxTydpHuOA9jJR1EWLPm+xgP+0kgJaHhGaDiySLqccyDdHNFOg7R3OIdx8bRb
	 cwCKCDXIBrhJ0rRJ9+ibePa7N3dUGZ6Vy8dUkmsNoux0Kry3V3UL8tLHkjfZC1YlTJGd2
	 vkhx9f0+6IYUTFHkYFrz+4pNA0V9WDJc+Yy5h3xtC5TyCGXW19TKIPNxNN7SgGv1AVHVJ
	 exajOQRqc7bI2PASGvxTKNU+lZ3rJpuvqM7ppcDsSyi+nO2CWbnUe64x2nnXhnKnW710d
	 iJJc6pS4ztshKllybfKmqRbmK/VFsbbsC5btSgo9REyPoSI4L3ey7e71haeUvepE/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dpjWCzz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2950606A330;
	Thu, 10 Dec 2026 15:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dpjWCzz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133551F00A04;
	Thu, 10 Dec 2026 15:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915823;
	bh=nRCZ0QN9E11dp0V1NhyqIWrqopJn9xbsk33MSGzuRaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dpjWCzz07Uwa7Qs3dUyOUqDibLEqaebnZ2WtpXaJFkH06TVJlc7naJF78ieBxbUjx
	 6CWguiC93MT6DOoj6CmQWcv+4Zh8A8dOHjD6ZAYHI4IvvbYWvLVuphLg+1CxIfWBBf
	 IhMTYGmyF0wccuHLPsm5LgW0dibxbqEJislY2Co8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fc55a609cd9deea4ea37@syzkaller.appspotmail.com,
	Zheng Shuhao <viennaoffh@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 167/502] Bluetooth: hci_sync: invoke destroy callbacks outside lock
Date: Thu, 10 Dec 2026 14:35:15 +0100
Message-ID: <20261210134027.632132219@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Zheng Shuhao <viennaoffh@gmail.com>

[ Upstream commit f99caa0d2467c1b7f467a8acb8fc8dd006e48a8f ]

hci_cmd_sync_clear() cancels queued command-sync entries while holding
cmd_sync_work_lock. Cancellation invokes entry->destroy(), and
add_ext_adv_params_complete() takes hdev->lock. In the opposite direction,
le_conn_complete_evt() holds hdev->lock while hci_update_passive_scan()
queues work and acquires cmd_sync_work_lock. This creates the circular
locking dependency reported by lockdep during controller teardown.

Detach the queued entries to a local list under cmd_sync_work_lock, then
run the cancellation callbacks after releasing the mutex. This keeps
queue updates serialized without invoking callbacks under the mutex.

Testing:
- Lockdep-enabled QEMU baseline: reproducer completed twice and emitted
  the circular-locking warning once.
- Patched QEMU kernel: reproducer completed five times with no such
  warning.
- Bluetooth ECDH and SMP self-tests passed in both kernels.
- Both kernels built; baseline build logged a timestamp clock-skew
  warning. checkpatch.pl --strict reported no errors or warnings.

Fixes: 1c66bee492a5 ("Bluetooth: Fix race condition in hci_cmd_sync_clear")
Reported-by: syzbot+fc55a609cd9deea4ea37@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=fc55a609cd9deea4ea37
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1a0e2443b19f5..8f9104b49b4bc 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -686,6 +686,7 @@ static void _hci_cmd_sync_cancel_entry(struct hci_dev *hdev,
 
 void hci_cmd_sync_clear(struct hci_dev *hdev)
 {
+	LIST_HEAD(cancel_list);
 	struct hci_cmd_sync_work_entry *entry, *tmp;
 
 	/* cmd_work is disabled, the pending request can only time out */
@@ -693,10 +694,13 @@ void hci_cmd_sync_clear(struct hci_dev *hdev)
 	cancel_work_sync(&hdev->cmd_sync_work);
 	cancel_work_sync(&hdev->reenable_adv_work);
 
+	/* Run destroy callbacks without holding cmd_sync_work_lock. */
 	mutex_lock(&hdev->cmd_sync_work_lock);
-	list_for_each_entry_safe(entry, tmp, &hdev->cmd_sync_work_list, list)
-		_hci_cmd_sync_cancel_entry(hdev, entry, -ECANCELED);
+	list_splice_init(&hdev->cmd_sync_work_list, &cancel_list);
 	mutex_unlock(&hdev->cmd_sync_work_lock);
+
+	list_for_each_entry_safe(entry, tmp, &cancel_list, list)
+		_hci_cmd_sync_cancel_entry(hdev, entry, -ECANCELED);
 }
 
 void hci_cmd_sync_cancel(struct hci_dev *hdev, int err)
-- 
2.53.0



