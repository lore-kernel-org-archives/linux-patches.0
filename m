Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917165;
	b=W7iDY/4oyBLQKB6VeEUq9AheNFpUNqkcojaiGs4gWQuwMvkPlZ5Aqwll0SHMgyx/Zfw4
	 a4DuVUV56XH5OWATy3gG0jQNzIb5wOmr2tFkcdleYGWJ6J8bkQuqP4Yg5V/v9/zPJ1SGw
	 EJMeTOuYYbGTcIXDie14IYdietbYgOe91j5BA4kot6HW3U1Qz+88sRdR584kYP5+ZuNm3
	 62pTppXecjkvMIvweNRIPEXDf+sWWDkFN6rW+GYyxXrb8Hbh+YxFo+nXYXStS6LXWFxUT
	 +DKr8Sd7QNn7sWARv6T2PHI2FccCCAhZV5eTLTpNhx054puKaQeC/wk1pDBAI2uUFGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WIzb3ExlU5op0uvnfIxsEM5jMNvZT6zKmXHdPdYy1p4=;
	b=DLG7y6fYw9nT2VxMleXQGl4SjzGgYuhHagvlzvLY6I/AHGfAB8sFggRZFrXaWgrousGT
	 Ty/vgZT0Ifx8kZlvVYbD5/fe9IYpSZ3mOpw/lLjBZk9V6KPurW9GjLe80W2DkcND8wfCr
	 QJtMuuTZ6Lqi6vMF6WeCW3SSEClNMZf8b/YGOyYnxTlY8VFkvy0ejgIty8ZVhTvlMy+2x
	 E4KgU336DuTEM5TTwjHOlN0ooJcYDygT0Y+30e8LqYua10ySr4WZn1sxNlrtn2sLULdDa
	 b4vWzyShNxCNV+fam+HZHYj03A38RnA4sIjrynyDDVqCp8gpSD/CQqJhirT8JGFZ9JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ygmHXkso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1AA606A327;
	Thu, 10 Dec 2026 15:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ygmHXkso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729A11F00A1D;
	Thu, 10 Dec 2026 15:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917165;
	bh=WIzb3ExlU5op0uvnfIxsEM5jMNvZT6zKmXHdPdYy1p4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ygmHXksoaKV70tHjGJGVGaIqB2g2b0HOGU3PZlu6QRsWPk+7Q3OQdf9hwEmtCpo3M
	 9iNZLx0IGGdjB3mQSyhMoz8Uz1gMz9nmyraNO+1UPOfn96KEYBfVFgtRKcFJkG0EEH
	 paXqJBrjRY7j9nEkbN8x7+zW6fqXKc/mpRvxLk7E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fc55a609cd9deea4ea37@syzkaller.appspotmail.com,
	Zheng Shuhao <viennaoffh@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 132/443] Bluetooth: hci_sync: invoke destroy callbacks outside lock
Date: Thu, 10 Dec 2026 14:35:35 +0100
Message-ID: <20261210134023.550901677@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 55919747022af..af14762bb3427 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -679,6 +679,7 @@ static void _hci_cmd_sync_cancel_entry(struct hci_dev *hdev,
 
 void hci_cmd_sync_clear(struct hci_dev *hdev)
 {
+	LIST_HEAD(cancel_list);
 	struct hci_cmd_sync_work_entry *entry, *tmp;
 
 	/* cmd_work is disabled, the pending request can only time out */
@@ -686,10 +687,13 @@ void hci_cmd_sync_clear(struct hci_dev *hdev)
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



