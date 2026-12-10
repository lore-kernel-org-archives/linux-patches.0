Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910639;
	b=fFoI8370uAUXTkerMVLzcUxtCC1p6uz+mdxRc+GjvD50HDXZnkdRT/B2MstfmKaIgbYh
	 seOI0oV0r8TER9NG62ApXLhi3utmzFdRTn2fj3D/s6DXAUz6s/DDUVYU5PK7764lCKYRX
	 J4krZfBSGc0Ee1uxYg2LGET59GKy/75HviJ1isrX6A9boUviT8M8WAsDcY2vxHmGIMYlb
	 DsIxxrY/nhiVLqvLGYgr+GoqJXaYjpk1UAa7YoFDfgmginPJtKEZoHSG+RfGzLpCa0ck5
	 9RsZ2ifJYl3muSq9LVmrHNntQDhOfjcXybEF4pCNYXd6x4ur3uVOi4TAnq4yrPV9T0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQll/HhcCwQxlwIs5W7YC3Fb5sRDO6yHEHDbHx9mgco=;
	b=cgx9Hr/oZbjTm6JTUn87akCEVxpK7tIH9oCVNNIzZZPqOc8+0fFGZz6fROeYQyK4JqQZ
	 L+GBiLBBl8DYI31ja5BNgYRTPNrBEApwOhTI5aOZALSiC4+QMnwaOJwqGrKyvjysKjca5
	 nCrYECy3SyeZ2u06ytivAlvo7REpRNtV+KRFNLEUJDkMhQ7INMRjUEkJ8ZT8Ti9jugwMU
	 Vxu2vBooNX3xdco/wEXJsdvDNoeapuwNxa0k2e2BNGuHNGtAoQwWpvcLQIi6G1thG3viF
	 bhNlz1uWUYpSDVpD5QW8XAVyJ7O2kJJWzMOHF5U1jjZM24L3LfIKTYTPe/vP8sDulDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mmkj9LO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0595D606A31A;
	Thu, 10 Dec 2026 13:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mmkj9LO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C17B1F0092B;
	Thu, 10 Dec 2026 13:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910638;
	bh=DQll/HhcCwQxlwIs5W7YC3Fb5sRDO6yHEHDbHx9mgco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mmkj9LO9O3fIXVOOAfv8E6mHRdAAEH/wLJRDh8ANeeYLjQOKunTxPHlgvT2yGwday
	 LD1Fd3ksCkZPDo5kM5ZqXn1bHJWOgA7VbeVe4AmEw0udAvquXagX9j0bgpClwB+iRW
	 /GK7aDRCsF0M2mfko5Hz91UgBCbucnFYTFxN5FQY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fc55a609cd9deea4ea37@syzkaller.appspotmail.com,
	Zheng Shuhao <viennaoffh@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 184/509] Bluetooth: hci_sync: invoke destroy callbacks outside lock
Date: Thu, 10 Dec 2026 14:35:31 +0100
Message-ID: <20261210134028.247271664@linuxfoundation.org>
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
index ea2019697f024..4b25403c8bf6d 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -681,6 +681,7 @@ static void _hci_cmd_sync_cancel_entry(struct hci_dev *hdev,
 
 void hci_cmd_sync_clear(struct hci_dev *hdev)
 {
+	LIST_HEAD(cancel_list);
 	struct hci_cmd_sync_work_entry *entry, *tmp;
 
 	/* cmd_work is disabled, the pending request can only time out */
@@ -688,10 +689,13 @@ void hci_cmd_sync_clear(struct hci_dev *hdev)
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



