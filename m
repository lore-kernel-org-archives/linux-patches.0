Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438313;
	b=fyZzB5Zn+kRPIS2VzrkPIpbfL4IDgnUiNqsd0ChbbJkeAMnVKI1z8h3cMQN5oo25dURo
	 2f1SS5PYVIA1lGYMKq1TAFJnioV/C93BRWbX6m1gMVIFLa43z6jZIZxCduTHo/bD7RANk
	 s8NuM8JCkGb5T5lFc6Lim32WfN5URoRj8kVl2UIMUCVrBoK0i17yy2NEnGkHkrpVwc0J5
	 RVUMIokNZHoyYE9Jy1rpezlXqFYicdzWHEv0/wNH2tzev9E8zWaU71PGB/4dcqujp9tW/
	 NpXGKKezFVKoa1i4/zY8UvRmy13DVkrbHyWTL3ZIHMzizPW2eNGdFDPkarLY+nwsJtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mtx+3zZfsmILTREwkdM1JD65nqFhjwV+bgCItbFGDIA=;
	b=LaTygqLWGWgHaPeMYmuKuCxxP0ZZaNa+K2uKoPbMIK0M+E3D1jnicrgiluUczyYT+b3m
	 1RFvrrMZy+NBpOgmOaryJpBTN0+mX80ekH/eiuu7ajLSRab7b1JEN6ZbvUzQjh6+bf6eu
	 hAueZIIoI/G79/ISXqN9IEHK0aDceirWKcvyjrn9vdHEdG0mvE6TPgKWHKL+x1mdYICTz
	 JasPGx0UvqfnBkQFKZetlhdnKqy84HshYej4DUAi6RgklvF5Y87eLzY93Iy6f/k8R+xzr
	 k8fJCw0XMIWM6a5loOY10TGEsrEFefW7Ma7AAnpQNIFDJ5pCzSUYuXybbepEe9Ydcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DMgiquDo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDC9606A320;
	Wed, 16 Dec 2026 16:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DMgiquDo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E15351F01562;
	Wed, 16 Dec 2026 16:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438313;
	bh=Mtx+3zZfsmILTREwkdM1JD65nqFhjwV+bgCItbFGDIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DMgiquDoSZ4a+Be4P+a0Y7/qXw34hjnjYJGEeC5wkAG9NqzezgggrspEPqiOUnLnJ
	 TZbYHQ8XNRpiQ3kIYJstpBXBxIqU5Nam6iBo5WFJ4Qnk6gxTfq8mNN8o1J/sh3mGmO
	 35dhDjmRqixujQCGGWJyiyD0kc1CDKhGpDzBr5LY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+5897b3c764f5989ea942@syzkaller.appspotmail.com,
	Jeremy Dean Clifton <deaner92@yahoo.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 297/986] Bluetooth: hci_sync: Disable connection works before draining
Date: Wed, 16 Dec 2026 15:42:36 +0100
Message-ID: <20261216145336.437988790@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 9337aa6d9f036..e731e9f9d31b7 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5829,6 +5829,7 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
 
 int hci_dev_close_sync(struct hci_dev *hdev)
 {
+	struct hci_conn *conn;
 	bool auto_off;
 	int err = 0;
 
@@ -5898,6 +5899,22 @@ int hci_dev_close_sync(struct hci_dev *hdev)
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



