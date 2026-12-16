Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433746;
	b=XqHZ3gxHS1ELje4qR6oFs01U5y7lhU5nV0l3OXH/R9FbNiEBmKtN0iMhjo/5VwO/F1cO
	 qJapdu1AcZiA+CUnETcjcm5NjZJV4nb0HieHss8CKfvTRpRRtt9SyzfQsPrKISmHnwvi9
	 SzLRzNa6UogZSWQinEiDWq40gMi3c0BT9dq7KFA5aXQS8SLLXtil+eCQIIGM5hNhUQaxq
	 IkNpJSytJ71gGxMox44HfcCxVyrsw7kE00QD0u79LUS/0AO9TKIUqrKibF6gYcYnROg+K
	 LNft0ePk7ATy+xruvuvQ51sWn2EosVBbIq3wu/dd498yATOKSNMIvRFPpEtyFQyvCXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=34DfULkEl4QO6JPZLahzU3p6Tj5u+K+Wg4P3hVw9I4U=;
	b=sZ9OSADd3z62jN+B0MNXxNcuxn7ue41+qMSQD041M5zGhMKHUrfWz0rhzavAh76gxiS3
	 t5z8GxPwlqLM49z8JXj7BfTCrFRt4tEr30xTZjWZmXAr8s+dzfmyFlip859RIJNKnOtUd
	 gcAFaNmc56+po7b0l8BD+MnHJ0mOXQjiGoPQwgrv3M0zpeaz0y96UuL1xqsvoABjUvWIv
	 tOCw8MUDh7gYZtTdyWg9q/foB42OW3YWLZPu8lv/66Ov8e7ti2tPmxyp2VWiwbjDKkK1n
	 +1/Oxp9TF30jBwz2d5Ng7bqd0arlyopH4jgK2ep3QknGJx1UFwXy02n9uOOwq+fS0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eTgkCNPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E8D606A326;
	Wed, 16 Dec 2026 15:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eTgkCNPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746D71F01568;
	Wed, 16 Dec 2026 15:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433746;
	bh=34DfULkEl4QO6JPZLahzU3p6Tj5u+K+Wg4P3hVw9I4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eTgkCNPLbe3jMcnO/WR+2172vhs/uqReldBXghJFYbEv1wLFw6JfmcFmIwSRJ5kmv
	 PvE+PfXBSOmxriDj6mDmvIwyNFiJbsvZxvZD2NjQyrOzDe33xVY4nFFZtJhQV4ErUS
	 EulmWux5l2qemn2miSobhtVLEUAeu+zQAlK9uSlQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+5897b3c764f5989ea942@syzkaller.appspotmail.com,
	Jeremy Dean Clifton <deaner92@yahoo.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0313/1124] Bluetooth: hci_sync: Disable connection works before draining
Date: Wed, 16 Dec 2026 15:40:54 +0100
Message-ID: <20261216145350.290471994@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 09f40580580fd..ad37a4a304cbe 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5988,6 +5988,7 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
 
 int hci_dev_close_sync(struct hci_dev *hdev)
 {
+	struct hci_conn *conn;
 	bool auto_off;
 	int err = 0;
 
@@ -6057,6 +6058,22 @@ int hci_dev_close_sync(struct hci_dev *hdev)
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



