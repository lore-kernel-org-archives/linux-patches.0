Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441059;
	b=cOrUHDvRQEr0MK9UVYhkH6mg8T4vFBNGg/IZc2eAYAkc2bJa+Q0KFwb1lrXdDAB7CXZ/
	 JTmCGQoSE35v97q/v7jxSVDY1vqghppDyNPIYyHBinVoTofGoLbJquzOImCBgHcjjne3t
	 gDmbakiR1r29/YQpfKR97fsXdDNsCLubFikfDC/CrzNo+uhlCt/77Z7BhC3G1C+Npsu9C
	 1KYY3yS90h+gTd1iwjaKhpQZPxyg5YzKO4yEo5xxd4c61iAyQ++aO48QWL8gL5BLUQk6H
	 B4781ONUU+qbgU3PTlQS+bC7gPXaxnrI6MAbJ6M8idiWuH9JudGYM7c9yBQoBTZTV+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kFPtHSjVQAdUgsbWPRBLaHddwsQl1EOFXQ2Z9pvKd9w=;
	b=Lw3eReG1Y0y8OG3ZUroCUqjQyNvISLv/X19uFbC/HN3KcO8hgxegK1Q64Z8kPf63WKxO
	 +tw8OealyLzyZDxAaMU43wy3ewD3+VOAXLwU4VIqkOcoZgpPmHRSzvp6Z2FqA2gpTMua+
	 vVuYJBjqa6CkeV5q3n3lGtkzzZUHekXJEya55u78UrgF4pvVv0UsXmn3aOxv5AtlEWZbv
	 8Ag/Nnu2Ntc35zrTyVOclUbvJd1mTL7Tggq3HYoz78PMsBQoj/sbEdH1CxnRbV4uXHUUK
	 v64h/fiLQwj4etHxgQPYjNa1Mam8kDiJkboodkwAHeRVYyci+wbdmPymudsCt/LnVOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tnOrCniK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7F8606A31D;
	Wed, 16 Dec 2026 17:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tnOrCniK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 065631F00936;
	Wed, 16 Dec 2026 17:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441059;
	bh=kFPtHSjVQAdUgsbWPRBLaHddwsQl1EOFXQ2Z9pvKd9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tnOrCniKWIY0RcSIEE9ZtgrTAJsEZ0ptzilTuf/KadO949j6nIR15WcSQO7HBiB3/
	 OY8NV+8ylQdDyb/XXfy5wZcCIwxF42c+QEfBnH2Z6L+G/R8ZcZ2Yi7CpFJgCe1HqVQ
	 DPysxh9PZpgqpteIgiOVEgTWOww/msean4qxEDBI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+5897b3c764f5989ea942@syzkaller.appspotmail.com,
	Jeremy Dean Clifton <deaner92@yahoo.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 289/747] Bluetooth: hci_sync: Disable connection works before draining
Date: Wed, 16 Dec 2026 15:45:59 +0100
Message-ID: <20261216145313.728943940@linuxfoundation.org>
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

From: Jeremy Dean Clifton <deaner92@yahoo.com>

[ Upstream commit 1ea7a0946b9ea0a962640fc314bdef268e7c2791 ]

A connection delayed work whose timer was armed before
hci_dev_close_sync() can expire while drain_workqueue() runs.
delayed_work_timer_fn() then queues it on the draining workqueue and
triggers the "cannot queue ... on wq" warning. hci_conn_drop() can also
queue disc_work from another context during the drain.

Disable the per-connection delayed works under hdev->lock before
draining. A disabled work is cancelled and any later attempt to queue
it fails, so neither the timers nor hci_conn_drop() can queue it. The
connections are deleted by hci_conn_hash_flush() below, so nothing
needs to re-enable the works.

Fixes: 76727c02c1e1 ("Bluetooth: Call drain_workqueue() before resetting state")
Reported-by: syzbot+5897b3c764f5989ea942@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5897b3c764f5989ea942
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jeremy Dean Clifton <deaner92@yahoo.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 29e9cf0be979c..35c2a945356aa 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5805,6 +5805,7 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
 
 int hci_dev_close_sync(struct hci_dev *hdev)
 {
+	struct hci_conn *conn;
 	bool auto_off;
 	int err = 0;
 
@@ -5874,6 +5875,22 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 		hci_dev_unlock(hdev);
 	}
 
+	/* A delayed work whose timer was armed before close would queue
+	 * itself while the workqueue is draining. Disable the connection
+	 * works so that hci_conn_drop() and the timers can no longer queue
+	 * them. The connections are deleted below, so nothing re-enables
+	 * them. HCI_UP is clear, so no new connection can be added after
+	 * this walk.
+	 */
+	hci_dev_lock(hdev);
+	list_for_each_entry(conn, &hdev->conn_hash.list, list) {
+		disable_delayed_work(&conn->disc_work);
+		disable_delayed_work(&conn->auto_accept_work);
+		disable_delayed_work(&conn->idle_work);
+		disable_delayed_work(&conn->le_conn_timeout);
+	}
+	hci_dev_unlock(hdev);
+
 	/* Avoid potential lockdep warnings from the *_flush() calls by
 	 * ensuring the workqueue is empty up front.
 	 */
-- 
2.53.0



