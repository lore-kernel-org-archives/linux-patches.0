Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912038;
	b=yx38VWHv3KrkZ37HmNpCXVT/g2+9zoF6Zw9rhHVhZDFjOQqOGdtt9XUCY0C2FwX07a81
	 AcioXkV9pBD/BP9Q4d9TLENqwL9w3KYqbAuiPZ6XOUAkqEjw+2TWMMAK77mAYRfqHn6hI
	 B7Q2XV98ZJlEZWr1LXJGQEvLprHiKY7qRXp022tgKlCAPc7jrX0dIPXYOgfjPgyx7wsnL
	 xWVU9LFqCCQpKsK8pXzzS1iL0oAJiL/tIMp//h5slLHyebgaysU/LLz287YyYOgfC42VA
	 PPo7MhN9TIBVK/JGU4soRP0YmcQvqPzy+D3RJzngM//XoCQJ7mDpxG/Xs3ZKDeAb1eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KxXHH7Ku9FHO1ClihT6ZCOfkhqsp2MyR4uBDfZx3Hi0=;
	b=fg42PRenMeVfADBt5DknOWk2l8QzLXJU5dLipzC8yxwc1CWKrU87JLgqiXBoFhVNADqb
	 8Of/6xmtZQcv1bmb2AMylyE2vwBmijdTbhrLTWwct1VVtRc4tN8z7+wQaqmP2mifn3zO6
	 rWZHW2QC14PkJ1TfoGX9fLno7QniMyqxQVJ7w7dRsBh42kMo2jTRGhdDpeG3rpdfeQRAk
	 kwM0cfP0lSrywvvVaYgvQdj8C0hXnR7t+Uw2FXtF19LzbnyDl3BDT6a0fxc0o3oYSRfiD
	 Sni/p9w4By4m+hYpDamE9pk2LmiyJ8reTtCAiM7Lh2Uo5ZXQn8fARKUZzi7OK/HPtWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JGYqwxDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A95B606A31A;
	Thu, 10 Dec 2026 14:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JGYqwxDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5AAD1F0092B;
	Thu, 10 Dec 2026 14:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912038;
	bh=KxXHH7Ku9FHO1ClihT6ZCOfkhqsp2MyR4uBDfZx3Hi0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JGYqwxDX+0C55xrT61NsmRPfNmvdDXg2XPSRlTUaW+aCAKR0pVokgU06BMZc8vgFx
	 /wC4KJQwyDryd8htDWxPimk/X00YxQwxrPkly+CxZyjiMgV0e1McjbOz9Q2azbLCKv
	 NjJlc2rS7ZBnt+J1UcESZL6Iuuevo9xd6wpYgQvs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fc55a609cd9deea4ea37@syzkaller.appspotmail.com,
	Zheng Shuhao <viennaoffh@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 171/588] Bluetooth: hci_sync: invoke destroy callbacks outside lock
Date: Thu, 10 Dec 2026 14:34:03 +0100
Message-ID: <20261210134036.501188488@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 225b6a3ac47a1..bec585c5a7229 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -672,6 +672,7 @@ static void _hci_cmd_sync_cancel_entry(struct hci_dev *hdev,
 
 void hci_cmd_sync_clear(struct hci_dev *hdev)
 {
+	LIST_HEAD(cancel_list);
 	struct hci_cmd_sync_work_entry *entry, *tmp;
 
 	/* cmd_work is disabled, the pending request can only time out */
@@ -679,10 +680,13 @@ void hci_cmd_sync_clear(struct hci_dev *hdev)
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



